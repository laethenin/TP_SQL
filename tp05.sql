---- a: minuscule désignation article id 2----------
UPDATE article 
SET article.designation = LOWER(article.designation) 
WHERE article.id = 2;

---- b: désignation en MAJ pour article dont prix > 10----
UPDATE article 
SET article.designation = UPPER(article.designation) 
WHERE article.prix > 10;

---- c: baisser de 10% le prix des articles non commandés---
UPDATE article 
SET article.prix = article.prix * 0.9 
WHERE article.id NOT IN (
    SELECT compo.id_art 
    FROM compo 
    WHERE article.id = compo.id_art
);

---- d: doubler qtés sur commande pour française d'imports----
UPDATE compo 
SET qte = qte * 2 
WHERE id_bon IN (
    SELECT bon.id 
    FROM bon
    JOIN fournisseur ON bon.id_fou = fournisseur.id
    WHERE fournisseur.nom = 'Française d''Imports'
);


------- e: enlever les éléments entre () des désignations article-------
---- malgré la doc je n'ai pas réussi à comprendre comment utiliser SUBSTRING et LOCATE---
UPDATE article SET article.designation 

SUBSTRING() FROM designation WHERE 

SELECT article.designation, LOCATE('(') as position_parenthèse
FROM article;