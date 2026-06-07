/* OPGAVE 1: Deel 2 - Verbeterd model met relaties
We maken een nieuwe database aan en leggen de nodige foreign key constraints.
*/ 

/* Verwijder de database als deze al bestaat en maak een nieuwe aan */
DROP DATABASE IF EXISTS ProjectopdrachtSkivakantieDatabase;
CREATE DATABASE ProjectopdrachtSkivakantieDatabase;
USE ProjectopdrachtSkivakantieDatabase;

/* Verwijder bestaande tabellen in de juiste volgorde.
Eerst de 'kind-tabellen' (met foreign keys) om foutmeldingen over relaties te voorkomen.
*/
DROP TABLE IF EXISTS dagprogramma;
DROP TABLE IF EXISTS maaltijden;
DROP TABLE IF EXISTS huuruitrusting;
DROP TABLE IF EXISTS verblijf;
DROP TABLE IF EXISTS pistes;
DROP TABLE IF EXISTS skivakantie;
DROP TABLE IF EXISTS groepsleden;
DROP TABLE IF EXISTS skigebied;

/* TABELLEN ZONDER FOREIGN KEYS (De Ouders) 
Deze tabellen bevatten de Primary Keys waarnaar later verwezen wordt.
*/

CREATE TABLE pistes (
ID INT AUTO_INCREMENT PRIMARY KEY,
Naam VARCHAR(100),
Lengte INT,
Moeilijkheidsgraad VARCHAR(10)
);

/* Tabel voor de algemene skivakantie gegevens */
CREATE TABLE skivakantie (
ID INT AUTO_INCREMENT PRIMARY KEY,
Titel VARCHAR(100),
StartDatum DATE,
EindDatum DATE
);

/* Tabel voor de gegevens van de groepsleden */
CREATE TABLE groepsleden (
ID INT AUTO_INCREMENT PRIMARY KEY,
Naam VARCHAR(100),
Leeftijd INT,
SkiErvaring VARCHAR(20)
);

/* Extra zelfgekozen tabel 1: Skigebied */
CREATE TABLE skigebied (
ID INT AUTO_INCREMENT PRIMARY KEY,
Naam VARCHAR(100),
Land VARCHAR(50),
TotaalPistes INT
);

/* TABELLEN MET FOREIGN KEYS (De Kinderen) 
Deze tabellen leggen de relaties tussen de verschillende entiteiten.
*/

CREATE TABLE maaltijden (
ID INT AUTO_INCREMENT PRIMARY KEY,
SkivakantieID INT,
MaaltijdType VARCHAR(50),
Gerecht VARCHAR(100),
CONSTRAINT fk_maaltijden_skivakantie FOREIGN KEY (SkivakantieID)
REFERENCES skivakantie (ID)
);

/* Tabel voor de gehuurde uitrusting per groepslid */
CREATE TABLE huuruitrusting (
ID INT AUTO_INCREMENT PRIMARY KEY,
GroepslidID INT,
Uitrusting VARCHAR(100),
Huurprijs DECIMAL(10 , 2 ),
CONSTRAINT fk_huur_lid FOREIGN KEY (GroepslidID)
REFERENCES groepsleden (ID)
);

/* Tabel voor het dagelijkse programma van de vakantie */
CREATE TABLE dagprogramma (
ID INT AUTO_INCREMENT PRIMARY KEY,
SkivakantieID INT,
GroepslidID INT,
Tijdstip TIME,
Activiteit VARCHAR(100),
Beschrijving TEXT,
CONSTRAINT fk_DagProg_SkiVak FOREIGN KEY (SkivakantieID)
REFERENCES skivakantie (ID),
CONSTRAINT fk_DagProg_Lid FOREIGN KEY (GroepslidID)
REFERENCES groepsleden (ID)
);

/* Extra zelfgekozen tabel 2: Verblijf (met relatie naar skigebied) */
CREATE TABLE verblijf (
ID INT AUTO_INCREMENT PRIMARY KEY,
SkigebiedID INT,
Naam VARCHAR(100),
Type VARCHAR(50),
CONSTRAINT fk_verblijf_skigebied FOREIGN KEY (SkigebiedID)
REFERENCES skigebied (ID)
);

/* OPGAVE 2: Invoeren van testdata
We zorgen voor minstens 5 records per tabel.
*/

/* 1. Eerst de tabellen zonder afhankelijkheden (De Ouders) */

