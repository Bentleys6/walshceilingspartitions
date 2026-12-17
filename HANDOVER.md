# Handover

Claude updates this at the end of every session; the session-start hook shows it at the start of the next one. Keep it short: current state, what's waiting and on whom, next steps. Overwrite old items, don't stack them.

_Last updated: 17 December 2026_

## Where things are

- The new site is on `main` and deploys to Cloudflare through GitHub Actions (test address: https://walshceilingspartitions.noahbentley.workers.dev). **www.walshceilingspartitions.co.uk still shows the old Landingsite site.**
- Domain move started 17 Dec, going live **without** Web3Forms (forms say "please call us").
  - Domain is in **Daniel's own Namecheap account** (DannyWalsh; auto-renew on, expires 21 Jul 2027). Landingsite only connects it ("Third Party"). The "and" spelling doesn't exist.
  - Email = Namecheap email forwarding (MX eforward1–5.registrar-servers.com + SPF). Namecheap hides the aliases while custom nameservers are set, so the forwarding address is unknown: ask Daniel.
  - Cloudflare zone created (pending, id c6e9298c91fb227b3cd0f3eeb5acf93c) with all 9 Landingsite records copied, DNS only: 5 MX, SPF, root A 75.2.29.147 + 166.117.246.71, www CNAME proxy-ssl.getlandingsite.com (keeps the old site up until the Worker domains replace them). Nameservers to set: amalia.ns.cloudflare.com, ishaan.ns.cloudflare.com.
  - Landingsite: Pro monthly US$30, renews 21 Dec 2026. Its form notifications go to Noah's Gmail.
- Security kit in place: headers, `npm run check`, GitHub "Check site", Dependabot, pre-push hook.

## Waiting on

- **Noah (via Claude in Chrome):** change the Namecheap nameservers to the two Cloudflare ones above.
- **Daniel:** his own free Web3Forms account and access key (`formKeys.client` is empty).
- **Daniel:** a real photo of a metal stud frame.
- **Daniel:** the address his domain email forwards to (fallback if Namecheap forwarding stops after the move: Cloudflare Email Routing).

## Next steps

1. Nameservers switched → check `rdap.nominet.uk`, wait for the zone to be Active.
2. Claude: delete the 3 Landingsite web records, add Worker custom domains (root + www), root→www redirect (www stays canonical: siteUrl, sitemap and the old site all use it), Always Use HTTPS, check every page on the domain.
3. Send a test email to the domain address and confirm it still arrives.
4. Search Console (Domain property, TXT in Cloudflare), submit sitemap. Update Google Business Profile website.
5. Add Daniel's Web3Forms key, test every form. Cancel Landingsite only after that, with a day's buffer, (let it renew once on 21 Dec as cover).

## Housekeeping

- Dependabot pull requests are open; merge the green ones.
- Branch `claude/quirky-ptolemy-9gy30z` is out of date (only a skill copy, now kept in Noah's Claude account instead). Safe to delete on GitHub.
