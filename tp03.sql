-----------------------------
-- sélectionner des données--
------------------------------

--- a : sélectionner toutes les données d'article----
SELECT * 
FROM ARTICLE;

-------- b : REF et DESIGN si Prix > 2 euros----------
SELECT ARTICLE.REF, ARTICLE.DESIGNATION
FROM ARTICLE 
WHERE ARTICLE.PRIX > 2;

---------- c : Articles prix entre 2 et 6.25 avec opérateur de comparaison------
SELECT *
FROM ARTICLE
WHERE ARTICLE.PRIX >= 2 AND ARTICLE.PRIX <= 6.25;

-------- d : ARTicles dont prix est entre 2 et 6.25 avec BETWEEN--------
SELECT *
FROM ARTICLE 
WHERE ARTICLE.PRIX BETWEEN 2 AND 6.25;


---------- e : Articles prix décroissant, fournisseur 1, prix non compris entre 2 et 6.25---
SELECT *
FROM ARTICLE
WHERE ARTICLE.PRIX NOT BETWEEN 2 AND 6.25 AND ARTICLE.ID_FOU = 1
ORDER BY ARTICLE.PRIX DESC;


------------- f : Articles selon fournisseurs-----------
SELECT *
FROM ARTICLE
WHERE ARTICLE.ID_FOU = 1 OR ARTICLE.ID_FOU = 3;

----------- g : Artcicles selon fournisseurs avec IN--------
SELECT * 
FROM ARTICLE
WHERE ARTICLE.ID_FOU IN (1, 3);


---------- h : ARticles qui ne sont pas de tel fournisseur----
SELECT * 
FROM ARTICLE
WHERE ARTICLE.ID_FOU NOT IN (1, 3);


-------- i : Bons de commande dont la date se situe entre-----
SELECT *
FROM BON
WHERE DATE_CMDE BETWEEN '2019/02/01' AND '2019/04/30';


------------ correction par Bill, intro à la jointure------
SELECT ref, designation, nom
FROM article
JOIN fournisseur ON article.id_fou = fournisseur.id
WHERE prix NOT BETWEEN 2 AND 6.25
    AND fournisseur.nom LIKE 'Française d''Imports'
ORDER BY prix DESC;
