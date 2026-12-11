# SpareRollSite

Spare Roll website for the App Store / download page: landing, privacy and support, in English (`/`) and Spanish (`/es/`). Plain HTML and one CSS file, no build, no JavaScript tracking, no third-party fonts or analytics. Same approach as Little Chats (`~/projects/littlechats-site`): hand-written static pages served by GitHub Pages from the root of `main` of a separate public repo (the app repo is private).

- **Preview:** open `index.html` from disk (links are relative, work from a folder or a `github.io/<repo>/` subpath).
- **Check:** `python3 scripts/check.py` (broken links, missing alt/title/lang, external URLs).
- **Support email:** `spareroll [at] amauryvela.com` is a PLACEHOLDER. Change with `scripts/set-email.sh user domain`.
- **Icon:** `assets/` holds the interim app icon (variant I3 "tilt-strong", Default 1024, resized). Replace the three PNGs when the final icon exists.
- **Not yet published.** No git remote is set. Nothing has been pushed.

## Publish (manual steps for Amaury)

1. Review the pages. Decide the support email (above) and run `scripts/set-email.sh`; commit.
2. Run `scripts/publish.sh` (or `--dry-run` first). It checks the site, creates the PUBLIC repo `AmauryVela/spareroll-site` if missing (GitHub Pages needs a public repo on a free plan), pushes `main`, and enables Pages from `main` / root. Needs `gh auth login` and SSH to GitHub.
   - Manual alternative: create the repo on GitHub, `git remote add origin git@github.com:AmauryVela/spareroll-site.git`, `git push -u origin main`, then Settings → Pages → Deploy from a branch → `main` / `(root)`.
3. Wait about a minute, then open these and confirm all load:
   - https://amauryvela.github.io/spareroll-site/
   - https://amauryvela.github.io/spareroll-site/privacy/
   - https://amauryvela.github.io/spareroll-site/support/
   - Spanish: same with `/es/` after the repo name.

### Custom domain option (spareroll.com)

spareroll.com is unregistered as of 2026-12-10. If you register it: Settings → Pages → Custom domain → `spareroll.com`, keep "Enforce HTTPS", and at the registrar add `A` records `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` for the apex (and `CNAME www` → `amauryvela.github.io`). GitHub then writes a `CNAME` file into the repo; pull it. The URLs become `https://spareroll.com/`, `/privacy/`, `/support/`. Until then, use the github.io URLs; changing the URL later in App Store Connect is easy.

### App Store Connect (Mac App Store listing, later)

- **Support URL:** `https://amauryvela.github.io/spareroll-site/support/`
- **Privacy Policy URL:** `https://amauryvela.github.io/spareroll-site/privacy/`
- **Marketing URL (optional):** `https://amauryvela.github.io/spareroll-site/`
- App Privacy label: "Data Not Collected" (matches the policy; confirm against the shipping build, see below).

## Verify before going live

- The policy says Full Disk Access is used by the first release only. If the App Store build goes PhotoKit-only (B7), edit that bullet in both languages.
- If the Developer ID build ships with Sparkle updates, the app contacts the update feed; add one sentence to the policy.
- The data folder in "Delete everything" is today's `~/Library/Application Support/PhotosTracker`; it changes with the bundle ID migration (R1).
- "Open source later" is stated on the landing page; remove if that plan changes.
