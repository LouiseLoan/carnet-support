# Jour 3 – 17/12/2026

## Appris
- Enchaîner plusieurs JOIN en suivant le chemin du diagramme
- Vues : pratiques, mais elles cachent des jointures
- Choisir le bon niveau de détail (film ou exemplaire) et la bonne table de départ
- Alias interdit dans HAVING, accepté dans ORDER BY (et GROUP BY en PostgreSQL)
- Regroupement par la clé primaire en PostgreSQL
- `DATE_TRUNC('month', date)` pour ramener un timestamp au 1er du mois et regrouper par mois, `TO_CHAR` pour l'afficher
- `ROUND(AVG(x), 2)` pour arrondir une moyenne
- Mots réservés (`month`, `language`) mis entre guillemets par DBeaver

## Pratiqué
- Échauffement réussi sans aide (films absents de l'inventaire)
- Les 15 requêtes de jointures et d'agrégats sur dvdrental, corrigées et enregistrées

## Difficultés
- Erreur GROUP BY sur les colonnes non agrégées
- Films jamais loués : raisonnement au niveau de l'exemplaire au lieu du film
- Interprétations trop rapides (comptes créés à la location)

## À revoir demain
- Doublons (GROUP BY + HAVING), données orphelines, sous-requêtes
- PostgreSQL Exercises : Joins and Subqueries, Aggregation
