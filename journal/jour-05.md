# Jour 5 – 29/12/2026

## Appris
- Transactions : `BEGIN`, `COMMIT`, `ROLLBACK`, mode Manual Commit de DBeaver
- Méthode en 5 temps : SELECT avant, BEGIN, modification, SELECT après, COMMIT ou ROLLBACK
- Erreur dans une transaction PostgreSQL = ROLLBACK obligatoire ; déconnexion = annulation
- `RETURNING *` pour prouver ce qui a été modifié
- `ctid` pour supprimer une seule ligne d'un doublon complet
- `CREATE TABLE AS` ne copie pas la clé primaire
- Trace écrite d'une correction (en-tête, chiffres avant/après, résultat)
- SQL Server `TOP 10`, Oracle `FETCH FIRST 10 ROWS ONLY`

## Pratiqué
- Échauffement NOT EXISTS réussi sans aide (films sans exemplaire)
- UPDATE sans WHERE sur 599 lignes, annulé par ROLLBACK (15 inactifs avant et après)
- Tickets 101 à 105 : désactivation, nom en majuscules, doublon supprimé par ctid, changement de magasin
- Ticket 105-bis : correction d'une erreur validée (7 clients)
- Requête du top 10 réécrite pour SQL Server et Oracle

## Difficultés
- Condition du SELECT différente de celle de l'UPDATE (ticket 101)
- Commentaire et requête qui ne concordent pas (ctid, ticket 104)
- « Inactif » pris sur `activebool` au lieu de `active` : incohérence entre les deux colonnes (ticket 105)

## À revoir demain
- Demander la définition d'un mot ambigu avant toute modification
- Semaine 2, jour 1 : HTTP et API
