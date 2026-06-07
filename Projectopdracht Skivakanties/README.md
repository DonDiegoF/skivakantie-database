# Skivakantie Database

Schoolproject voor het vak **Databanken** — Graduaat Programmeren @ AP Hogeschool Antwerpen.

Een MySQL-database voor het organiseren van een skivakantie in groep. Het project is opgebouwd in drie delen, waarbij het datamodel stap voor stap werd uitgebreid en verbeterd.

---

## Projectstructuur

| Bestand | Inhoud |
|---|---|
| `ProjectopdrachtSkivakantiesDeel1.sql` | Basis tabellen, INSERT-data, SELECT-queries |
| `ProjectOpdrachtSkiVakantiesDeel2.sql` | Verbeterd model met primary/foreign keys, JOINs, subqueries |
| `ProjectOpdrachtSkiVakantiesDeel3.sql` | Views, stored procedures, stored functions — volledig script |

> Deel 3 bevat het volledige script en kan de database vanaf nul opbouwen.

---

## Database model (Deel 2 & 3)

- **groepsleden** — leden van de skigroep
- **skivakantie** — vakanties met start- en einddatum
- **dagprogramma** — activiteiten gekoppeld aan vakantie en groepslid
- **pistes** — skipistes met lengte en moeilijkheidsgraad
- **huuruitrusting** — gehuurde uitrusting per groepslid
- **maaltijden** — maaltijden per vakantie
- **skigebied** — skigebieden met land en aantal pistes
- **verblijf** — verblijfplaatsen gekoppeld aan skigebied

---

## Wat zit er in Deel 3?

- **View `leaderboard`** — overzicht van groepsleden met hun activiteiten en ski-niveau
- **Stored procedure `LandLocaties`** — toont alle verblijfplaatsen gefilterd op land
- **Stored procedure `NieuwLid`** — voegt een nieuw groepslid én bijhorende huuruitrusting toe in één aanroep, met error handling
- **Stored function `LidTotaalHuur`** — berekent de totale huurkost per groepslid

---

## Gebruikte technieken

- DDL: `CREATE`, `DROP IF EXISTS`, `ALTER TABLE`
- DML: `INSERT`, `UPDATE`
- Queries: `JOIN`, `LEFT JOIN`, `subquery`, `GROUP BY`, `ORDER BY`, `LIKE`
- Stored programs: views, procedures (met parameters en error handling), functions

---

## Hoe uitvoeren?

1. Open MySQL Workbench of een andere MySQL-client
2. Voer `ProjectOpdrachtSkiVakantiesDeel3.sql` uit — dit bouwt de volledige database op
3. De database heet `ProjectopdrachtSkivakantieDatabase`

---

## Technologie

- MySQL 8.x
- Ontwikkeld in MySQL Workbench
