# Fiche SQL

## Structure d'une requête
```sql
SELECT nom, email
FROM utilisateur
WHERE ville = 'Lyon' AND date_inscription >= '2026-01-01'
ORDER BY date_inscription DESC
LIMIT 10 OFFSET 0;
```
- Ordre : SELECT, FROM, WHERE, ORDER BY, LIMIT/OFFSET.
- Apostrophes pour les valeurs, jamais pour les colonnes : `'date_inscription'` = du texte, pas la colonne (pas d'erreur, mais résultat faux).
- Dates au format ISO : `'2026-01-01'`.

## Filtres
| Opérateur | Exemple |
| --- | --- |
| `=`, `!=`, `<`, `>`, `<=`, `>=` | `length > 180` |
| `BETWEEN a AND b` (bornes incluses) | `year BETWEEN 2000 AND 2010` |
| `IN`, `NOT IN` | `rating IN ('PG', 'PG-13')` |
| `LIKE` (sensible à la casse) | `email LIKE '%@gmail.com'` |
| `ILIKE` (insensible, PostgreSQL) | `title ILIKE '%love%'` |
| `IS NULL`, `IS NOT NULL` | `email IS NULL` |

- `%` = n'importe quelle suite de caractères, `_` = un seul caractère.
- `= NULL` ne marche jamais : NULL = inconnu. `''` et NULL sont différents.

## Période de dates
```sql
WHERE date_commande >= '2026-01-01'
  AND date_commande <  '2026-02-01'
```
- `'2026-01-31'` = le 31 à 00:00 : `BETWEEN ... AND '2026-01-31'` exclut le 31 dans la journée.
- `BETWEEN` inclut la borne de fin : `AND '2026-02-01'` attrape le 1er février à minuit.

## Tri et dédoublonnage
- `DISTINCT` s'applique à toute la ligne sélectionnée.
- `ORDER BY col1 DESC, col2 ASC` : tri principal puis secondaire.
- Sans `ORDER BY`, ordre non garanti. `LIMIT` sans tri = lignes au hasard.

## INNER JOIN
```sql
SELECT m.title, b.domestic_sales
FROM movies m
INNER JOIN boxoffice b ON m.id = b.movie_id;
```
- Relie la clé primaire d'une table à la clé étrangère de l'autre.
- Les lignes sans correspondance disparaissent du résultat.

## PostgreSQL sous Windows
```powershell
psql --version
psql -U postgres -l
psql -U postgres -c "CREATE DATABASE dvdrental;"
pg_restore -U postgres -d dvdrental -v "C:\chemin\dvdrental.tar"
psql -U postgres -d dvdrental -c "SELECT count(*) FROM film;"
Get-ChildItem -Path $HOME -Recurse -Filter "dvdrental*"
```
- « psql n'est pas reconnu » : ajouter `C:\Program Files\PostgreSQL\19\bin` dans la variable `Path` (pas une nouvelle variable), puis rouvrir PowerShell.
- Mot de passe invisible à la frappe : normal.
- Une commande à la fois.
- `PS C:\...>` = PowerShell, `dvdrental=#` = PostgreSQL. Le SQL ne se tape que dans psql.
