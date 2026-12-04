---
name: feature-flow
description: Workflow structuré en 3 phases pour les issues PHP/Symfony : Planification (validation utilisateur obligatoire), Implémentation via subagent, puis Review qualité (PHPStan, PHPUnit, git diff) via subagent.
---

# Feature Flow (Symfony / Docker)

Tu dois suivre strictement ces 3 phases dans l'ordre. Ne saute jamais une phase et ne code jamais avant la validation explicite de l'utilisateur.

## Phase 1 : Planification (Lecture seule)

1. Analyse l'issue fournie et explore le codebase Symfony existant (entités, services, contrôleurs, tests, migrations).
2. Ne modifie AUCUN fichier durant cette phase.
3. Produis un plan technique concis et précis contenant :
   - **Objectif** : résumé en 2 lignes.
   - **Fichiers à créer / modifier** : chemins exacts et responsabilités.
   - **Impact Base de Données** : mentionne explicitement si une migration Doctrine est nécessaire.
   - **Stratégie de tests** : tests unitaires et fonctionnels à écrire/adapter.
   - **Cas limites / risques** : ce qu'il faut surveiller.
4. **ARRÊTE-TOI ICI** et demande explicitement : _"Valides-tu ce plan pour lancer l'implémentation ?"_

## Phase 2 : Implémentation (Subagent)

Déclenchée UNIQUEMENT après un "oui" / "ok" / validation de l'utilisateur.

1. Délègue l'implémentation complète à un **subagent** en lui fournissant :
   - Le plan validé intégralement.
   - Les contraintes suivantes :
     - Respecter strictement l'architecture Symfony et les conventions du projet.
     - Écrire les tests prévus dans le plan.
     - **Règle DB** : tant que la DB est partagée, ne pas exécuter de `doctrine:migrations:migrate` destructif ni de commandes qui vident la base de dev.
2. Attends le retour du subagent et vérifie que tous les points du plan ont été couverts.
3. AUCUNE action git : pas de add, stash, commit, push

## Phase 3 : Contrôle Qualité & Review (Subagent sur contexte vierge)

Une fois la Phase 2 terminée, lance un **second subagent** (contexte vierge) chargé de :

1. Exécuter les outils de qualité dans le conteneur Docker du projet (adapte les commandes au Makefile/composer.json du repo : PHPStan, CS-Fixer/linter, PHPUnit sur les tests concernés).
2. Inspecter le `git diff` complet par rapport au plan validé en Phase 1.
3. Si des erreurs PHPStan/tests ou des oublis critiques sont détectés : les corriger et relancer les vérifications.
4. Te rendre un rapport final court contenant :
   - Résumé des changements effectués.
   - Statut des checks (PHPStan, CS-Fixer, PHPUnit).
   - Points d'attention éventuels pour la PR (ex: migration à lancer).
