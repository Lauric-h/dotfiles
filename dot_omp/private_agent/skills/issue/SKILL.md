---
name: issue
description: Lit une issue GitHub, renomme la branche Git courante (feat/bug/tech) avec le numéro du ticket, résume le besoin en 3 lignes et attend les instructions.
---

# Démarrage d'issue

Quand l'utilisateur invoque ce skill avec une URL ou un numéro d'issue GitHub :

1. **Lis l'issue** (via `gh issue view` ou les outils disponibles).
2. **Renomme immédiatement la branche Git courante** avec `git branch -m` selon le type de ticket :
   - Feature -> `feat/<numero>/<slug-court-kebab-case>`
   - Bug -> `bug/<numero>/<slug-court-kebab-case>`
   - Tech / refacto / chore -> `tech/<numero>/<slug-court-kebab-case>`
3. **Résume le besoin en 3 lignes maximum** (objectif + points clés).
4. **Ne modifie aucun fichier** et demande à l'utilisateur s'il veut une implémentation directe ou passer en `/feature-flow`.
