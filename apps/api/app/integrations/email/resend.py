"""Resend HTTP adapter — real transactional email in prod (spec §2.5).

Activated when EMAIL_PROVIDER_API_KEY is set. Failures are logged, never
raised: a verification email that bounces must not 500 the register call.

Every email ships as multipart text + branded HTML. Text-only one-liners
from a young .website domain score as spam at Microsoft 365 gateways
(GCU's my.gcu.edu), and the HTML carries the brand: cream canvas, white
card, wordmark, coral accent.
"""

import html as html_mod
import re

import httpx
import structlog

from app.core.config import get_settings
from app.integrations.email.base import EmailProvider

log = structlog.get_logger()

_API_URL = "https://api.resend.com/emails"
_LOGO_URL = "https://trot.website/brand/trot-wordmark.png"

# Brand palette (docs/brand): cream canvas, charcoal ink, coral accent.
_CREAM = "#F7F3EC"
_CHARCOAL = "#1C1B19"
_CORAL = "#F0532E"
_MUTED = "#8A857C"
_FONT = (
    "-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,Helvetica,Arial,sans-serif"
)

_URL_RE = re.compile(r"(https?://[^\s<]+)")
_CODE_RE = re.compile(r"^\d{6}$")


def _render_paragraph(raw: str) -> str:
    """One text paragraph → email-safe HTML.

    A paragraph that is exactly a 6-digit code renders as the big code chip;
    everything else is escaped, URLs become coral links, single newlines
    become <br>.
    """
    text = raw.strip()
    if _CODE_RE.match(text):
        return (
            f'<div style="font-size:32px;font-weight:800;letter-spacing:8px;'
            f"color:{_CHARCOAL};background:{_CREAM};border-radius:12px;"
            f'padding:16px 0 16px 8px;text-align:center;margin:6px 0 10px;">'
            f"{text}</div>"
        )
    escaped = html_mod.escape(text)
    linked = _URL_RE.sub(
        rf'<a href="\1" style="color:{_CORAL};font-weight:600;">\1</a>', escaped
    )
    return f'<p style="margin:0 0 14px;">{linked.replace(chr(10), "<br>")}</p>'


def _as_html(body: str) -> str:
    paragraphs = "".join(
        _render_paragraph(p) for p in body.split("\n\n") if p.strip()
    )
    return f"""<!DOCTYPE html>
<html><head><meta charset="utf-8"></head>
<body style="margin:0;padding:0;background:{_CREAM};">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"
       style="background:{_CREAM};">
<tr><td align="center" style="padding:36px 16px 44px;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"
       style="max-width:480px;">
  <tr><td style="padding:0 6px 18px;">
    <img src="{_LOGO_URL}" width="92" alt="Trot" style="display:block;border:0;">
  </td></tr>
  <tr><td style="background:#FFFFFF;border-radius:16px;padding:28px 28px 22px;
             font-family:{_FONT};font-size:15px;line-height:1.65;color:{_CHARCOAL};">
    {paragraphs}
  </td></tr>
  <tr><td style="padding:18px 6px 0;font-family:{_FONT};font-size:12px;
             line-height:1.6;color:{_MUTED};">
    Trot · food runs at GCU ·
    <a href="https://trot.website"
       style="color:{_CORAL};text-decoration:none;font-weight:600;">trot.website</a>
  </td></tr>
</table>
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
