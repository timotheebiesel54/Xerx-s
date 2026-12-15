# Instructions pour Claude

## Mémoire de travail

La mémoire de tout le travail sur Xerxès est un vault Obsidian situé dans le dépôt **privé** `timotheebiesel54/Xerxes---3D-STL`, dossier `Xerxes-Vault/` (pas ici : ce dépôt est public).

À chaque session sur ce dépôt :
1. Clone aussi `timotheebiesel54/Xerxes---3D-STL` (l'ajouter à la session si besoin) et lis `Xerxes-Vault/00 Accueil.md`, `Xerxes-Vault/Points ouverts.md` et `Xerxes-Vault/04 Technique/Architecture du site.md`.
2. Avant de terminer, suis le protocole décrit dans le `CLAUDE.md` de ce dépôt-là : note de session dans `02 Sessions/`, décisions, points ouverts, chronologie, historique des PR. Commit et push sur la branche de la session.

## Conventions du dépôt
- HTML/CSS/JS vanilla, sans bundler ; scripts classiques chargés dans un ordre fixe, `js/main.js` en dernier.
- Aucune nouvelle dépendance : GSAP, ScrollTrigger et Lenis sont dans `js/vendor/`.
- Messages de commit en français (« Ajoute… », « Corrige… », préfixe de page si utile : « Maison : … »).

## Structure (depuis le 2026-12-14)
- `index.html` à la racine : page d'attente du **nouveau site** (en préparation).
- `supabase/` : configuration et migrations Supabase du nouveau site (projet « Maison Xerxès 2 », ref `qgwbyqedlcnxbrmybkzv`). Toute modification de la base passe par une migration dans `supabase/migrations/`. Le dossier `upabase/` est l'ancien schéma de la boutique, jamais appliqué à ce projet.
- `ancien-site/` : l'ancien site complet, mis de côté sans modification (seul `<base href>` passe à `/ancien-site/`), servi sur `/ancien-site/`. Les conventions ci-dessus (scripts dans un ordre fixe, `js/vendor/`) s'appliquent à cet ancien site.

## Identité visuelle (nouveau site)
- **Police : Gilda Display partout**, pour tout le texte du site (titres, paragraphes, liens, boutons). Hébergée dans `fonts/` (woff2, licence SIL OFL dans `fonts/OFL-GildaDisplay.txt`), déclarée en `@font-face`, repli `Georgia, 'Times New Roman', serif`. Une seule graisse (400) et pas d'italique : ne pas utiliser `font-style: italic` ni d'autres graisses (le navigateur les simulerait).
- Fond `#A14E3A` (terracotta), texte en blanc.
- **Aucune animation** sur le nouveau site (ni apparition, ni transition) : demandé par le client le 2026-12-15.
- Logo : `images/logo.webp` (« Maison Xerxès Genève » en blanc, fond transparent). Favicon : monogramme X blanc sur terracotta.
