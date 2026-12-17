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
- Texte et dates entre apostrophes, nombres sans : `length > 180`. Sans apostrophes, `2026-01-01` devient un calcul (= 2024).
- Guillemets doubles = nom de colonne en PostgreSQL : `!= ""` provoque une erreur, on écrit `!= ''`.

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
- 0 ligne avec `IS NULL` ne prouve pas que la colonne est obligatoire : vérifier la contrainte **Not Null** (DBeaver, table, Colonnes).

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
- Ex æquo avec `LIMIT` : ajouter un second critère de tri pour un résultat stable.

## Jointures
| Jointure | Lignes gardées |
| --- | --- |
| `INNER JOIN` | seulement celles qui ont une correspondance |
| `LEFT JOIN` | toutes celles de gauche (NULL à droite si pas de correspondance) |
| `RIGHT JOIN` | toutes celles de droite (on préfère inverser et écrire un LEFT) |
| `FULL JOIN` | toutes celles des deux côtés (comparer deux listes) |

- Table de gauche = celle écrite après `FROM`. Je choisis celle dont je veux voir **toutes** les lignes.
- La clé primaire d'une table est reliée à la clé étrangère de l'autre dans le `ON`.
- `LEFT JOIN … WHERE droite.id IS NULL` = ce qui n'a pas de correspondance (données orphelines, éléments manquants).
- `LEFT JOIN` + `WHERE droite.col IS NOT NULL` = un `INNER JOIN` déguisé.
- Un `INNER JOIN` fait disparaître des lignes **sans erreur** : cause classique de « je ne vois pas mon élément ».
- `LEFT OUTER JOIN` = `LEFT JOIN` (le mot OUTER est facultatif, idem pour RIGHT et FULL).

```sql
-- Films absents de l'inventaire (dvdrental : 42)
SELECT f.film_id, f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
WHERE i.inventory_id IS NULL;
```
Vérifié sur dvdrental : 1000 films = 958 en stock (INNER JOIN) + 42 sans stock.

## Agrégats
| Fonction | Renvoie |
| --- | --- |
| `COUNT(*)` | le nombre de lignes |
| `COUNT(col)` | le nombre de lignes où `col` n'est pas NULL |
| `SUM`, `AVG`, `MIN`, `MAX` | somme, moyenne, minimum, maximum |
| `ROUND(x, 2)` | arrondit à 2 décimales : `ROUND(AVG(amount), 2)` |

```sql
SELECT customer_id, SUM(amount) AS total
FROM payment
WHERE amount > 0              -- filtre les lignes, avant le regroupement
GROUP BY customer_id
HAVING SUM(amount) > 180      -- filtre les groupes, après le calcul
ORDER BY total DESC;
```
- Sans `GROUP BY` : un seul chiffre pour toute la table. Avec : un chiffre par groupe.
- Toute colonne du `SELECT` est soit dans un agrégat, soit dans le `GROUP BY`.
- Exception PostgreSQL : regrouper par la clé primaire suffit pour afficher les autres colonnes de la table (refusé par SQL Server et Oracle).
- Toujours garder l'id dans le `GROUP BY` : regrouper par nom fusionne les homonymes.
- `COUNT(cle_de_droite)` plutôt que `COUNT(*)` après un LEFT JOIN, pour compter 0 et pas 1.
- Un `GROUP BY` ne crée pas de groupe vide : les mois sans location n'apparaissent pas.
- NULL ou valeur par défaut (0, '') : un 0 à la place d'une donnée inconnue fausse les moyennes (`AVG` ignore les NULL, pas les 0).

## Expressions et alias
```sql
SELECT title, rental_rate * 2 AS tarif_double, length / 60.0 AS duree_heures
FROM film AS f
WHERE length / 60.0 > 3;
```
- Calculs possibles dans le `SELECT` et le `WHERE` (+, -, *, /, fonctions comme `ABS`, `ROUND`).
- `AS` nomme une colonne calculée ou raccourcit un nom de table (`film AS f`, ou `film f`).
- `/ 60` entre entiers = division entière : écrire `60.0` pour garder les décimales.

## Ordre d'exécution d'une requête
| Ordre | Clause |
| --- | --- |
| 1 | `FROM` et `JOIN` |
| 2 | `WHERE` |
| 3 | `GROUP BY` |
| 4 | `HAVING` |
| 5 | `SELECT` (calcul des expressions et alias) |
| 6 | `DISTINCT` |
| 7 | `ORDER BY` |
| 8 | `LIMIT` / `OFFSET` |

- Un alias du `SELECT` n'existe pas encore dans `WHERE` ni `HAVING` : y répéter l'expression.
- Il est utilisable dans `ORDER BY` (et, en PostgreSQL seulement, dans `GROUP BY`).

## Dates par période
```sql
SELECT DATE_TRUNC('month', rental_date) AS mois, COUNT(*) AS nb
FROM rental
GROUP BY DATE_TRUNC('month', rental_date)
ORDER BY mois;
```
- `DATE_TRUNC('month', d)` ramène une date au 1er du mois. Aussi `'day'`, `'week'`, `'year'`.
- `TO_CHAR(d, 'YYYY-MM')` pour un affichage lisible.
- Mot réservé (`month`, `language`) : DBeaver l'entoure de guillemets. Préférer un alias en français (`mois`).

## Réflexes support
- Demander la définition métier avant d'écrire (CA « par magasin » = magasin du client ou de l'encaissement ?).
- Une requête = une question. Une anomalie trouvée en route se signale à part, avec sa propre requête.
- Identifier un client par un critère unique (email, id), jamais par le nom.
- Partir de la table qui répond à la question (« ses paiements » → `FROM payment`).
- Une vue (ex. `customer_list`) cache des jointures : pour compter, utiliser la table source.
- Choisir le bon niveau : « film jamais loué » ≠ « exemplaire jamais loué ».
- Lire le message d'erreur en entier : il donne souvent la solution.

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
- DBeaver : une connexion par base (base `dvdrental` dans la connexion). Vérifier avec `SELECT current_database();`.
- Diagramme de la base : clic droit sur le schéma `public`, Voir le diagramme.
- `PS C:\...>` = PowerShell, `dvdrental=#` = PostgreSQL. Le SQL ne se tape que dans psql.