INSERT INTO pistes (Naam, Lengte, Moeilijkheidsgraad) VALUES 
('Harakiri', 1500, 'zwart'),
('Ahorn-Abfahrt', 5500, 'rood'),
('Piste Bleue', 2200, 'blauw'),
('Sarenne', 16000, 'zwart'),
('Eucherts', 3100, 'groen');

INSERT INTO skivakantie (Titel, StartDatum, EindDatum) VALUES 
('Skiweek Oostenrijk 2026', '2026-02-14', '2026-02-21'),
('Shortski Val Thorens', '2026-03-05', '2026-03-09'),
('Familieweek Les Menuires', '2026-12-20', '2026-12-27'),
('Bedrijfsuitje Ischgl', '2027-01-15', '2027-01-20'),
('Seizoensafsluiting Sölden', '2027-04-10', '2027-04-17');

INSERT INTO groepsleden (Naam, Leeftijd, SkiErvaring) VALUES 
('Dominique Bastiaansen', 36, 'beginner'),
('Sydney Vankoekhoven', 36, 'gemiddeld'),
('Diego Figueroa', 37, 'beginner'),
('Alyssa GymCrush', 22, 'expert'),
('Jill Roodhaar', 25, 'gemiddeld'),
('Lukas Van Damme', 28, 'beginner');

INSERT INTO skigebied (Naam, Land, TotaalPistes) VALUES 
('Zillertal Arena', 'Oostenrijk', 143),
('Les Trois Vallées', 'Frankrijk', 600),
('Skicircus Saalbach', 'Oostenrijk', 270),
('Silvretta Arena', 'Oostenrijk', 239),
('Paradaski', 'Frankrijk', 425);

/* 2. Nu de tabellen die verwijzen naar andere tabellen (De Kinderen) */

INSERT INTO verblijf (SkigebiedID, Naam, Type) VALUES 
(1, 'Chalet Gerlos', 'Chalet'),
(1, 'Hotel Post Krimml', 'Hotel'),
(2, 'Residence Val Thorens', 'Appartement'),
(3, 'Saalbach Lodge', 'Hotel'),
(5, 'La Plagne Village', 'Chalet');

INSERT INTO maaltijden (SkivakantieID, MaaltijdType, Gerecht) VALUES 
(1, 'Ontbijt', 'Spek met eieren'),
(1, 'Lunch', 'Wiener Schnitzel met friet'),
(1, 'Diner', 'Kaiserschmarrn'),
(2, 'Diner', 'Kaasfondue'),
(3, 'Lunch', 'Tartiflette');

INSERT INTO huuruitrusting (GroepslidID, Uitrusting, Huurprijs) VALUES 
(1, 'Skiset compleet (Beginner)', 145.50),
(3, 'Snowboard + Schoenen', 160.00),
(5, 'Alleen Skischoenen', 45.00),
(2, 'Helm + Skistokken', 35.00),
(1, 'Helm', 15.00);

INSERT INTO dagprogramma (SkivakantieID, GroepslidID, Tijdstip, Activiteit, Beschrijving) VALUES 
(1, 1, '09:00:00', 'Skiles Beginners', 'Eerste dag op de oefenweide'),
(1, 4, '10:00:00', 'Gevorderden tocht', 'Tocht richting Konigskleiten'),
(1, 2, '13:00:00', 'Gezamenlijke Lunch', 'Afspreken bij de Seppi’s hut'),
(1, 5, '16:30:00', 'Après-ski', 'Verzamelen in de Cin-Cin'),
(2, 3, '09:30:00', 'Snowboard les', 'Focus op bochtenwerk');

/* Opgave 3: JOIN
In deze query koppelen we de tabel 'groepsleden' aan 'huuruitrusting' via het ID.
Het doel is om een overzichtelijk lijstje te krijgen van welke persoon precies 
welk materiaal huurt en wat de prijs daarvan is.
*/
SELECT groepsleden.Naam AS 'Naam',
huuruitrusting.Uitrusting AS 'Materiaal',
huuruitrusting.Huurprijs AS 'Prijs'
FROM groepsleden
INNER JOIN huuruitrusting 
ON groepsleden.ID = huuruitrusting.GroepslidID;

/* 3. Schrijf een zinvolle SELECT-query op je twee zelfgekozen tabellen, gebruikmakend van een JOIN.
Uitleg: Deze query toont een overzicht van alle verblijfplaatsen (hotels/chalets) 
samen met de naam van het skigebied waarin ze zich bevinden en het land. 
Zo is het duidelijk waar elk verblijf gelegen is.
*/
SELECT verblijf.Naam AS 'Verblijf',
skigebied.Naam AS 'Skigebied',
skigebied.Land AS 'Land'
FROM skigebied
INNER JOIN verblijf
ON skigebied.ID = verblijf.SkigebiedID;

