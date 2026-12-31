# Maintenance

Use the Ruby version in `.ruby-version`, and run everything from the repo root.

## Everyday use

```sh
bash tools/run.sh                      # preview the site locally
bash tools/test.sh                     # production build and checks
bash tools/new-post.sh "LND: Some Bug" # start a new post
```

## Upgrade Chirpy

```sh
bundle update jekyll-theme-chirpy
bash tools/test.sh
bash tools/run.sh -p
```

1. Look over the pages on desktop and mobile, in light and dark mode. Check
   link and card hovers, and the archive timeline.
2. If the palette check fails, compare Chirpy's new CSS with
   `_sass/_palette.scss` and update the overrides.
3. Commit `Gemfile.lock` with the upgrade.

The `-p` preview caches pages offline. If you see an old version, clear the
site data in your browser.
