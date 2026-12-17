# Handover

Claude updates this at the end of every session; the session-start hook shows it at the start of the next one. Keep it short: current state, what's waiting and on whom, next steps. Overwrite old items, don't stack them.

_Last updated: 17 December 2026_

## Where things are

- **Live on https://www.walshceilingspartitions.co.uk since 17 Dec 2026** (Cloudflare Worker `walshceilingspartitions`, deployed by GitHub Actions). www is the main address; the plain address and http:// 301 to it (Cloudflare redirect rule, keeps path and query). Always Use HTTPS on. All 10 sitemap pages 200, 404 works, security headers present, no console errors.
- Forms are **not connected** (no Web3Forms key), so they say "please call us".
- Domain: Daniel's own Namecheap account (DannyWalsh), nameservers amalia/ishaan.ns.cloudflare.com, Cloudflare zone id c6e9298c91fb227b3cd0f3eeb5acf93c.
- Email: Namecheap email forwarding, 5 eforward MX + SPF copied into Cloudflare. Forwarding address not known (Namecheap hides it while custom nameservers are set). **Not yet tested since the move.**
- Landingsite: Pro monthly US$30, renews 21 Dec 2026 (let it renew once as cover). It no longer serves the domain. Its old form notifications went to Noah's Gmail.
- Security kit in place: headers, `npm run check`, GitHub "Check site", Dependabot, pre-push hook.

## Waiting on

- **Noah/Daniel:** send a test email to Daniel's domain address and confirm it arrives. If not: Cloudflare Email Routing, needs the destination address from Daniel.
- **Daniel:** his own free Web3Forms account and access key (`formKeys.client` is empty).
- **Daniel:** a real photo of a metal stud frame.

## Next steps

1. Test email on the domain.
2. Google Search Console: Domain property, TXT record in Cloudflare, submit https://www.walshceilingspartitions.co.uk/sitemap.xml. Update Google Business Profile website link.
3. Add Daniel's Web3Forms key, test every form from a phone.
4. Cancel Landingsite in January, once forms work. 2FA on Namecheap, Cloudflare, GitHub. Free UptimeRobot monitor.

## Housekeeping

- Dependabot pull requests are open; merge the green ones.
- Branch `claude/quirky-ptolemy-9gy30z` is out of date (only a skill copy, now kept in Noah's Claude account instead). Safe to delete on GitHub.
