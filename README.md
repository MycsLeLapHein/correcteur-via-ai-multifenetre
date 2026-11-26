# Correcteur via AI multifenêtre

Petit correcteur d'orthographe et de grammaire **en français** qui fonctionne dans **n'importe quelle application** (Discord, WhatsApp, navigateur, Word...), propulsé par l'API Gemini de Google.

Sélectionne un mot ou une phrase, appuie sur **F8** : le texte sélectionné est remplacé par la version corrigée. Comme c'est une IA qui corrige, elle comprend le sens de la phrase (ex. « laide » devient « l'aide » si le contexte l'exige), ce que les correcteurs à règles ratent.

## Fonctionnalités

- Marche partout où l'on peut sélectionner du texte (pas seulement Discord)
- Correction uniquement de la sélection (mot ou phrase)
- Icône dans la zone de notification (verte : prêt, orange : correction en cours, clic droit : quitter)
- Notifications Windows en cas d'erreur
- Réessais automatiques et modèle de secours en cas de surcharge de l'API (erreur 503)
- Presse-papiers d'origine restauré après chaque correction

## Installation (Windows)

1. Installe [Python 3](https://www.python.org/downloads/).
2. Installe les dépendances : `pip install -r requirements.txt`
3. Crée une clé API gratuite sur [Google AI Studio](https://aistudio.google.com/).
4. Copie `config.example.json` en `config.json` et remplace `COLLE_TA_CLE_ICI` par ta clé.
   Tu peux aussi utiliser la variable d'environnement `GEMINI_API_KEY`.
5. Lance `python correcteur.py`, ou double-clique sur `lancer_correcteur.vbs` pour un lancement sans fenêtre.

### Démarrage automatique

Fais **Windows + R**, tape `shell:startup`, puis place-y un raccourci vers `lancer_correcteur.vbs`.

## Utilisation

1. Sélectionne le texte à corriger.
2. Appuie sur **F8**.

## Configuration

Dans `correcteur.py` : `HOTKEY` (raccourci) et `MODELES` (liste des modèles Gemini, essayés dans l'ordre). Un modèle léger suffit pour ce usage.

## Sécurité et confidentialité

- **Ta clé API ne doit jamais être envoyée sur GitHub** : `config.json` est dans le `.gitignore`.
- Le texte sélectionné est envoyé à l'API Gemini. Dans le palier gratuit, Google peut utiliser les contenus pour améliorer ses produits : ne corrige pas de texte confidentiel (mots de passe, données personnelles).
- Le script simule Ctrl+C / Ctrl+V pour lire et remplacer la sélection, et écoute la touche F8 de façon globale.

## Limites

- Windows uniquement (testé sous Windows 11).
- Nécessite une connexion internet et une clé API Gemini.
- Les limites de requêtes du palier gratuit s'appliquent.
