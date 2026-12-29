-- 20 requêtes de diagnostic sur dvdrental (PostgreSQL)
-- Validation de la semaine 1

-- 1. Nombre total de clients
SELECT COUNT(*) AS nb_clients
FROM customer;

-- 2. Clients avec adresse et ville
SELECT c.customer_id, c.first_name, c.last_name, a.address, ci.city
FROM customer c
LEFT JOIN address a ON c.address_id = a.address_id
LEFT JOIN city ci   ON a.city_id = ci.city_id;

-- 3. Retrouver un client par son email
SELECT *
FROM customer
WHERE email = 'mary.smith@sakilacustomer.org';

-- 4. Historique des paiements d'un client (paiement contesté)
SELECT p.payment_id, p.payment_date, p.amount, f.title
FROM payment p
JOIN customer c  ON p.customer_id = c.customer_id
JOIN rental r    ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f      ON i.film_id = f.film_id
WHERE c.email = 'mary.smith@sakilacustomer.org'
ORDER BY p.payment_date DESC;

-- 5. Locations d'un client sans paiement associé (anomalie)
SELECT r.rental_id, r.rental_date
FROM rental r
JOIN customer c     ON r.customer_id = c.customer_id
LEFT JOIN payment p ON r.rental_id = p.rental_id
WHERE c.email = 'mary.smith@sakilacustomer.org'
  AND p.payment_id IS NULL;

-- 6. Locations jamais rendues
SELECT r.rental_id, r.rental_date, c.first_name, c.last_name, f.title
FROM rental r
JOIN customer c  ON r.customer_id = c.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f      ON i.film_id = f.film_id
WHERE r.return_date IS NULL
ORDER BY r.rental_date;

-- 7. Clients qui n'ont jamais loué
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;

-- 8. Exemplaires jamais loués (NOT EXISTS)
SELECT i.inventory_id, i.store_id, f.title
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE NOT EXISTS (
    SELECT 1 FROM rental r
    WHERE r.inventory_id = i.inventory_id
);

-- 9. Films sans aucun exemplaire en stock (NOT EXISTS)
SELECT f.film_id, f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1 FROM inventory i
    WHERE i.film_id = f.film_id
);

-- 10. Doublons potentiels de clients (même prénom et nom)
SELECT first_name, last_name, COUNT(*) AS nb
FROM customer
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

-- 11. Détail des lignes en doublon
SELECT *
FROM customer
WHERE (first_name, last_name) IN (
    SELECT first_name, last_name FROM customer
    GROUP BY first_name, last_name HAVING COUNT(*) > 1
);

-- 12. Incohérence entre les colonnes active et activebool
SELECT customer_id, first_name, last_name, active, activebool
FROM customer
WHERE (active = 0 AND activebool = true)
   OR (active = 1 AND activebool = false);  -- 15 lignes : tous les inactifs ont activebool = true

-- 13. Clients inactifs par magasin
SELECT store_id, COUNT(*) AS nb_inactifs
FROM customer
WHERE active = 0
GROUP BY store_id;

-- 14. Locations des 7 derniers jours de la base
SELECT rental_id, rental_date, customer_id
FROM rental
WHERE rental_date >= (SELECT MAX(rental_date) - INTERVAL '7 days' FROM rental);

-- 15. Lignes modifiées un jour donné
SELECT customer_id, first_name, last_name, last_update
FROM customer
WHERE last_update >= DATE '2013-05-26'
  AND last_update <  DATE '2013-05-27';

-- 16. Nombre de locations par mois
SELECT DATE_TRUNC('month', rental_date) AS mois, COUNT(*) AS nb_locations
FROM rental
GROUP BY DATE_TRUNC('month', rental_date)
ORDER BY mois;

-- 17. Chiffre d'affaires par magasin
SELECT s.store_id, SUM(p.amount) AS chiffre_affaires
FROM payment p
JOIN staff s ON p.staff_id = s.staff_id
GROUP BY s.store_id;

-- 18. Les 10 clients qui ont fait le plus de locations
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS nb_locations
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY nb_locations DESC
LIMIT 10;

-- 19. Clients qui dépensent plus que la moyenne
SELECT c.customer_id, c.first_name, c.last_name, SUM(p.amount) AS total
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(p.amount) > (
    SELECT AVG(total)
    FROM (SELECT customer_id, SUM(amount) AS total
          FROM payment GROUP BY customer_id) AS totaux
)
ORDER BY total DESC;

-- 20. Films sans catégorie (contrôle d'intégrité)
SELECT f.film_id, f.title
FROM film f
LEFT JOIN film_category fc ON f.film_id = fc.film_id
WHERE fc.film_id IS NULL;
