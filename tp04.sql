--- a : désignation par ordre alphabétique-----
SELECT *
FROM ARTICLE
ORDER BY ARTICLE.DESIGNATION ASC;

---- b : prix par ordre décroissant-----
SELECT *
FROM ARTICLE 
ORDER BY ARTICLE.PRIX DESC;

---- c : article "boulon" avec prix par ordre croissant----
SELECT *
FROM ARTICLE 
WHERE ARTICLE.DESIGNATION LIKE '%boulon%'
ORDER BY ARTICLE.PRIX ASC;

----- d : articles contenant 'sachet'---
SELECT *
FROM ARTICLE
WHERE ARTICLE.DESIGNATION LIKE '%sachet%';

----- e : idem mais non sensible à la casse-----
SELECT *
FROM ARTICLE
WHERE LOWER(ARTICLE.DESIGNATION) LIKE '%sachet%';

----- f : articles selon fournisseurs ordre alphabétique, prix descendants--------
SELECT article.ref, article.designation, article.prix, fournisseur.nom
FROM article
JOIN fournisseur ON article.id_fou = fournisseur.id
ORDER BY fournisseur.nom ASC, article.prix DESC;

------- g : lister les articles de Dubois et fils-----
SELECT article.ref, article.designation, fournisseur.nom
FROM ARTICLE
JOIN fournisseur ON article.id_fou = fournisseur.id
WHERE fournisseur.nom LIKE 'Dubois & Fils';

---------- h : moyenne des prix des articles de Dubois & Fils ----
SELECT fournisseur.nom, ROUND(AVG(ARTICLE.PRIX), 2) as prix_moyen
FROM article
JOIN fournisseur ON article.id_fou = fournisseur.id
WHERE fournisseur.nom LIKE 'Dubois & Fils';

-------- i : moyenndes des prix de chaque fournisseur--
SELECT fournisseur.nom, AVG(ARTICLE.PRIX) as prix_moyen
FROM article
JOIN fournisseur ON article.id_fou = fournisseur.id
GROUP BY fournisseur.nom;

---------- j : bons de commande entre 01/03/2019 et  05/04/2019 à 12h00------
SELECT bon.numero
FROM bon
WHERE bon.date_cmde BETWEEN '2019/03/01' AND '2019/04/05 12:00:00';


------- k : bons de commande qui contiennent des boulons-----
SELECT DISTINCT bon.numero
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
WHERE article.designation LIKE '%boulon%';


------ l : idem avec nom fournisseur associé----
SELECT DISTINCT bon.numero, fournisseur.nom
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
JOIN fournisseur ON bon.id_fou = fournisseur.id
WHERE article.designation LIKE '%boulon%';

--------- m : prix total de chaque bon----
SELECT bon.numero, SUM(article.prix * compo.qte) as prix_total
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
GROUP BY bon.numero;


----- n : compter le nombre d'articles de chaque bon---
SELECT bon.numero, SUM(QTE) as nombre_article
FROM bon
JOIN compo ON bon.id = compo.id_bon
GROUP BY bon.numero;


----- o : numéros de bons qui ont plus de 25 articles -----
SELECT bon.numero, SUM(QTE) as nombre_article
FROM bon
JOIN compo ON bon.id = compo.id_bon
GROUP BY bon.numero
HAVING SUM(QTE) > 25;

------ p : cout total des commandes du mois d'avril-----
SELECT SUM(article.prix * compo.qte) as 'prix total des commandes du mois d''avril'
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
WHERE bon.date_cmde BETWEEN '2019/04/01' AND '2019/04/30';
----- MONTH(bon.date_cmde)=4---

-----------------------------------
----- Requêtes plus difficiles-----
-----------------------------------

----- a : articles avec même désignation mais différents fournisseurs-------
SELECT A1.designation, A1.id_fou
FROM article as A1
JOIN article as A2 ON A1.designation = A2.designation
WHERE A1.id_fou != A2.id_fou;


--------- b : total commandes mois par mois ---------
SELECT YEAR(bon.date_cmde) as annee, MONTH(bon.date_cmde) as mois, SUM(article.prix * compo.qte) as 'prix total des commandes du mois'
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
GROUP BY YEAR(bon.date_cmde), MONTH(bon.date_cmde);

------ c : bons de commande sans article------
SELECT bon.numero as bon_sans_article
FROM bon
WHERE NOT EXISTS (
    SELECT bon.numero 
    FROM compo 
    WHERE bon.id = compo.id_bon 
);

---------- d : prix moyen des bons de commande par fournisseur -------
SELECT SUM(article.prix * compo.qte) as total_prix_commande, fournisseur.nom
FROM bon
JOIN compo ON bon.id = compo.id_bon
JOIN article ON article.id = compo.id_art
JOIN fournisseur ON fournisseur.id = bon.id_fou
GROUP BY fournisseur.nom;
--------- j'ai fait un script qui calcule le prix total des commandes pour chaque fournisseur--------
----------mais je n'ai pas réussi à calculer la moyenne de ces prix---

