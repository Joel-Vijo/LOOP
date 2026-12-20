# Loop

Short, swipeable lessons that end. A Reels/Shorts-style feed for learning, with a finish line instead of an endless scroll.

## Layout
- `web/` static PWA (no build step). Lessons come from `web/cards.json`.
- `supabase/migrations/` contains the database schema and row-level security policies for accounts, lesson progress, saved lessons, likes, and quiz attempts.
- `api/` optional FastAPI service serving the same cards (`GET /cards?topic=Python`). The web app currently connects directly to Supabase.
- `.github/workflows/pages.yml` deploys `web/` to GitHub Pages on every push to `main`.

## Supabase setup
1. Create a Supabase project.
2. Run `supabase/migrations/20261220000000_initial_schema.sql` in the Supabase SQL Editor.
3. Copy the project URL and publishable key (or legacy `anon` key) into `web/config.js`. These are public browser values; never put a `service_role` key there.
4. In Authentication settings, set the site URL and allowed redirect URLs for your local address and deployed site. Enable email/password sign-in.

The app supports email/password registration, sign-in, and sign-out. Supabase's email-confirmation setting determines whether new accounts must confirm by email. Google sign-in and password-reset UI are not wired up yet.

## Run locally
```bash
python3 -m http.server 8000 --directory web   # open http://localhost:8000
# optional cards API
pip install -r api/requirements.txt && uvicorn api.main:app --reload
```
On your phone, use your computer's LAN IP, or deploy first (below).

## Deploy free
For Cloudflare Pages, connect the repository, use `web` as the output directory, and leave the build command empty. The Supabase URL and publishable key in `web/config.js` are public client configuration; database access is restricted by the migration's row-level security policies.

GitHub Pages is also configured: push to `main`, then enable **GitHub Actions** as the Pages source in repository settings. Open the published URL in Safari on iPhone, then Share, then **Add to Home Screen**.

## Adding cards
Append to `web/cards.json`. Every card needs a unique, stable `id` as well as `topic`, `kind` (`lesson` or `quiz`), `title`, `code`, `explanation`, colours (`bg`, `fg`, `codeBg`), and for quizzes `options` plus `answer` (index). Do not change an existing ID when editing or reordering a card. Verify every snippet by running it before you add it.

## Next steps
Google sign-in, password recovery, offline progress sync, spaced repetition, and more topics.
