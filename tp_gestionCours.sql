---- 1: Création des tables-----
CREATE TABLE étudiants (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_naissance DATE
);

CREATE TABLE cours (
    id INT(11) AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100),
    code_cours VARCHAR(10)
);

CREATE TABLE inscriptions (
    etudiant_id INT(11),
    cours_id INT(11),
    date_inscription DATE
);


ALTER TABLE inscriptions
    ADD CONSTRAINT FOREIGN KEY (etudiant_id) REFERENCES étudiants (id),
    ADD CONSTRAINT FOREIGN KEY (cours_id) REFERENCES cours (id);


---- 2: Insertion des données-----
INSERT INTO étudiants (nom, date_naissance) VALUES
    ('Alice Dupont', '2000-04-12'),
    ('Bob Martin', '1999-11-05'),
    ('Caroline Dubois', '2001-06-23');

INSERT INTO cours (titre, code_cours) VALUES
    ('Programmation en Python', 'PY101'),
    ('Mathématiques avancées', 'MATH301'),
    ('Base de données', 'BD202');

INSERT INTO inscriptions (etudiant_id, cours_id, date_inscription) VALUES
    (1, 1, '2024-09-01'),
    (1, 2, '2024-09-01'),
    (2, 2, '2024-09-02'),
    (2, 3, '2024-09-02'),
    (3, 1, '2024-09-03'),
    (3, 3, '2024-09-03');

---- 3: Lire les données---------

---afficher les étudiants avec les cours auxquels ils sont inscrits---
SELECT étudiants.nom, GROUP_CONCAT(cours.titre SEPARATOR '---') as cours_suivis
FROM étudiants
JOIN inscriptions ON étudiants.id = inscriptions.etudiant_id
JOIN cours ON cours.id = inscriptions.cours_id
GROUP BY étudiants.nom;

----afficher les cours avec le nom des étudiants qui les suivent---
SELECT cours.titre, GROUP_CONCAT(étudiants.nom SEPARATOR '---') as 'étudiants suivant ce cours'
FROM cours
JOIN inscriptions ON cours.id = inscriptions.cours_id
JOIN étudiants ON étudiants.id = inscriptions.etudiant_id
GROUP BY cours.titre;

----au départ sans le GROUP_CONCAT j'obtenais un cours par étudiant au lieu de deux, 
----et un étudiant par cours au lieu de deux. Via la doc SQL j'avais au départ trouver CONCAT()
----mais cela ne suffisait pas
----- y avait il une autre façon d'aboutir au résultat ??


----- afficher les cours d'un étudiant en particulier-----
SELECT étudiants.nom, cours.titre
FROM étudiants
JOIN inscriptions ON inscriptions.etudiant_id = étudiants.id AND étudiants.id = 1
JOIN cours ON cours.id = inscriptions.cours_id;


-----afficher pour un cours particulier tous les élèves qui le suivent---
SELECT cours.titre, étudiants.nom
FROM cours
JOIN inscriptions ON inscriptions.cours_id = cours.id AND cours.id = 1
JOIN étudiants ON étudiants.id = inscriptions.etudiant_id;

---y avait il un moyen (avec distinct?) de n'afficher qu'une fois le titre 
-----avec deux lignes pour les deux élèves qui le suivent ?-------


-----4: Mettre à jour des données-----

----modifier les données d'un étudiant---
UPDATE étudiants
SET étudiants.nom = 'Sofia Videl',
    date_naissance = '2001-06-13'
WHERE étudiants.id = 3;

----modifier la date d'inscription à un cours d'un élève---
UPDATE inscriptions
SET date_inscription = '2024-09-15'
WHERE etudiant_id = 3 AND cours_id = 1;

-----5 : Supprimer des données-----

---supprimer un étudiant d'un cours---
DELETE FROM inscriptions
----supprimer un étudiant et ses inscriptions---
----supprimer un cours et les inscriptions associées----


------6: Requêtes avancés---

---compter le nombre d'étudiants par cours----
---trouver les étudiants inscrits à plus de 2 cours---

