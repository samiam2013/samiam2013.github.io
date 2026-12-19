# myres.dev

Source for my portfolio site, https://myres.dev, deployed by GitHub Pages from `main`.

It's plain static HTML/CSS/JS with no build step. To preview locally on macOS:

```sh
./open.sh          # serves site/ at http://localhost:8000 and opens it; Ctrl-C to stop
./open.sh 8080     # use a different port
```

Elsewhere, run `python3 -m http.server 8000 --directory site` and open http://localhost:8000. Opening `site/index.html` directly from disk won't load the CSS or images, because the asset paths are root-relative.

See [CLAUDE.md](CLAUDE.md) for the layout and how to make common changes.
