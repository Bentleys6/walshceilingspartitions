# Handover

Claude updates this at the end of every session; the session-start hook shows it at the start of the next one. Keep it short: current state, what's waiting and on whom, next steps. Overwrite old items, don't stack them.

_Last updated: 17 December 2026_

## Where things are

- The new site is on `main` and deploys to Cloudflare through GitHub Actions (test address: https://walshceilingspartitions.noahbentley.workers.dev). **www.walshceilingspartitions.co.uk still shows the old Landingsite site.**
- Domain move started 17 Dec, going live **without** Web3Forms (forms say "please call us").
  - Domain registered at **Namecheap** (locked, expires 21 Jul 2027), nameservers ns1–4.landingsite.ai. Probably bought by Landingsite. The "and" spelling doesn't exist.
  - Email = Namecheap email forwarding (MX eforward1–5.registrar-servers.com + SPF). No mailbox, DKIM or DMARC.
  - Cloudflare zone created (pending, id c6e9298c91fb227b3cd0f3eeb5acf93c), MX and SPF already copied. Nameservers to set: amalia.ns.cloudflare.com, ishaan.ns.cloudflare.com.
- Security kit in place: headers, `npm run check`, GitHub "Check site", Dependabot, pre-push hook.

## Waiting on

- **Noah/Daniel:** find which Namecheap account holds the domain (Daniel's own, or Landingsite's) and change its nameservers to the two Cloudflare ones above.
- **Daniel:** his own free Web3Forms account and access key (`formKeys.client` is empty).
- **Daniel:** a real photo of a metal stud frame.
- **Daniel:** the address his domain email forwards to (fallback if Namecheap forwarding stops after the move: Cloudflare Email Routing).

## Next steps

1. Nameservers switched → check `rdap.nominet.uk`, wait for the zone to be Active.
2. Claude: add Worker custom domains (root + www), www→root redirect, set `siteUrl`, check sitemap/robots, Always Use HTTPS, check every page on the domain.
3. Send a test email to the domain address and confirm it still arrives.
4. Search Console (Domain property, TXT in Cloudflare), submit sitemap. Update Google Business Profile website.
5. Add Daniel's Web3Forms key, test every form. Cancel Landingsite only after that, with a day's buffer, and **not** before the domain is out of any Landingsite-owned account.

## Housekeeping

- Dependabot pull requests are open; merge the green ones.
- Branch `claude/quirky-ptolemy-9gy30z` is out of date (only a skill copy, now kept in Noah's Claude account instead). Safe to delete on GitHub.
