---- a: supprimer les infos compo des bons de commande d'avril 2019---
DELETE FROM compo 
WHERE compo.id_bon IN (
    SELECT bon.id FROM bon 
    WHERE YEAR(bon.date_cmde)=2019 AND MONTH(bon.date_cmde)=4
);

------- à faire dans cet ordre car les infos de bons sont liées à celles de compo------

----b: supprimer tous les bons d'avril 2019----
DELETE FROM bon
WHERE YEAR(bon.date_cmde)=2019 AND MONTH(bon.date_cmde)=4;