-------------------------------------------
-- Insertion de nouveaux fournisseurs --
-------------------------------------------
INSERT INTO FOURNISSEUR (ID, NOM) values (1, 'Française d''Imports');
INSERT INTO FOURNISSEUR (ID, NOM) values (2, 'FDM SA');
INSERT INTO FOURNISSEUR (ID, NOM) values (3, 'Dubois & Fils');


---------------------------------------------
-- Insertion de nouveaux articles
---------------------------------------------
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (1, 'A01', 'Perceuse P1', 74.99, 1);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (2, 'F01', 'Boulon laiton 4 x 40 mm (sachet de 10)', 2.25,2);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (3, 'F02', 'Boulon laiton 5 x 40 mm (sachet de 10)', 4.45, 2);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (4, 'D01', 'Boulon laiton 5 x 40 mm (sachet de 10)', 4.40, 3);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (5, 'A02', 'Meuleuse 125mm', 37.85, 1);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (6, 'D03', 'Boulon acier zingué 4 x 40mm (sachet de 10)', 1.8, 3);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (7, 'A03', 'Perceuse à colonne', 185.25, 1);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (8, 'D04', 'Coffret mêches à bois', 12.25, 3);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (9, 'F03', 'Coffret mêches plates', 6.25, 2);
INSERT INTO ARTICLE (ID, REF, DESIGNATION, PRIX, ID_FOU) values (10, 'F04', 'Fraises d’encastrement', 8.14, 2);

-----------------------------
----Insertion d'un bon----
-----------------------------
INSERT INTO BON (ID, NUMERO, DATE_CMDE, DELAI, ID_FOU) values (1, 1, '2025-10-23', 3, 1);

---------------------------------
-- Insertion de la compo du bon
---------------------------------
INSERT INTO COMPO (ID_BON, ID_ART, QTE) values (1, 1, 3);
INSERT INTO COMPO (ID_BON, ID_ART, QTE) values (1, 5, 4);
INSERT INTO COMPO (ID_BON, ID_ART, QTE) values (1, 7, 1);