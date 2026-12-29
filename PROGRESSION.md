# Progression – Formation support applicatif

Date de démarrage : 15/12/2026
Jour en cours : Semaine 2, jour 1
Candidatures envoyées : 0 / 30

## Semaine 1 – SQL de diagnostic

### Jour 1 – Installation et révision des bases (15/12)
- [x] PostgreSQL installé et fonctionnel
- [x] DBeaver installé et connecté à PostgreSQL
- [x] Base dvdrental importée et interrogeable
- [x] Révision de SELECT, WHERE, ORDER BY
- [x] Dépôt GitHub `carnet-support` créé avec sa structure
Bilan : PostgreSQL 19.0 et DBeaver opérationnels (preuve : `SELECT version();` dans DBeaver). SQLBolt leçons 1 à 6 terminées. Bases SQL plus fragiles que prévu : requête d'échauffement écrite avec aide, piège des apostrophes sur une colonne, BETWEEN sur les dates. Installation laborieuse mais formatrice (Path, fichier introuvable, PowerShell contre psql). Fiche `sql.md` et journal publiés sur GitHub (premier push réussi).
À reprendre : rien (rattrapé le 16/12).

### Jour 2 – Jointures et agrégats (16/12)
- [x] INNER JOIN et LEFT JOIN maîtrisés
- [x] COUNT, SUM, AVG, MIN, MAX
- [x] 15 requêtes écrites et corrigées
Bilan : reprise du jour 1 faite (dvdrental vérifiée, 5 requêtes, 3 justes du premier coup). SQLBolt 7 à 12 terminé. Différence INNER/LEFT comprise et vérifiée sur dvdrental (958 + 42 = 1000). WHERE et HAVING compris. Agrégats vus sur SQLBolt mais pas encore pratiqués sur dvdrental.
À reprendre : rien (15 requêtes faites le 17/12, enregistrées dans `exercices/semaine-1/jour-02-jointures-agregats.sql`).

### Jour 3 – Trouver des doublons et des données orphelines (17/12 et 28/12)
- [x] GROUP BY et HAVING pour trouver des doublons
- [x] LEFT JOIN avec IS NULL pour trouver des données orphelines
- [x] Sous-requêtes
Bilan : 15 requêtes du jour 2 faites le 17/12. Le 28/12 : doublon Susan Davis trouvé et examiné sans modification, orphelins trouvés de trois façons, sous-requête à deux niveaux réussie avec aide (AVG de SUM).
À reprendre : rien.

### Jour 4 – Enquêter dans une base (28/12)
- [x] EXISTS et NOT EXISTS
- [x] Fonctions de date : ce qui a été créé ou modifié hier, la semaine dernière
- [x] SQL Murder Mystery résolu
Bilan : jours 3 et 4 fusionnés après 11 jours de pause. Échauffement réussi sans aide. NOT EXISTS réussi du premier coup en exercice, mais oubli du lien de corrélation au Murder Mystery. Piège EXTRACT(DAY) corrigé. Murder Mystery résolu avec le bonus (commanditaire). Fichier `exercices/semaine-1/jour-04-murder-mystery.sql`.
À reprendre : rien.

### Jour 5 – Corriger sans risque (29/12)
- [x] Toujours un SELECT avec la même condition avant un UPDATE ou un DELETE
- [x] Travailler dans une transaction : BEGIN, vérifier le nombre de lignes, puis COMMIT ou ROLLBACK
- [x] Garder une trace écrite des requêtes passées en production
- [x] Notions sur les différences avec SQL Server et Oracle (TOP ou ROWNUM, fonctions de date)
Bilan : échauffement NOT EXISTS réussi sans aide. UPDATE sans WHERE (599 lignes) annulé par ROLLBACK. 5 tickets de correction sur `customer_copie` avec trace écrite, plus un 105-bis pour corriger une erreur validée (« inactif » pris sur `activebool` au lieu de `active`). Incohérence ctid entre commentaire et requête au ticket 104. Top 10 réécrit en SQL Server et Oracle sans erreur. Fichier `exercices/requetes-diagnostic.sql` (20 requêtes).
À reprendre : rien.

## Semaine 2 – API, logs, Linux et réseau

### Jour 1 – HTTP et API
- [ ] Méthodes GET, POST, PUT, DELETE
- [ ] Codes 2xx, 4xx, 5xx ; savoir expliquer 401, 403, 404, 500 et 503
- [ ] Postman : appeler l'API Frankfurter, lire la réponse JSON, provoquer des erreurs volontairement
- [ ] Lire une documentation Swagger
Bilan :
À reprendre :

### Jour 2 – DevTools du navigateur
- [ ] Onglet Network : repérer une requête en erreur, son code, sa réponse
- [ ] Onglet Console : lire une erreur JavaScript
- [ ] Onglet Application : cookies, cache, stockage local
Bilan :
À reprendre :

### Jour 3 – Logs
- [ ] Niveaux de log : ERROR, WARN, INFO, DEBUG
- [ ] Lire une stack trace Java et trouver la ligne utile
- [ ] Erreurs fréquentes en production : timeout, connexion refusée, base saturée, droits insuffisants, fichier manquant
Bilan :
À reprendre :

### Jour 4 – Linux en ligne de commande
- [ ] WSL ou une VM Ubuntu installé et fonctionnel
- [ ] Commandes : cd, ls, cat, less, tail -f, grep, find, ps, df, chmod, ssh
- [ ] Chercher toutes les erreurs d'une heure donnée dans un fichier de log avec grep
- [ ] Bandit niveaux 0 à 10 terminés
Bilan :
À reprendre :

