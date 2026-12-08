rêquete 1

SELECT *
FROM client
WHERE prenom = 'Muriel'
  AND password = SHA1('test11');

resultat
11	Muriel	Dupuis	muriel@example.com	Paris	100c4e57374fc998e57164d4c0453bd3a4876a58

rêquete 2
SELECT nom, COUNT(DISTINCT commande_id) AS nb_commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1
ORDER BY nb_commandes DESC, nom;

resultat:
Produit 6D	4
Produit 67	3
Produit 00	2
Produit 07	2
Produit 12	2
Produit 2E	2
Produit 3C	2
Produit 52	2
Produit 78	2
Produit 8A	2
Produit 93	2
Produit 95	2
Produit C4	2
Produit D6	2
Produit D9	2
Produit DD	2
Produit DE	2
Produit E1	2
Produit FC	2

requête 3
SELECT nom,
       COUNT(DISTINCT commande_id) AS nb_commandes,
       GROUP_CONCAT(commande_id ORDER BY commande_id) AS liste_commandes
FROM commande_ligne
GROUP BY nom
HAVING COUNT(DISTINCT commande_id) > 1
ORDER BY nb_commandes DESC, nom;

resultat:
Produit 6D	4	23,29,40,41
Produit 67	3	15,17,26
Produit 00	2	5,14
Produit 07	2	4,10
Produit 12	2	12,18
Produit 2E	2	16,46
Produit 3C	2	31,36
Produit 52	2	15,42
Produit 78	2	2,4
Produit 8A	2	23,41
Produit 93	2	28,47
Produit 95	2	22,32
Produit C4	2	20,46
Produit D6	2	7,33
Produit D9	2	3,7
Produit DD	2	20,25
Produit DE	2	32,48
Produit E1	2	6,22
Produit FC	2	10,21

requête 4
UPDATE commande_ligne
SET prix_total = ROUND(quantite * prix_unitaire, 2); 

resultat


requête 5
SELECT co.id, co.date_achat, cl.prenom, cl.nom,
       ROUND(SUM(li.prix_total), 2) AS montant_total
FROM commande co
JOIN client cl ON co.client_id = cl.id
JOIN commande_ligne li ON li.commande_id = co.id
GROUP BY co.id, co.date_achat, cl.prenom, cl.nom
ORDER BY co.id;

resultat
1	2019-01-01	Arnaude	Vallee	0
2	2019-01-03	Gustave	Collin	0
3	2019-01-04	Muriel	Dupuis	0
4	2019-01-07	Olivier	Riou	0
5	2019-01-08	Patrick	Saunier	0
6	2019-01-09	Lucas	Jung	0
7	2019-01-10	Valentin	Vespasien	0
8	2019-01-11	Lucas	Jung	0
9	2019-01-11	Christiane	Riou	0
10	2019-01-13	Fabrice	Foucher	0
11	2019-01-14	Emilien	Camus	0
12	2019-01-15	Manon	Durand	0
13	2019-01-16	Amaury	Payet	0
14	2019-01-16	Olivier	Riou	0
15	2019-01-17	Gustave	Collin	0
16	2019-01-18	Maris	Buisson	0
17	2019-01-19	Manon	Durand	0
18	2019-01-20	Patrick	Saunier	0
19	2019-01-21	Gustave	Collin	0
20	2019-01-22	Patrick	Saunier	0
21	2019-01-23	Patrick	Saunier	0
22	2019-01-25	Maris	Buisson	0
23	2019-01-27	Emilien	Camus	0
24	2019-01-29	Christiane	Riou	0
25	2019-02-01	Manon	Durand	0
26	2019-02-02	Maurice	Huet	0
27	2019-02-02	Muriel	Dupuis	0
28	2019-02-03	Muriel	Dupuis	0
29	2019-02-04	Arnaude	Vallee	0
30	2019-02-05	Joachim	Leon	0
31	2019-02-05	Lucas	Jung	0
32	2019-02-06	Gustave	Collin	0
33	2019-02-07	Amaury	Payet	0
34	2019-02-08	Valentin	Vespasien	0
35	2019-02-08	Firmin	Marais	0
36	2019-02-09	Fabrice	Foucher	0
37	2019-02-09	Joachim	Leon	0
38	2019-02-10	Armel	Vigneron	0
39	2019-02-11	Maurice	Huet	0
40	2019-02-12	Valentin	Vespasien	0
41	2019-02-12	Valentin	Vespasien	0
42	2019-02-13	Emilien	Camus	0
43	2019-02-14	Jacinthe	Langlois	0
44	2019-02-15	Jacinthe	Langlois	0
45	2019-02-16	Lucas	Jung	0
46	2019-02-17	Christiane	Riou	0
47	2019-02-18	Armel	Vigneron	0
48	2019-02-19	Valentin	Vespasien	0

requête 6
UPDATE commande
SET cache_prix_total = (
    SELECT SUM(li.prix_total)
    FROM commande_ligne li
    WHERE li.commande_id = commande.id
);

resultat
 

 requête 7
 SELECT DATE_FORMAT(date_achat, '%Y-%m') AS mois,
       ROUND(SUM(cache_prix_total), 2) AS montant
FROM commande
GROUP BY mois
ORDER BY mois;

resultat 
2019-01	0
2019-02	0

requête 8
SELECT cl.id, cl.prenom, cl.nom,
       ROUND(SUM(co.cache_prix_total), 2) AS montant_total
FROM client cl
JOIN commande co ON co.client_id = cl.id
GROUP BY cl.id, cl.prenom, cl.nom
ORDER BY montant_total DESC
LIMIT 10;

resultat
20	Arnaude	Vallee	0
3	Gustave	Collin	0
11	Muriel	Dupuis	0
6	Olivier	Riou	0
17	Patrick	Saunier	0
7	Lucas	Jung	0
2	Valentin	Vespasien	0
12	Christiane	Riou	0
16	Fabrice	Foucher	0
4	Emilien	Camus	0

requête 9
SELECT date_achat, ROUND(SUM(cache_prix_total), 2) AS montant
FROM commande
GROUP BY date_achat
ORDER BY date_achat;

resultat
2019-01-01	0
2019-01-03	0
2019-01-04	0
2019-01-07	0
2019-01-08	0
2019-01-09	0
2019-01-10	0
2019-01-11	0
2019-01-13	0
2019-01-14	0
2019-01-15	0
2019-01-16	0
2019-01-17	0
2019-01-18	0
2019-01-19	0
2019-01-20	0
2019-01-21	0
2019-01-22	0
2019-01-23	0
2019-01-25	0
2019-01-27	0
2019-01-29	0
2019-02-01	0
2019-02-02	0
2019-02-03	0
2019-02-04	0
2019-02-05	0
2019-02-06	0
2019-02-07	0
2019-02-08	0
2019-02-09	0
2019-02-10	0
2019-02-11	0
2019-02-12	0
2019-02-13	0
2019-02-14	0
2019-02-15	0
2019-02-16	0
2019-02-17	0
2019-02-18	0
2019-02-19	0

requête 10
ALTER TABLE commande
ADD category TINYINT UNSIGNED NOT NULL DEFAULT 0 AFTER cache_prix_total;


requête 11
UPDATE commande
SET category = CASE
    WHEN cache_prix_total < 200  THEN 1
    WHEN cache_prix_total < 500  THEN 2
    WHEN cache_prix_total < 1000 THEN 3
    ELSE 4
END;





					