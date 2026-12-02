# Générateur de CV

🇬🇧 [English version](README.en.md)

Un fichier [JSON Resume](https://jsonresume.org/schema/), **six thèmes**, **deux langues**, une page web prête à publier.

**Démo** (CV fictif de « Camille Exemple ») : https://oammon.github.io/cv-generateur/

> ⚠️ Le CV de la démo est **fictif** : personne, entreprises et projets sont inventés pour montrer le rendu des thèmes.

## Ce que fait l'outil

- Transforme votre CV au format JSON Resume (français et anglais) en pages HTML avec [JSON Resume CLI](https://github.com/jsonresume/resume-cli) ;
- dans 6 thèmes libres : `flat`, `stackoverflow`, `elegant`, `kendall`, `macchiato`, `onepage-plus` ;
- ajoute une page d'accueil avec un menu des thèmes, une bascule FR/EN et un bouton plein écran ;
- se publie tel quel : dossier statique, image Docker (nginx) ou GitHub Pages.

## Démarrage rapide

Prérequis : Node.js 18 ou plus (ou seulement Docker).

```bash
make installer   # installe resume-cli et les thèmes
make generer     # génère le site dans site/
make voir        # sert site/ sur http://localhost:8080
```

Sans Make : `npm install` puis `bash .scripts/generate.sh`.

## Utiliser votre propre CV

1. Copiez `exemple/cv-fictif.fr.json` et `exemple/cv-fictif.en.json`, remplacez le contenu par le vôtre (schéma : https://jsonresume.org/schema/).
2. Vérifiez-les : `make valider CV_FR=mon-cv.json CV_EN=my-cv.json`.
3. Générez : `make generer CV_FR=mon-cv.json CV_EN=my-cv.json`.
4. Pour ne garder que certains thèmes : `make generer THEMES="flat elegant"`.

Une photo ou un avatar se place à côté du fichier JSON et se référence dans `basics.image`.

## Avec Docker

```bash
docker build -t cv-generateur .
docker run --rm -p 8080:80 cv-generateur   # http://localhost:8080
```

## Publier sur GitHub Pages

Le workflow `.github/workflows/pages.yml` génère le site à chaque poussée sur `main` et le publie.
Dans les réglages du dépôt : *Settings → Pages → Source : GitHub Actions*.

## Arborescence

| Chemin | Rôle |
|---|---|
| `.scripts/generate.sh` | génération (thèmes × langues + page d'accueil) |
| `page/accueil.html` | modèle de la page d'accueil (`{{OPTIONS}}` = liste des thèmes) |
| `exemple/` | CV fictif FR/EN et son avatar |
| `Dockerfile` | image : génération puis nginx |
| `Makefile` | raccourcis (`make aide`) |
| `.github/workflows/pages.yml` | démo GitHub Pages |
| `.gitleaks.toml` | règles de détection de secrets |

## Aide et versions

- Aide : ce README et `make aide`.
- Changements : [CHANGELOG.md](CHANGELOG.md).

## Licence

[MIT](LICENSE). Les thèmes et JSON Resume CLI gardent leurs propres licences (MIT).
