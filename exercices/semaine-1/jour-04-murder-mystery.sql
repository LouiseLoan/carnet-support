-- SQL Murder Mystery (mystery.knightlab.com), base SQLite
-- Mes requêtes, dans l'ordre de l'enquête

-- 1. Le rapport de police : meurtre du 15/01/2018 à SQL City
SELECT csr.date, csr.type, csr.description, csr.city
FROM crime_scene_report csr
WHERE csr.type = 'murder'
  AND csr.city = 'SQL City'
  AND csr.date >= 20180115
  AND csr.date < 20180116;

-- 2. Premier témoin : la dernière maison de Northwestern Dr
SELECT *
FROM person
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC
LIMIT 1;

-- 3. Deuxième témoin : Annabel, sur Franklin Ave
SELECT *
FROM person
WHERE address_street_name = 'Franklin Ave'
  AND name LIKE 'Annabel%';

-- 4. Lecture des interrogatoires des deux témoins dans la table interview, par person_id
--    (requête non notée)

-- 5. Le tueur : membre gold de Get Fit Now (id 48Z...), venu le 09/01/2018,
--    plaque contenant H42W -> Jeremy Bowers
SELECT p.name, gm.id, gm.membership_status
FROM person p
JOIN drivers_license dl         ON p.license_id = dl.id
JOIN get_fit_now_member gm      ON p.id = gm.person_id
JOIN get_fit_now_check_in gci   ON gm.id = gci.membership_id
WHERE gm.id LIKE '48Z%'
  AND gm.membership_status = 'gold'
  AND gci.check_in_date = 20180109
  AND dl.plate_number LIKE '%H42W%';

-- Erreur rencontrée : version avec EXISTS
--   - check_in_time est une heure, la date est dans check_in_date
--   - il manquait le lien de corrélation : AND gfnci.membership_id = gm.id

-- 6. Bonus, le commanditaire : femme rousse, 65 à 67 pouces, Tesla Model S,
--    au moins 3 fois au SQL Symphony Concert en décembre 2017
SELECT p.id, p.name, COUNT(*) AS nb_concerts
FROM person p
JOIN drivers_license dl          ON p.license_id = dl.id
JOIN facebook_event_checkin fec  ON p.id = fec.person_id
WHERE dl.height BETWEEN 65 AND 67
  AND dl.hair_color = 'red'
  AND dl.car_make = 'Tesla'
  AND dl.car_model = 'Model S'
  AND fec.event_name = 'SQL Symphony Concert'
  AND fec.date >= 20171201
  AND fec.date < 20180101
GROUP BY p.id, p.name
HAVING COUNT(*) >= 3;
