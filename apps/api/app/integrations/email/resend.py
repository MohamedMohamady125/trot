"""Resend HTTP adapter — real transactional email in prod (spec §2.5).

Activated when EMAIL_PROVIDER_API_KEY is set. Failures are logged, never
raised: a verification email that bounces must not 500 the register call.

Every email ships as multipart text + branded HTML, built for the worst
renderer first: classic Outlook on Windows still uses the Word engine, so
the layout is nested tables with inline CSS and MSO ghost tables, and the
logo is TYPE, not an image — Outlook blocks remote images by default and
the sender cannot override that, so the wordmark ("trot" + coral dot) is
reproduced in styled text that renders in every client.
"""

import html as html_mod
import re

import httpx
import structlog

from app.core.config import get_settings
from app.integrations.email.base import EmailProvider

log = structlog.get_logger()

_API_URL = "https://api.resend.com/emails"

# Brand palette (docs/brand): cream canvas, charcoal ink, coral accent.
_CREAM = "#F7F3EC"
_CHARCOAL = "#1C1B19"
_CORAL = "#F0532E"
_MUTED = "#8A857C"
_FONT = "-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif"

_URL_RE = re.compile(r"(https?://[^\s<]+)")
_CODE_RE = re.compile(r"^\d{6}$")
_STEP_RE = re.compile(r"^(\d+)\.\s+(.*)$")
# Shouty transactional lines ("ESTIMATED TOTAL YOU'LL OWE: $10.00") stay loud.
_LOUD_RE = re.compile(r"^[A-Z][A-Z0-9 '.&/-]*:")


def _inline(text: str) -> str:
    """Escape, then turn bare URLs into coral links."""
    escaped = html_mod.escape(text)
    return _URL_RE.sub(
        rf'<a href="\1" style="color:{_CORAL};font-weight:600;text-decoration:underline;">\1</a>',
        escaped,
    )


def _code_chip(code: str) -> str:
    """Table-based so the Word engine honors the background; border-radius
    degrades to square corners in Outlook, which is fine."""
    return (
        '<table role="presentation" width="100%" cellpadding="0" cellspacing="0" '
        'style="margin:6px 0 12px;">'
        f'<tr><td align="center" bgcolor="{_CREAM}" '
        f'style="background:{_CREAM};border-radius:12px;padding:18px 0 18px 10px;'
        f"font-family:{_FONT};font-size:34px;font-weight:800;letter-spacing:10px;"
        f'color:{_CHARCOAL};">{code}</td></tr></table>'
    )


def _step_list(lines: list[str]) -> str:
    rows = []
    for line in lines:
        m = _STEP_RE.match(line)
        if not m:
            continue
        num, rest = m.groups()
        rows.append(
            "<tr>"
            f'<td width="30" valign="top" style="font-family:{_FONT};font-size:15px;'
            f'font-weight:800;color:{_CORAL};padding:5px 0;">{num}</td>'
            f'<td valign="top" style="font-family:{_FONT};font-size:15px;'
            f'line-height:1.6;color:{_CHARCOAL};padding:5px 0;">{_inline(rest)}</td>'
            "</tr>"
        )
    return (
        '<table role="presentation" width="100%" cellpadding="0" cellspacing="0" '
        f'style="margin:2px 0 12px;">{"".join(rows)}</table>'
    )


def _paragraph(text: str) -> str:
    rendered_lines = []
    for line in text.split("\n"):
        piece = _inline(line)
        if _LOUD_RE.match(line):
            piece = f'<strong style="letter-spacing:0.02em;">{piece}</strong>'
        rendered_lines.append(piece)
    joined = "<br>".join(rendered_lines)
    return (
        f'<p style="margin:0 0 14px;font-family:{_FONT};font-size:15px;'
        f'line-height:1.65;color:{_CHARCOAL};">{joined}</p>'
    )