### Jour 5 – Réseau et Windows
- [ ] ping, nslookup, tracert ou traceroute, notion de port et de pare-feu
- [ ] Observateur d'événements Windows, notions d'Active Directory (compte bloqué, mot de passe expiré)
- [ ] Savoir distinguer en 2 minutes un problème réseau d'un problème applicatif
Bilan :
À reprendre :

## Semaine 3 – ITIL, tickets et méthode de diagnostic

### Jour 1 – Organisation du support et ITIL
- [ ] Niveaux N1, N2, N3 : qui fait quoi et quand escalader
- [ ] Incident, demande de service, problème, changement, mise en production
- [ ] Priorité selon impact et urgence, SLA, délais de prise en charge et de résolution
- [ ] Solution de contournement et correction définitive
Bilan :
À reprendre :

### Jour 2 – La méthode de diagnostic
- [ ] Les 6 étapes récitées sans aide
- [ ] 3 incidents simulés traités et évalués
Bilan :
À reprendre :

### Jour 3 – ServiceNow : prise en main
- [ ] Instance ServiceNow créée
- [ ] Cours « Welcome to ServiceNow » suivi
- [ ] 5 incidents créés, catégorisés et priorisés
- [ ] Chaque ticket rédigé pour qu'un collègue puisse le reprendre sans me poser de question
Bilan :
À reprendre :

### Jour 4 – ServiceNow : certification et traitement complet
- [ ] Micro-certification obtenue
- [ ] 10 incidents au total créés, catégorisés, priorisés, commentés, escaladés si besoin et clôturés
- [ ] Base de connaissances et tableau de bord de suivi découverts
Bilan :
À reprendre :

### Jour 5 – Communication
- [ ] Mail d'incident en 5 lignes : constat, impact, actions en cours, contournement, prochaine communication
- [ ] Expliquer un problème technique à un non-technicien, sans jargon
- [ ] Phrases pour gérer un utilisateur mécontent : écouter, reformuler, annoncer un délai réaliste
Bilan :
À reprendre :

## Semaine 4 – Laboratoire de support, portfolio et entretiens

### Jour 1 – Docker et PostgreSQL
- [ ] Docker Desktop installé
- [ ] PostgreSQL lancé en conteneur, dvdrental chargée
- [ ] Dépôt `labo-support-applicatif` créé
Bilan :
À reprendre :

### Jour 2 – GLPI et anomalies
- [ ] GLPI lancé en conteneur et accessible dans le navigateur
- [ ] Utilisateurs créés dans GLPI
- [ ] Anomalies introduites volontairement : doublons, commandes sans client, statuts incohérents
Bilan :
À reprendre :

### Jour 3 – Traiter les incidents (1/2)
- [ ] 10 incidents saisis
- [ ] 5 incidents résolus avec la méthode de diagnostic, mes requêtes SQL et mon script de logs
Bilan :
À reprendre :

### Jour 4 – Traiter les incidents (2/2)
- [ ] 10 incidents résolus au total
- [ ] 5 fiches de base de connaissances réutilisables rédigées
Bilan :
À reprendre :

### Jour 5 – Publier et préparer les entretiens
- [ ] Projet publié sur GitHub avec un README clair
- [ ] Projet ajouté au CV, au profil LinkedIn et à louiseloan.github.io
- [ ] Simulation d'entretien complète réalisée et bilan fait
Bilan :
À reprendre :

## Validations hebdomadaires
- [x] Validation semaine 1 : 20 requêtes de diagnostic écrites sur dvdrental et gardées dans un fichier
- [ ] Validation semaine 1 : CV adapté au support applicatif
- [ ] Validation semaine 2 : script Bash qui extrait les lignes ERROR d'un log et les compte par heure
- [ ] Validation semaine 2 : 10 premières candidatures envoyées
- [ ] Validation semaine 3 : méthode de diagnostic déroulée à voix haute sur 3 incidents
- [ ] Validation semaine 3 : micro-certification ServiceNow obtenue
- [ ] Validation semaine 3 : 10 candidatures de plus envoyées
- [ ] Validation du mois : projet de support publié et présentable en 3 minutes
- [ ] Validation du mois : au moins 30 candidatures envoyées
- [ ] Validation du mois : micro-certification ajoutée au CV et à LinkedIn

## Points faibles à retravailler
- Écrire une requête SELECT complète sans aide (échauffement à refaire)
- Apostrophes : texte et dates oui, nombres et colonnes non (guillemets doubles = colonnes en PostgreSQL)
- NULL = inconnu, d'où IS NULL (savoir expliquer le pourquoi)
- Conclure trop vite : 0 ligne ne prouve pas une règle (email jour 2, comptes créés à la location jour 3, doublon Susan Davis jour 4)
- Toujours mettre des alias sur les colonnes calculées
- Regarder les vraies valeurs d'une colonne avant de filtrer dessus
- Mot ambigu dans une demande (« inactif ») : demander la définition avant de modifier
- Trace écrite : commentaires et requête doivent concorder
- Git en ligne de commande (clone, status, add, commit, push)
- Vulgariser pour un non-technicien : partir d'une image concrète et répondre au problème de l'utilisateur (à travailler en semaine 3, jour 5)

## Certifications
- [ ] Micro-certification « Welcome to ServiceNow »
- [ ] Après le mois : Oracle AI Database Foundations Associate (1Z0-1195)
