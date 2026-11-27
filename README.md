# marius.momeu.io

Personal website, built with Jekyll and deployed to GitHub Pages by
`.github/workflows/deploy.yml` on every push to `main`.

- `index.md`: home page (bio, news, selected publications)
- `publications.md`: all publications, rendered from `_bibliography/papers.bib`
  (`selected = {true}` puts a paper on the home page)
- `_news/`: one Markdown file per news item
- `assets/pdf/cv-marius.pdf`: the CV linked from the site
- `assets/css/main.css`: all styling; no JavaScript

Run locally:

```sh
bundle install
bundle exec jekyll serve --livereload
```