def _render_block(raw: str) -> str:
    text = raw.strip()
    if _CODE_RE.match(text):
        return _code_chip(text)
    lines = [ln for ln in text.split("\n") if ln.strip()]
    if len(lines) >= 2 and all(_STEP_RE.match(ln) for ln in lines):
        return _step_list(lines)
    return _paragraph(text)


def _as_html(body: str) -> str:
    blocks = "".join(_render_block(p) for p in body.split("\n\n") if p.strip())
    # Hidden preheader: the inbox preview line next to the subject.
    preheader = html_mod.escape(" ".join(body.split())[:110])
    # Text wordmark: lowercase "trot" + coral dot, faithful to the drawn
    # wordmark and immune to image blocking.
    wordmark = (
        f'<span style="font-family:{_FONT};font-size:30px;font-weight:800;'
        f'letter-spacing:-1px;color:{_CHARCOAL};">trot'
        f'<span style="color:{_CORAL};">.</span></span>'
    )
    doctype = (
        '<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" '
        '"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">'
    )
    html_open = (
        '<html xmlns="http://www.w3.org/1999/xhtml" '
        'xmlns:v="urn:schemas-microsoft-com:vml" '
        'xmlns:o="urn:schemas-microsoft-com:office:office">'
    )
    gap = "&nbsp;&zwnj;" * 5
    return f"""{doctype}
{html_open}
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="color-scheme" content="light">
<meta name="supported-color-schemes" content="light">
<meta name="x-apple-disable-message-reformatting">
<!--[if mso]>
<noscript><xml><o:OfficeDocumentSettings><o:PixelsPerInch>96</o:PixelsPerInch></o:OfficeDocumentSettings></xml></noscript>
<![endif]-->
<title></title>
</head>
<body style="margin:0;padding:0;background:{_CREAM};" bgcolor="{_CREAM}">
<div style="display:none;max-height:0;overflow:hidden;mso-hide:all;">{preheader}{gap}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0"
       bgcolor="{_CREAM}" style="background:{_CREAM};">
<tr><td align="center" style="padding:36px 16px 44px;">
<!--[if mso]>
<table role="presentation" width="480" align="center"
       cellpadding="0" cellspacing="0" border="0"><tr><td>
<![endif]-->
<table role="presentation" cellpadding="0" cellspacing="0" border="0"
       style="width:100%;max-width:480px;">
  <tr><td style="padding:0 6px 16px;">{wordmark}</td></tr>
  <tr><td bgcolor="#FFFFFF"
          style="background:#FFFFFF;border-radius:16px;padding:28px 28px 16px;">
    {blocks}
  </td></tr>
  <tr><td style="padding:18px 6px 0;font-family:{_FONT};font-size:12px;
             line-height:1.6;color:{_MUTED};">
    Trot · food runs at GCU ·
    <a href="https://trot.website"
       style="color:{_CORAL};text-decoration:none;font-weight:600;">trot.website</a>
  </td></tr>
</table>
<!--[if mso]>
</td></tr></table>
<![endif]-->
</td></tr>
</table>
</body></html>"""


class ResendEmailProvider(EmailProvider):
    async def send(self, *, to: str, subject: str, body: str) -> None:
        settings = get_settings()
        try:
            async with httpx.AsyncClient(timeout=10) as client:
                resp = await client.post(
                    _API_URL,
                    headers={"Authorization": f"Bearer {settings.email_provider_api_key}"},
                    json={
                        "from": settings.email_from,
                        "to": [to],
                        "subject": subject,
                        "text": body,
                        "html": _as_html(body),
                    },
                )
            if resp.status_code >= 400:
                log.warning(
                    "email.resend_failed", to=to, status=resp.status_code, body=resp.text[:200]
                )
            else:
                log.info("email.sent", to=to, subject=subject, provider="resend")
        except httpx.HTTPError:
            log.warning("email.resend_unreachable", to=to, subject=subject)
