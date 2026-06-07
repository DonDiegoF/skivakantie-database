/* Drop een database als die nog niet bestaat.
Maak een database ProjectOpdrachtDatabanken.
Gebruik deze database. 
*/
DROP DATABASE IF EXISTS ProjectOpdrachtDatabanken;
CREATE DATABASE ProjectOpdrachtDatabanken;
USE ProjectOpdrachtDatabanken;
/* 
OPGAVE 1
 Dropcheck + Maak de tabel Groepsleden*/

DROP TABLE IF EXISTS Groepsleden;
CREATE TABLE IF NOT EXISTS Groepsleden ( Naam VARCHAR(100), Leeftijd INT, Ervaring VARCHAR(50), AantalSkiVakanties INT);
/* Dropcheck + Maak de tabel Pistes*/
DROP TABLE IF EXISTS Pistes;
CREATE TABLE IF NOT EXISTS Pistes ( NaamPiste VARCHAR(100), LengteInMeters FLOAT, Moeilijkheidsgraad VARCHAR(10));
/* Dropcheck + Maak de tabel Dagprogramma*/
DROP TABLE IF EXISTS Dagprogramma;
CREATE TABLE IF NOT EXISTS Dagprogramma ( Datum DATE, StartUur TIME, TijdsduurInMinuten INT, Activiteit VARCHAR(100), Beschrijving VARCHAR(255));
/* 
OPGAVE 2
Dropcheck + Maak de tabel Materiaal*/

DROP TABLE IF EXISTS Materiaal;
CREATE TABLE IF NOT EXISTS Materiaal ( ItemType VARCHAR(100), Maat VARCHAR(20), HuurOfEigen VARCHAR(10));
/* Dropcheck + Maak de tabel Kosten*/
DROP TABLE IF EXISTS Kosten;
CREATE TABLE IF NOT EXISTS Kosten ( Omschrijving VARCHAR(255), Bedrag DECIMAL(10,2), BetaaldDoor VARCHAR(100));
/* 
OPGAVE 3
Vul te tabellen met data */

INSERT INTO Groepsleden (
Naam, Leeftijd, Ervaring, AantalSkivakanties
)
VALUES 
('Dominique Bastiaansen', 36, 'Beginner', 0),
('Sydney Vankoekhoven', 36, 'Gemiddeld', 6),
('Diego Figueroa', 37, 'Beginner', 1),
('Alyssa GymCrush', 22, 'Expert', 13),
('Jill Roodhaar', 25, 'Gemiddeld', 9);

INSERT INTO Pistes (
  NaamPiste, LengteInMeters , Moeilijkheidsgraad 
  )
  VALUES 
('Die Streif', 3312, 'Zwart'),
('La Sarenne', 16000, 'Zwart'),
('Lauberhorn', 4480, 'Zwart'),
('Saslong', 3446, 'Rood'),
('Roca Jack', 1800, 'Zwart');
    
INSERT INTO Dagprogramma 
(Datum, StartUur, TijdsduurInMinuten, Activiteit, Beschrijving)
VALUES 
    ('2025-02-15', '16:00:00', 60,  'Aankomst Chalet', 'Sleutels ophalen bij receptie'),
    ('2025-02-16', '09:00:00', 180, 'Skiles Beginners', 'Verzamelen bij de skischool'),
    ('2025-02-16', '13:00:00', 90,  'Lunch', 'Restaurant op de berg'),
    ('2025-02-16', '16:30:00', 150, 'Après-ski', 'In de Mooserwirt'),
    ('2025-02-17', '10:00:00', 120, 'Tocht naar het dal', NULL);
INSERT INTO Materiaal 
(
ItemType, Maat, HuurOfEigen
)
VALUES 
    ('Skischoenen', '42', 'Huur'),
    ('Skibril', 'OneSize', 'Eigen'),
    ('Skistokken', '120cm', 'Huur'),
    ('Helm', 'L', 'Huur'),
    ('Snowboard', '155cm', 'Eigen');
INSERT INTO Kosten 
(
Omschrijving, Bedrag, BetaaldDoor
)
VALUES 
    ('Benzine heenweg', 85.50, 'Diego Figueroa'),
    ('Boodschappen supermarkt', 142.35, 'Jill Roodhaar'),
    ('Huur skimateriaal groep', 320.00, 'Diego Figueroa'),
    ('Rondje glühwein', 32.50, 'Alyssa GymCrush'),
    ('Pizza avond', 78.90, 'Jill Roodhaar');
    
/* 
OPGAVE 4 
2 select queries met minstens een WHERE- en een ORDER BY-clausule
*/

SELECT Omschrijving, Bedrag, BetaaldDoor 
FROM Kosten
WHERE BetaaldDoor = 'Diego Figueroa'
ORDER BY Bedrag;

SELECT NaamPiste, LengteInMeters, Moeilijkheidsgraad 
FROM Pistes
WHERE LengteInMeters < 5000 AND Moeilijkheidsgraad = 'zwart' 
ORDER BY LengteInMeters;
/*
OPGAVE 5
Een query die op zoek gaat naar pistes waarvan de naam een bepaald
stukje tekst bevat*/

SELECT NaamPiste
FROM Pistes
WHERE NaamPiste LIKE '%La%';
/* 
OPGAVE 6
Een query die aan de reeds bestaande tabel met Groepsleden een kolom
toevoegt om het land van herkomst vast te leggen met twee tekst-tekens (bv. BE
voor België, NL voor Nederland, etc.). Bij het invoeren van nieuwe records wordt
de standaardwaarde voor deze kolom ‘BE’ bevatten indien de herkomst niet gespecifieerd.
*/

ALTER TABLE Groepsleden ADD COLUMN Nationaliteit VARCHAR(2) DEFAULT 'BE';
/* 
OPGAVE 7
Een query die ervoor zorgt dat bij alle groepsleden waarvan de herkomst
nog niet ingevuld werd (= NULL) de waarde 'BE' wordt ingevuld.*/

SET SQL_SAFE_UPDATES = 0 ;
UPDATE Groepsleden
SET Nationaliteit = 'BE'
WHERE Nationaliteit IS NULL;
SET SQL_SAFE_UPDATES = 1 ;
/* 
OPGAVE 8
Een query die de naam en leeftijd van groepsleden toont, maar enkel voor
groepsleden die nog nooit eerder op skivakantie zijn geweest, en waarvan de
naam meer dan 15 teksttekens bevat. */

SELECT Naam, Leeftijd
FROM Groepsleden
WHERE AantalSkiVakanties = 0 
AND LENGTH(naam) > 15;
/* 
OPGAVE 9
Een query die per niveau van ski-ervaring toont hoeveel groepsleden er tot
dit niveau behoren.*/

SELECT Ervaring, COUNT(*) AS AantalLeden 
FROM Groepsleden
GROUP BY Ervaring;
/* 
OPGAVE 10
Schrijf een query die per groep deelnemers met dezelfde ski-ervaring het gemiddeld aantal deelnames toont. Sorteer gemiddeld aantal deelnames in neerwaartse volgorde. */

SELECT Ervaring, AVG(AantalSkivakanties) AS GemiddeldAantalVakanties
FROM Groepsleden
GROUP BY Ervaring
ORDER BY GemiddeldAantalVakanties DESC;