/* Opgave 4: Subquery (Scalair)
Uitleg: We selecteren alle skigebieden die een hoger aantal pistekilometers hebben
dan het gemiddelde van alle skigebieden in onze database.
*/
SELECT skigebied.Naam AS 'Skigebieden met hoger dan gemiddeld aantal skipistes'
FROM skigebied
WHERE TotaalPistes > (SELECT AVG(TotaalPistes) FROM skigebied);

/* Opgave 5: Groepsleden zonder activiteiten
Maak een overzicht van groepsleden waarvoor nog geen activiteiten zijn geregistreerd in het Dagprogramma.
*/
SELECT groepsleden.Naam AS 'Groepsleden zonder activiteit'
FROM groepsleden
LEFT JOIN dagprogramma
ON groepsleden.ID = dagprogramma.GroepslidID
WHERE dagprogramma.GroepslidID IS NULL;


/* 6. Schrijf een query die voor een bepaalde vakantie het programmaoverzicht toont door de datum en tijd van de activiteit te tonen,
samen met de naam van de activiteit en de betrokken groepsleden.
Sorteer op datum en tijd van de activiteit. Kies zelf een Skivakantie_Id in je query.
*/
SELECT 
skivakantie.Titel AS 'skivakantie',
skivakantie.StartDatum AS 'vanaf',
dagprogramma.Tijdstip AS 'tijd',
dagprogramma.Activiteit AS 'activiteit',
groepsleden.Naam AS 'Deelnemers'
FROM skivakantie
INNER JOIN dagprogramma
ON skivakantie.ID = dagprogramma.SkivakantieID
INNER JOIN groepsleden
ON dagprogramma.GroepslidID = groepsleden.ID
WHERE skivakantie.Titel = 'Skiweek Oostenrijk 2026'
ORDER BY skivakantie.StartDatum, dagprogramma.Tijdstip;


/* 7. Schrijf een SELECT-query die de titel van de meest recente skivakantie toont (de skivakantie met de hoogste startdatum).
*/
SELECT Titel AS 'Meest recente skivakantie'
FROM skivakantie
WHERE StartDatum = (SELECT MAX(StartDatum) FROM skivakantie);


/* 8. Schrijf een SELECT-query die de naam van de activiteit toont die als eerste gepland staat tijdens een bepaalde skivakantie.
Indien er meerdere locaties (zoals pistes) zijn, houd er rekening mee dat meerdere activiteiten tegelijk kunnen starten.
Kies een Skivakantie_Id in je query.
*/
SELECT Activiteit AS 'Eerste activiteit van skiweek Oostenrijk'
FROM dagprogramma
WHERE SkivakantieID = 1 
AND Tijdstip = (SELECT MIN(Tijdstip) FROM dagprogramma WHERE SkivakantieID = 1);

/* 9. Schrijf een SELECT-query die per skivakantie de titel van de vakantie toont, het aantal activiteiten dat in die vakantie gepland is,
en het aantal unieke groepsleden dat deelneemt aan de activiteiten.
Voeg een passende sortering toe.*/
SELECT 
skivakantie.Titel,
COUNT(dagprogramma.ID) AS 'aantal activiteiten',
COUNT(DISTINCT dagprogramma.GroepslidID) AS 'unieke deelnemers'
FROM skivakantie
INNER JOIN dagprogramma 
ON skivakantie.ID = dagprogramma.SkivakantieID
INNER JOIN groepsleden 
ON dagprogramma.GroepslidID = groepsleden.ID
GROUP BY skivakantie.Titel
ORDER BY COUNT(dagprogramma.ID) DESC; 



/* 10. Toon van alle groepsleden hoe vaak ze hebben deelgenomen aan activiteiten in het Dagprogramma,
en zorg ervoor dat met dezelfde query ook de groepsleden getoond worden die nog nooit aan een activiteit hebben deelgenomen.
Voor hen noteer je in plaats van het aantal keer gewoon het cijfer nul.
Maak geen gebruik van UNION.
*/

SELECT 
groepsleden.Naam AS 'Lid',
COUNT(dagprogramma.ID) AS 'Aantal deelnames'
FROM groepsleden
LEFT JOIN dagprogramma ON groepsleden.ID = dagprogramma.GroepslidID
GROUP BY groepsleden.ID , groepsleden.Naam;