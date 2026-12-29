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

## Doublons
```sql
-- 1. Détecter : même valeur métier, plusieurs lignes
SELECT first_name, last_name, COUNT(*) AS nb
FROM actor
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

-- 2. Examiner : afficher les lignes complètes (impossible dans la même requête de regroupement)
SELECT *
FROM actor
WHERE (first_name, last_name) IN (
    SELECT first_name, last_name FROM actor
    GROUP BY first_name, last_name HAVING COUNT(*) > 1
);
```
- Ajouter l'id au `GROUP BY` fait disparaître le doublon (une pile par id).
- Un doublon potentiel (Susan Davis, id 101 et 110) ne se fusionne **jamais** sur une hypothèse : documenter, demander confirmation au responsable des données.
- Des données différentes (films différents) sont compatibles avec les deux hypothèses : elles ne prouvent rien.

## Orphelins : 3 méthodes
| Méthode | Quand l'utiliser |
| --- | --- |
| `LEFT JOIN … WHERE droite.cle IS NULL` | pour afficher aussi des colonnes des deux tables |
| `NOT IN (sous-requête)` | à éviter si la colonne peut être NULL : un seul NULL = 0 ligne, sans erreur |
| `NOT EXISTS (sous-requête corrélée)` | le choix le plus sûr, souvent le plus rapide |

## EXISTS / NOT EXISTS (à bien retenir)
```sql
SELECT i.inventory_id, i.store_id, f.title
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE NOT EXISTS (
    SELECT 1
    FROM rental r
    WHERE r.inventory_id = i.inventory_id   -- lien avec la ligne en cours
);
```
- **Sous-requête corrélée** : elle est évaluée **pour chaque ligne** de la requête principale (« pour cet exemplaire-ci, existe-t-il une location ? »).
- **Sans la ligne de lien**, la question devient « existe-t-il **une** location quelconque ? » : vrai (ou faux) pour toutes les lignes. Erreur faite au Murder Mystery.
- `EXISTS` est vrai dès que la sous-requête renvoie **au moins une ligne**. Il ne lit jamais les valeurs.
- **`SELECT 1`** = valeur bidon, par convention : seule l'existence d'une ligne compte. `SELECT *` ou `SELECT r.rental_id` donnent le même résultat. Équivalent Kotlin : `isNotEmpty()`.
- `NOT EXISTS` = aucune ligne trouvée = orphelin.

## Sous-requêtes
```sql
-- Valeur calculée (une seule valeur)
SELECT title, length FROM film
WHERE length > (SELECT AVG(length) FROM film);          -- moyenne exacte : 115,27

-- Liste de valeurs
WHERE i.inventory_id NOT IN (SELECT r.inventory_id FROM rental r)

-- Sous-requête dans le FROM (table temporaire) : moyenne de totaux
SELECT AVG(total)
FROM (SELECT customer_id, SUM(amount) AS total
      FROM payment GROUP BY customer_id) AS totaux;
```
- `AVG(SUM(x))` est interdit : deux agrégats = deux requêtes emboîtées.
- Une sous-requête dans le `FROM` doit avoir un alias (`AS totaux`).
- Construire en briques : lancer chaque sous-requête seule avant de l'emboîter.
- Une sous-requête plutôt qu'une valeur tapée à la main : valeur exacte, et juste si les données changent.

## Calculs de dates
```sql
WHERE rental_date >= (SELECT MAX(rental_date) - INTERVAL '7 days' FROM rental)
WHERE rental_date >= CURRENT_DATE - INTERVAL '1 day' AND rental_date < CURRENT_DATE   -- hier
WHERE last_update::date = DATE '2013-05-26'                                           -- jour complet
```
- `INTERVAL '7 days'`, `'1 day'`, `'2 hours'`, `'1 month'` pour ajouter ou retirer une durée.
- `EXTRACT(DAY FROM d)` = numéro du jour dans le mois seulement (26) : piège, il ignore le mois et l'année.
- `DATE_TRUNC('day', d)` ou `d::date` pour comparer une date complète sans l'heure.
- Une fonction sur la colonne empêche l'usage de l'index : en production, préférer `>= jour AND < lendemain`.

