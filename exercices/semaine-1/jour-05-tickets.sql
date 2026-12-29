-- Semaine 1, jour 5 : corrections sécurisées sur customer_copie (dvdrental)
-- Mes traces, tickets 101 à 105-bis

/*
 * Ticket 101 – changement d'email du client 1
 */
select *
from customer_copie cc 
where cc.customer_id = 1
or cc.email = 'mary.smith@sakilacustomer.org';

begin;

update customer_copie 
set email = 'mary.smith@nouveau-mail.fr'
where customer_id = 1; 

commit;
-- Erreurs : condition du SELECT différente de l'UPDATE (OR), SELECT de contrôle non écrit.

/*
 * Ticket 102 – fermeture du compte client 599
 */
select *
from customer_copie cc 
where cc.customer_id = 599;

begin;

update customer_copie
set activebool = false, 
active = 0
where customer_id = 599;

select *
from customer_copie cc 
where cc.customer_id = 599;

commit;

/*
 * Ticket 103 – Rectification du nom en MAJ compte client 10
 * Date : 29/12/2026 – Base : dvdrental (customer_copie)
 */

-- 1, verification avant : 1 ligne, last_name = Taylor
select * from customer_copie where customer_id = 10;

begin;

-- 2 modification : Updated Rows 1
update customer_copie 
set last_name =  UPPER(last_name)
where customer_id = 10;

-- 3, verification apres : 1 ligne, last_name = TAYLOR
select * from customer_copie where customer_id = 10;

commit;
-- resultat: client 10, last_name passé en MAJ.

/*
 * Ticket 104 – Rectirer un doublon id client 5 
 * Date : 29/12/2026 – Base : dvdrental (customer_copie)
 */

-- 0 : insert du doublon (test only)
INSERT INTO customer_copie SELECT * FROM customer_copie WHERE customer_id = 5;

-- 1 : verification intial : 2 ligne, doublon, ctid (0,6) & (8,6)
select ctid, * from customer_copie where customer_id = 5;

begin;

-- 2 : modification : deleted row 1
delete from customer_copie 
where customer_id = 5 
and ctid = '(8,6)'
returning *;

-- 3 : verification final : 1 ligne, aucun doublon, ctid (0,6)
select ctid, * from customer_copie where customer_id = 5;

commit;
-- resultat: doublon sur le compte client 5 retiré

/*
 * Ticket 105 – ratacher tout les client inactif du store 2 au store 1 
 * Date : 29/12/2026 – Base : dvdrental (customer_copie)
 */

-- 1 : verification intial : 1 ligne, id 599
select * 
from customer_copie 
where store_id = 2
and activebool = false;

begin;

-- 2 : modification : Updated Rows 1
update customer_copie 
set store_id = 1
where store_id = 2
and activebool = false;

-- 3.1 : verification 1 : 0 ligne
select * 
from customer_copie 
where store_id = 2
and activebool = false;

-- 3.2 : verification 2 : client 599, store_id = 1
select * from customer_copie where customer_id = 599;

commit;
-- resultat : tout les clients inactif du store 2 sont passé au store 1

/*
 * Ticket 105 bis – ratacher tout les client inactif du store 2 au store 1 en se basant sur active (int)
 * Date : 29/12/2026 – Base : dvdrental (customer_copie)
 */

-- 1 : verification intial : 7 lignes 
select * 
from customer_copie 
where store_id = 2
and active = 0;

begin;

-- 2 : modification : Updated Rows 7
update customer_copie 
set store_id = 1
where store_id = 2
and active = 0;

-- 3.1 : verification 1 : 0 lignes restantes
select * 
from customer_copie 
where store_id = 2
and active = 0;

commit;
-- resultat : tout les clients inactif du store 2 sont passé au store 1
