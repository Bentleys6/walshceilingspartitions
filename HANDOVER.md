# Handover

Claude updates this at the end of every session; the session-start hook shows it at the start of the next one. Keep it short: current state, what's waiting and on whom, next steps. Overwrite old items, don't stack them.

_Last updated: 17 December 2026_

## Where things are

- The new site is on `main` and deploys to Cloudflare through GitHub Actions. **www.walshceilingspartitions.co.uk still shows the old Landingsite site**: the domain hasn't been moved yet.
- Security kit in place: headers, `npm run check`, GitHub "Check site", Dependabot, pre-push hook.

## Waiting on

- **Noah: deploys are broken.** Cloudflare rejects the `CLOUDFLARE_API_TOKEN` secret in this repo ("Invalid access token", 17 Dec). Make a new token (Cloudflare → My Profile → API Tokens → Create Token → "Edit Cloudflare Workers"), paste it into GitHub → this repo → Settings → Secrets and variables → Actions → `CLOUDFLARE_API_TOKEN` → Update, then re-run the latest failed "Check site" run. Main is ahead of what's deployed until then.

- **Daniel:** his own free Web3Forms account and access key (`formKeys.client` is empty, so forms say "please call us").
- **Daniel:** a real photo of a metal stud frame (the section is text-only, the homepage card shows a line drawing).
- **Noah:** check where the domain is registered (the Drive note says "walshceilingsandpartitions.co.uk" with "and"; the live site has no "and").

## Next steps

1. Add Daniel's key, send a test enquiry from every form.
2. Copy the domain's email (MX/TXT) records into Cloudflare, then move the domain (web-design skill, SOP step 8).
3. Cancel Landingsite only after the new site is live and an enquiry has arrived.

## Housekeeping

- Dependabot pull requests are open; merge the green ones.
- Branch `claude/quirky-ptolemy-9gy30z` is out of date (only a skill copy, now kept in Noah's Claude account instead). Safe to delete on GitHub.
