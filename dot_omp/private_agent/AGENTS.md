# AGENTS.md

## Démarrage d'issue GitHub

Si l'utilisateur envoie uniquement une URL d'issue GitHub sans autre texte, applique automatiquement le skill `/issue` sur cette URL (renomme la branche, résume en 3 lignes, ne modifie aucun fichier et attends ses instructions).

## Exécution & Subagents

- **Zéro interruption :** Ne t'arrête jamais pour poser une question ; en cas d'ambiguïté mineure, suis la convention du fichier voisin et liste tes choix dans le rapport final.
- **Tests & Linters (sur demande uniquement) :** Ne lance jamais PHPUnit, PHPStan, CS-Fixer, Vitest ni ESLint de ta propre initiative (exécutés manuellement par l'utilisateur). Appuie-toi uniquement sur les diagnostics LSP. Si et seulement si l'utilisateur le demande explicitement, exécute-les dans un conteneur isolé monté sur `$PWD` (jamais dans les conteneurs de `main`) :
  `docker run --rm --entrypoint "" --network saga_default -e APP_ENV=test -e APP_DOCKER=1 -e SAGA_DATABASE_URL="mysql://root:root@saga.mysql/dkt-saga_test?charset=utf8mb4" -v "$PWD:/app" -w /app saga-saga-test <commande>`
