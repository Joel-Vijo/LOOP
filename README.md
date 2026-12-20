# Loop

Short, swipeable lessons that end. A Reels/Shorts-style feed for learning, with a finish line instead of an endless scroll.

## Layout
- `web/` static PWA (no build step). Lessons come from `web/cards.json`.
- `api/` optional FastAPI service serving the same cards (`GET /cards?topic=Python`).
- `.github/workflows/pages.yml` deploys `web/` to GitHub Pages on every push to `main`.

## Run locally
```bash
python3 -m http.server 8000 --directory web   # open http://localhost:8000
# optional API
pip install -r api/requirements.txt && uvicorn api.main:app --reload
```
On your phone, use your computer's LAN IP, or deploy first (below).

## Deploy free (GitHub Pages)
1. Create a GitHub repo and push this folder to `main`.
2. Repo Settings, then Pages, then Source: **GitHub Actions**.
3. Open `https://<user>.github.io/<repo>/` in Safari on iPhone, then Share, then **Add to Home Screen**.

Cloudflare Pages also works: build command none, output directory `web`.

## Adding cards
Append to `web/cards.json`. Fields: `topic`, `kind` (`lesson` or `quiz`), `title`, `code`, `explanation`, colours (`bg`, `fg`, `codeBg`), and for quizzes `options` plus `answer` (index). Verify every snippet by running it before you add it.

## Next steps
Card generation pipeline with execution-based verification, accounts and saved progress, spaced repetition, more topics.
