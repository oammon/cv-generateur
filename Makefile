# Générateur de CV — raccourcis. « make » ou « make aide » liste les commandes.
.PHONY: aide installer generer valider voir image lancer nettoyer

THEMES ?= flat stackoverflow elegant kendall macchiato onepage-plus
CV_FR  ?= exemple/cv-fictif.fr.json
CV_EN  ?= exemple/cv-fictif.en.json
PORT   ?= 8080

aide: ## Afficher cette aide
	@grep -E '^[a-z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

installer: ## Installer resume-cli et les thèmes (Node.js 18+)
	PUPPETEER_SKIP_DOWNLOAD=1 npm install --no-audit --no-fund

generer: ## Générer le site dans site/ (CV_FR, CV_EN, THEMES modifiables)
	CV_FR="$(CV_FR)" CV_EN="$(CV_EN)" THEMES="$(THEMES)" bash .scripts/generate.sh

valider: ## Vérifier les CV par rapport au schéma JSON Resume
	npx --no-install resume validate --resume "$(CV_FR)"
	npx --no-install resume validate --resume "$(CV_EN)"

voir: generer ## Générer puis servir le site sur http://localhost:$(PORT)
	cd site && python3 -m http.server $(PORT)

image: ## Construire l'image Docker
	docker build -t cv-generateur .

lancer: image ## Lancer l'image Docker sur http://localhost:$(PORT)
	docker run --rm -p $(PORT):80 cv-generateur

nettoyer: ## Supprimer site/ et node_modules/
	rm -rf site node_modules
