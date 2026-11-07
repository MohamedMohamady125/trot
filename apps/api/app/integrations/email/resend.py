"""Resend HTTP adapter — real transactional email in prod (spec §2.5).

Activated when EMAIL_PROVIDER_API_KEY is set. Failures are logged, never
raised: a verification email that bounces must not 500 the register call.
"""

import html as html_mod

import httpx
import structlog

from app.core.config import get_settings
from app.integrations.email.base import EmailProvider

log = structlog.get_logger()

_API_URL = "https://api.resend.com/emails"


def _as_html(body: str) -> str:
    """Minimal HTML part. Text-only mail from a young domain scores as spam
    at Microsoft 365 gateways (GCU's my.gcu.edu); multipart text+html with a
    plain readable layout scores materially better."""
    paragraphs = "".join(
        f'<p style="margin:0 0 14px;">{html_mod.escape(p).replace(chr(10), "<br>")}</p>'
        for p in body.split("\n\n")
        if p.strip()
    )
    return (
        '<div style="font-family:-apple-system,BlinkMacSystemFont,Segoe UI,Roboto,sans-serif;'
        'font-size:15px;line-height:1.6;color:#1c1b19;max-width:520px;margin:0 auto;'
        'padding:24px 16px;">'
        f"{paragraphs}"
        "</div>"
    )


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
