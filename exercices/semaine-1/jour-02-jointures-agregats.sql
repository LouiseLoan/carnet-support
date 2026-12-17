-- Semaine 1, jour 2 : jointures et agrégats sur dvdrental
-- Versions corrigées de mes requêtes

-- 1. Titre de chaque film avec sa langue
SELECT f.title, l.name AS langue
FROM film f
JOIN language l ON f.language_id = l.language_id;

-- 2. 10 clients avec prénom, nom et ville (deux JOIN enchaînés)
SELECT c.first_name, c.last_name, a.address, ci.city
FROM customer c
LEFT JOIN address a ON c.address_id = a.address_id
LEFT JOIN city ci   ON a.city_id = ci.city_id
LIMIT 10;

-- 3. Nombre total de clients (sur la table source, pas sur la vue customer_list)
SELECT COUNT(*) AS nb_clients
FROM customer;  -- 599

-- 4. Total, moyenne, minimum et maximum des paiements
SELECT SUM(amount)           AS total,
       ROUND(AVG(amount), 2) AS moyenne,
       MIN(amount)           AS minimum,
       MAX(amount)           AS maximum
FROM payment;

-- 5. Nombre de films par catégorie
SELECT c.name, COUNT(*) AS nb_films
FROM film f
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category c       ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY nb_films DESC;

-- 6. Les 10 clients qui ont fait le plus de locations
SELECT r.customer_id, c.first_name, c.last_name, COUNT(*) AS nb_locations
FROM rental r
JOIN customer c ON c.customer_id = r.customer_id
GROUP BY r.customer_id, c.first_name, c.last_name
ORDER BY nb_locations DESC
LIMIT 10;  -- Eleanor Hunt en tête (46)

-- 7. Chiffre d'affaires par magasin (magasin où le paiement est encaissé)
SELECT s.store_id, a.address, SUM(p.amount) AS chiffre_affaires
FROM payment p
JOIN staff s   ON p.staff_id = s.staff_id
JOIN store st  ON s.store_id = st.store_id
JOIN address a ON st.address_id = a.address_id
GROUP BY s.store_id, a.address;

-- 8. Acteurs ayant joué dans plus de 35 films
SELECT a.actor_id, a.first_name, a.last_name, COUNT(fa.film_id) AS nb_films
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 35
ORDER BY nb_films DESC;

-- 9. Clients qui n'ont jamais loué
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;
-- 0 ligne : aucun client sans location aujourd'hui.
-- Ce n'est pas la preuve d'une règle métier : à vérifier dans la doc ou auprès de l'équipe produit.

-- 10. Films jamais loués (au niveau du film, pas de l'exemplaire)
SELECT f.film_id, f.title, COUNT(r.rental_id) AS nb_locations
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
HAVING COUNT(r.rental_id) = 0;  -- 42 : les films sans exemplaire en stock

-- 11. Locations jamais rendues
SELECT r.rental_id, r.rental_date, c.first_name, c.last_name, f.title
FROM rental r
JOIN customer c  ON r.customer_id = c.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f      ON i.film_id = f.film_id
WHERE r.return_date IS NULL
ORDER BY r.rental_date;  -- 183

-- 12. Cas support : Mary Smith conteste un paiement
SELECT p.payment_id, p.payment_date, p.amount, f.title
FROM payment p
JOIN customer c  ON p.customer_id = c.customer_id
JOIN rental r    ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f      ON i.film_id = f.film_id
WHERE c.email = 'mary.smith@sakilacustomer.org'
ORDER BY p.payment_date DESC;

-- 12 bis. Anomalie à signaler à part : ses locations sans paiement
SELECT r.rental_id, r.rental_date
FROM rental r
JOIN customer c      ON r.customer_id = c.customer_id
LEFT JOIN payment p  ON r.rental_id = p.rental_id
WHERE c.email = 'mary.smith@sakilacustomer.org'
  AND p.payment_id IS NULL;

-- 13. Clients ayant payé plus de 180 au total
SELECT c.customer_id, c.first_name, c.last_name, c.email,
       COUNT(p.payment_id) AS nb_paiements, SUM(p.amount) AS total
FROM customer c
JOIN payment p ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email
HAVING SUM(p.amount) > 180
ORDER BY total DESC;

-- 14. Nombre de locations par mois
SELECT DATE_TRUNC('month', rental_date) AS mois, COUNT(*) AS nb_locations
FROM rental
GROUP BY DATE_TRUNC('month', rental_date)
ORDER BY mois;
-- Attention : les mois sans location n'apparaissent pas (trou entre août 2005 et février 2006).

-- 15. Tarif de location moyen par catégorie
SELECT c.name, ROUND(AVG(f.rental_rate), 2) AS tarif_moyen
FROM category c
LEFT JOIN film_category fc ON c.category_id = fc.category_id
LEFT JOIN film f           ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY tarif_moyen DESC;
