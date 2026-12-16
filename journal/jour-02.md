# Jour 2 – 16/12/2026

## Appris
- INNER, LEFT, RIGHT et FULL JOIN : quelles lignes sont gardées
- `LEFT JOIN … IS NULL` pour trouver ce qui manque
- COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING
- WHERE filtre les lignes, HAVING filtre les groupes
- Nombres sans apostrophes, guillemets doubles = colonnes en PostgreSQL
- NULL ou valeur par défaut : impact sur les moyennes
- Expressions et alias (`AS`) sur les colonnes et les tables
- Ordre d'exécution : FROM, WHERE, GROUP BY, HAVING, SELECT, DISTINCT, ORDER BY, LIMIT

## Pratiqué
- Reprise du jour 1 sur dvdrental (5 requêtes)
- SQLBolt leçons 7 à 12 : OUTER JOIN, NULL, expressions, agrégats (1 et 2), ordre d'exécution
- Films sans stock dans dvdrental : 958 en stock, 42 absents de l'inventaire
- Diagramme de la base dans DBeaver

## Difficultés
- DBeaver connecté à la base `postgres` au lieu de `dvdrental`
- Comprendre ce que garde un LEFT JOIN (toutes les lignes de gauche, pas « les NULL »)
- Date sans apostrophes dans l'échauffement

## À revoir demain
- Les 15 requêtes de jointures et d'agrégats sur dvdrental
