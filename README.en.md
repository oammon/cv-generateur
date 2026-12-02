# Resume generator

🇫🇷 [Version française](README.md)

One [JSON Resume](https://jsonresume.org/schema/) file, **six themes**, **two languages**, one web page ready to publish.

**Demo** (fictional resume of "Camille Exemple"): https://oammon.github.io/cv-generateur/

> ⚠️ The demo resume is **fictional**: the person, companies and projects are made up to show how the themes render.

## What it does

- Turns your JSON Resume file (French and English) into HTML pages with [JSON Resume CLI](https://github.com/jsonresume/resume-cli);
- in 6 open-source themes: `flat`, `stackoverflow`, `elegant`, `kendall`, `macchiato`, `onepage-plus`;
- adds a home page with a theme menu, an FR/EN switch and a full-screen button;
- publishes as is: static folder, Docker image (nginx) or GitHub Pages.

## Quick start

Requirements: Node.js 18 or later (or just Docker).

```bash
make installer   # installs resume-cli and the themes
make generer     # builds the site into site/
make voir        # serves site/ on http://localhost:8080
```

Without Make: `npm install` then `bash .scripts/generate.sh`.

## Using your own resume

1. Copy `exemple/cv-fictif.fr.json` and `exemple/cv-fictif.en.json` and replace the content with yours (schema: https://jsonresume.org/schema/).
2. Check them: `make valider CV_FR=mon-cv.json CV_EN=my-cv.json`.
3. Build: `make generer CV_FR=mon-cv.json CV_EN=my-cv.json`.
4. To keep only some themes: `make generer THEMES="flat elegant"`.

A photo or avatar goes next to the JSON file and is referenced in `basics.image`.

## With Docker

```bash
docker build -t cv-generateur .
docker run --rm -p 8080:80 cv-generateur   # http://localhost:8080
```

## Publishing on GitHub Pages

The `.github/workflows/pages.yml` workflow builds the site on every push to `main` and publishes it.
In the repository settings: *Settings → Pages → Source: GitHub Actions*.

## Layout

| Path | Purpose |
|---|---|
| `.scripts/generate.sh` | build (themes × languages + home page) |
| `page/accueil.html` | home page template (`{{OPTIONS}}` = theme list) |
| `exemple/` | fictional FR/EN resume and its avatar |
| `Dockerfile` | image: build then nginx |
| `Makefile` | shortcuts (`make aide`) |
| `.github/workflows/pages.yml` | GitHub Pages demo |
| `.gitleaks.toml` | secret detection rules |

## Help and versions

- Help: this README and `make aide`.
- Changes: [CHANGELOG.md](CHANGELOG.md).

## Licence

[MIT](LICENSE). The themes and JSON Resume CLI keep their own licences (MIT).