## SQLite (Murder Mystery) et PostgreSQL
| SQLite tolère | PostgreSQL exige |
| --- | --- |
| `"gold"` (guillemets doubles pour une valeur) | `'gold'` (guillemets doubles = nom de colonne) |
| `'20180109'` comparé à un nombre | `20180109` sans apostrophes |
| `SELECT *` avec `GROUP BY` | colonnes dans un agrégat ou dans le `GROUP BY` |
| `LIKE` insensible à la casse | `LIKE` sensible, `ILIKE` insensible |

## Méthode d'enquête (Murder Mystery)
1. Partir du fait connu (rapport de police : date, lieu, type).
2. Lire chaque résultat en entier : il donne l'indice suivant (témoins, interrogatoires).
3. Avant de filtrer une colonne, regarder ses vraies valeurs (`SELECT * … LIMIT 5`) : `check_in_time` = heure, `check_in_date` = date.
4. Croiser les tables par leurs clés, ajouter un indice à la fois, vérifier le nombre de lignes à chaque étape.
5. Filtrer sur la période exacte de l'indice (décembre 2017, pas toute l'année).
6. Confirmer la conclusion (table `solution`) avant de l'annoncer.

## Corriger sans risque (transactions)
```sql
-- 1. Vérifier avant : même condition que la modification
SELECT * FROM customer_copie WHERE customer_id = 10;        -- 1 ligne
BEGIN;
-- 2. Modifier
UPDATE customer_copie SET last_name = UPPER(last_name), last_update = NOW()
WHERE customer_id = 10;                                     -- UPDATE 1
-- 3. Vérifier après
SELECT * FROM customer_copie WHERE customer_id = 10;
-- 4. Valider si le nombre de lignes est le bon, sinon annuler
COMMIT;   -- ou ROLLBACK;
```
| Commande | Effet |
| --- | --- |
| `BEGIN` | ouvre une transaction (DBeaver en mode Manual Commit = équivalent) |
| `COMMIT` | valide, définitif |
| `ROLLBACK` | annule tout depuis le `BEGIN` |
| `RETURNING *` | affiche les lignes modifiées ou supprimées (preuve) |
| `CREATE TABLE x AS SELECT * FROM y` | copie de travail, sans clé primaire ni contraintes |

- Condition du `SELECT` = condition de l'`UPDATE`/`DELETE`, au caractère près.
- Nombre de lignes de l'`UPDATE` différent du `SELECT` : `ROLLBACK`.
- `UPDATE` sans `WHERE` = toute la table (599 lignes). Rattrapé par `ROLLBACK`.
- Erreur dans une transaction PostgreSQL : tout est bloqué jusqu'au `ROLLBACK` explicite.
- Déconnexion sans `COMMIT` = annulation automatique.
- Transaction ouverte = verrous sur les lignes : ne pas la laisser ouverte.
- Désactiver un client (`active = 0`, `activebool = false`) plutôt que le supprimer.
- Doublon complet sans clé primaire : `ctid` (adresse physique de la ligne) pour n'en supprimer qu'une. À utiliser dans la foulée, il change après un UPDATE ou un VACUUM.
- Mot ambigu (« inactif » : `active` ou `activebool` ?) : demander la définition avant de modifier.
- Erreur déjà validée : pas de retour en arrière, nouveau ticket de correction tracé (105-bis).

## Trace écrite d'une correction
```sql
/*
 * Ticket 103 – objet
 * Date : 29/12/2026 – Base : dvdrental (customer_copie)
 */
-- 1 : vérification avant : nombre de lignes, valeurs
-- 2 : modification : UPDATE n
-- 3 : vérification après : nombre de lignes, valeurs
-- résultat : ce qui a changé + anomalies constatées
```
- Commentaires et requête doivent concorder (ctid, id, chiffres) : sinon la trace ne prouve rien.
- Contrôle négatif (0 ligne restante) + contrôle positif (les lignes sont bien au bon endroit).

## SQL Server et Oracle
| | PostgreSQL | SQL Server | Oracle |
| --- | --- | --- | --- |
| 10 premières lignes | `LIMIT 10` (à la fin) | `SELECT TOP 10 …` | `FETCH FIRST 10 ROWS ONLY` (à la fin) |
| Date du jour | `NOW()`, `CURRENT_DATE` | `GETDATE()` | `SYSDATE` |
| Transaction | `BEGIN` | `BEGIN TRANSACTION` | implicite, `COMMIT` obligatoire |
| Concaténer | `\|\|` | `+` | `\|\|` |
- La logique SQL est la même partout, seuls quelques mots-clés changent.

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
