# kaxsa.app

The website for kaxsa's apps, served by GitHub Pages from a public repo, with the custom domain
kaxsa.app. One folder per app, each with its privacy policy at `kaxsa.app/<app>/privacy/`.

## Add an app

1. Make a folder with `index.md` (about the app).
2. Add a `copy` line for its policy in `sync-policies.sh`.
3. Add it to `index.md` and `privacy.md`.

## Update a policy

Edit it in the app's own repo (for a home app, `docs/privacy-policy.md`), then run
`sh sync-policies.sh` here, commit and push.

## Publish (first time)

Before publishing, each policy needs its contact email and effective date filled in, and a review.

1. `gh repo create cryosx/kaxsa.app --public --source . --push`
2. Turn on Pages: `gh api -X POST repos/cryosx/kaxsa.app/pages -f "source[branch]=main" -f "source[path]=/"`
3. At the domain registrar, point `kaxsa.app` at GitHub Pages with four A records:
   `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`
   (and optionally AAAA records `2606:50c0:8000::153` to `2606:50c0:8003::153`).
4. In the repo's Settings → Pages, check the custom domain is `kaxsa.app` and turn on
   **Enforce HTTPS** once the certificate is issued (`.app` domains only work over HTTPS).
