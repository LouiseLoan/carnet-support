# Jour 4 – 28/12/2026

## Appris
- Doublons : détecter avec `GROUP BY … HAVING COUNT(*) > 1`, puis examiner les lignes dans une deuxième requête
- Orphelins : `LEFT JOIN … IS NULL`, `NOT IN`, `NOT EXISTS` et le piège du NULL avec `NOT IN`
- **EXISTS / NOT EXISTS** : sous-requête corrélée évaluée pour chaque ligne, lien obligatoire, `SELECT 1` = seule l'existence compte
- Sous-requêtes : valeur calculée, liste, sous-requête dans le `FROM`, `AVG(SUM())` interdit
- Dates : `INTERVAL`, `::date`, `DATE_TRUNC('day')`, piège de `EXTRACT(DAY)`
- Différences SQLite / PostgreSQL

## Pratiqué
- Échauffement réussi sans aide après 11 jours de pause
- Doublon Susan Davis (id 101 et 110) : détecté, examiné, aucun film commun, rien modifié
- Exemplaires jamais loués de trois façons
- Clients au-dessus de la moyenne des dépenses (sous-requête à deux niveaux)
- SQL Murder Mystery résolu, bonus compris

## Difficultés
- Afficher l'id d'un doublon alors qu'il doit être dans le `GROUP BY`
- Imbriquer `SUM` et `AVG`
- EXISTS sans lien de corrélation, et mauvaise colonne (`check_in_time` au lieu de `check_in_date`)
- `EXTRACT(DAY)` qui ignore le mois et l'année
- Conclure qu'il s'agit de deux personnes à partir de films différents

## À revoir demain
- EXISTS / NOT EXISTS de mémoire (échauffement)
- Jour 5 : corriger sans risque (transactions)
