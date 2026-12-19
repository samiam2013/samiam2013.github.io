# myres.dev

Personal portfolio site for Sam Myres, served at https://myres.dev.

## How it's built and deployed

- Plain static HTML/CSS/JS. **No build step, no generator.** Site files are served exactly as they are in the repo.
- Each push to `main` deploys through `.github/workflows/pages.yml` (Pages source: "GitHub Actions"; no Jekyll). The workflow copies only an explicit list of site files into the artifact: `index.html`, `assets/`, `CNAME`, `favicon.ico`, `apple-touch-icon.png`, `robots.txt`, `sitemap.xml`. **If you add a new top-level file or folder that should be served, add it to the `cp` line in the workflow**, or it won't be deployed. Repo-only files (README, LICENSE, CLAUDE.md, open.sh) are deliberately left out.
- `CNAME` records the custom domain; don't remove it.
- It was originally exported from Bootstrap Studio. **Bootstrap Studio is no longer the source of truth**: edit the files here directly. Don't re-export from Bootstrap Studio over these files; that would overwrite hand edits. (`*.bsdesign` is git-ignored.)

## Layout

- `index.html`: the whole site (one page). Sections in order: navbar, masthead header, `#portfolio`, `#about`, contact (`#portfolio-1`), footer, then the portfolio modals (`#portfolio-modal-N`) near the bottom.
- `assets/bootstrap/css/bootstrap.min.css` and `assets/bootstrap/js/bootstrap.bundle.min.js`: **stock** Bootstrap 5, byte-for-byte from the npm package (the JS is the bundle build, which includes Popper). Don't hand-edit them. To upgrade, drop in the same two files from a newer `bootstrap` release.
- `assets/css/styles.css`: the site theme (the "Freelancer" theme: masthead, portfolio captions, navbar shrink, fonts, and the teal/navy colors over Bootstrap's defaults). Linked right after Bootstrap. All style changes go here.
- `assets/css/Lato.css`, `assets/css/Montserrat.css`: self-hosted font-face rules pointing at `assets/fonts/`.
- `assets/fonts/font-awesome.min.css` and `fontawesome-webfont.*`: Font Awesome 4 icons (`fa fa-*` classes).
- `assets/js/freelancer.js`: scroll-to-top button and navbar shrink/collapse behavior.
- `assets/img/portfolio/<domain>.png`: one screenshot per portfolio project, named after the project's domain.
- `assets/documents/Resume.pdf`: resume. To update it, replace the file and keep the same name.
- `robots.txt`, `sitemap.xml`: SEO.

## Common tasks

**Add a portfolio project.** Do both of these:
1. Add a card in `#portfolio .row`: copy an existing `col-md-6 col-lg-4` block and point its `href` at a new `#portfolio-modal-N`.
2. Add the matching modal: copy a `<div class="modal ..." id="portfolio-modal-N">` block and update the title, image and description. Wrap the modal screenshot in a link to the live project (`target="_blank" rel="noopener"`); if the project is no longer hosted, leave the image unlinked. Give every image `alt` text.

Put the screenshot in `assets/img/portfolio/<domain>.png`. Cards are in a 3-column grid on large screens, so keep the count a multiple of 3 where possible.

**Change the theme color.** It's set inline on `<body>` (`--bs-primary` / `--bs-primary-rgb`), and also in `assets/css/styles.css`, where `#18bc9c` (primary) and `#2c3e50` (secondary) and their shades are written out in full. Update both.

## Previewing and verifying

- Local preview. Paths are root-relative (`/assets/...`), so serve from the repo root; don't open the file directly:
  `./open.sh [port]` (macOS: starts the server and opens the browser; Ctrl-C stops it), or
  `python3 -m http.server 8000` and open http://localhost:8000. As an agent, prefer the plain server command plus a headless screenshot, so you don't open the user's browser.
- Visual check with headless Chrome:
  `"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --hide-scrollbars --window-size=1280,2600 --screenshot=/tmp/page.png http://localhost:8000/`
  Also check a narrow width (e.g. `400,4200`) for the mobile layout.
- After a merge, confirm the deploy by comparing live files with the repo, e.g. `curl -s https://myres.dev/index.html | cmp - index.html`. Pages caches for about 10 minutes.

## Conventions

- Work on a branch and open a PR against `main`; don't push to `main` directly unless asked. Merging deploys to production.
- Keep HTML readable and indented; don't minify.
- No cache-busting query strings (`?h=...`) on asset URLs.
- Don't add trackers or analytics, or anything that needs a build step, without asking.
- Don't commit `.DS_Store` or `*.bsdesign`.
