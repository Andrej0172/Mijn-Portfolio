-- Stored procedures database Jamin - magazijnbeheer
-- **********************************************************************************
-- Version       Date:           Author:                     Description:
-- *******       **********      ****************            ******************
-- 01            01-11-2026      Andrej Guzvic               New (opdracht 2)
-- 02            27-11-2026      Andrej Guzvic               Opdracht 3: wijzigen
--                                                           leverancier + server-side
--                                                           paginering
-- **********************************************************************************/
-- LET OP: dit bestand wordt uitgevoerd door de migration
-- 2026_10_04_000002_import_stored_procedures_jamin.php.
-- Elke procedure staat tussen twee regels met daarin exact:  -- #PROCEDURE#
-- De migration splitst het bestand daarop en voert elk stuk één voor één uit
-- met DB::unprepared(). Zo hoeven we geen DELIMITER te gebruiken (dat is een
-- commando van de mysql-client en werkt niet via PDO).

-- #PROCEDURE#
-- Goal: sp_OverzichtLeveranciers - Wireframe-01 (user story 01, opdracht 2)
-- Levert één pagina met actieve leveranciers en het aantal verschillende
-- producten dat zij aan Jamin leveren, gesorteerd op dat aantal aflopend en
-- bij gelijke aantallen op Naam oplopend. Opdracht 3: server-side paginering
-- met p_Offset en p_Limiet (LIMIT/OFFSET in de database, niet in PHP).
DROP PROCEDURE IF EXISTS sp_OverzichtLeveranciers;

CREATE PROCEDURE sp_OverzichtLeveranciers(IN p_Offset INT UNSIGNED
                                         ,IN p_Limiet INT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
            ,COUNT(DISTINCT PPL.ProductId) AS AantalVerschillendeProducten
    FROM     Leverancier L
    LEFT JOIN ProductPerLeverancier PPL ON PPL.LeverancierId = L.Id
                                          AND PPL.IsActief = 1
    WHERE    L.IsActief = 1
    GROUP BY L.Id, L.Naam, L.ContactPersoon, L.LeverancierNummer, L.Mobiel
    ORDER BY AantalVerschillendeProducten DESC
            ,L.Naam ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END
-- #PROCEDURE#
-- Goal: sp_GeleverdeProducten - Wireframe-02 / Wireframe-03 (user story 01)
-- Levert de producten die de gegeven leverancier aan Jamin levert, met het
-- aantal dat in het magazijn aanwezig is, de verpakkingseenheid en de datum
-- van de laatst geleverde zending. Gesorteerd op Aantal in Magazijn aflopend.
DROP PROCEDURE IF EXISTS sp_GeleverdeProducten;

CREATE PROCEDURE sp_GeleverdeProducten(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id                   AS ProductId
            ,P.Naam                 AS ProductNaam
            ,P.Barcode
            ,IFNULL(M.AantalAanwezig, 0) AS AantalInMagazijn
            ,M.VerpakkingsEenheid
            ,MAX(PPL.DatumLevering) AS LaatsteLevering
    FROM     ProductPerLeverancier PPL
    JOIN     Product P              ON P.Id = PPL.ProductId
    LEFT JOIN Magazijn M            ON M.ProductId = P.Id
    WHERE    PPL.LeverancierId = p_LeverancierId
    GROUP BY P.Id, P.Naam, P.Barcode, M.AantalAanwezig, M.VerpakkingsEenheid
    ORDER BY AantalInMagazijn DESC
            ,P.Naam ASC;
END
-- #PROCEDURE#
-- Goal: sp_LeverancierOphalen
-- Levert de gegevens van één leverancier, ook als die nog geen producten
-- levert (Wireframe-03 toont bovenaan alsnog de gegevens van het bedrijf).
DROP PROCEDURE IF EXISTS sp_LeverancierOphalen;

CREATE PROCEDURE sp_LeverancierOphalen(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   Id
            ,Naam
            ,ContactPersoon
            ,LeverancierNummer
            ,Mobiel
    FROM     Leverancier
    WHERE    Id = p_LeverancierId
    AND      IsActief = 1;
END
-- #PROCEDURE#
-- Goal: sp_GetLeveringInfo - Wireframe-04 (user story 02)
-- Levert de gegevens die op het scherm "Levering product" getoond worden: het
-- product, de leverancier, de contactpersoon en het mobiele nummer.
DROP PROCEDURE IF EXISTS sp_GetLeveringInfo;

CREATE PROCEDURE sp_GetLeveringInfo(IN p_ProductId TINYINT UNSIGNED
                                   ,IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id           AS ProductId
            ,P.Naam         AS ProductNaam
            ,P.Barcode
            ,CAST(P.IsActief AS UNSIGNED) AS ProductIsActief
            ,L.Id           AS LeverancierId
            ,L.Naam         AS LeverancierNaam
            ,L.ContactPersoon
            ,L.Mobiel
    FROM     Product P
    CROSS JOIN Leverancier L
    WHERE    P.Id = p_ProductId
    AND      L.Id = p_LeverancierId
    AND      EXISTS (
                 SELECT 1
                 FROM   ProductPerLeverancier PPL
                 WHERE  PPL.ProductId = P.Id
                 AND    PPL.LeverancierId = L.Id
             );
END
-- #PROCEDURE#
-- Goal: sp_NieuweLevering - Wireframe-04 (user story 02)
-- Slaat een nieuwe zending op: eerst controleren of het product nog actief is,
-- daarna in EEN transactie een rij toevoegen aan ProductPerLeverancier en het
-- aantal in Magazijn verhogen (IFNULL, want AantalAanwezig kan NULL zijn).
-- Retourneert één rij met de kolommen Gelukt (1/0) en Melding.
DROP PROCEDURE IF EXISTS sp_NieuweLevering;

CREATE PROCEDURE sp_NieuweLevering(IN  p_LeverancierId TINYINT UNSIGNED
                                  ,IN  p_ProductId TINYINT UNSIGNED
                                  ,IN  p_Aantal INT UNSIGNED
                                  ,IN  p_DatumEerstVolgendeLevering DATE)
BEGIN
    DECLARE v_ProductNaam       VARCHAR(50);
    DECLARE v_LeverancierNaam   VARCHAR(50);
    DECLARE v_IsActief          BIT;
    DECLARE v_Gelukt            TINYINT     DEFAULT 1;
    DECLARE v_Melding           VARCHAR(255) DEFAULT NULL;

    -- Bij elke SQL-fout: alles terugdraaien en de fout doorgeven.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SELECT Naam, IsActief
    INTO   v_ProductNaam, v_IsActief
    FROM   Product
    WHERE  Id = p_ProductId;

    SELECT Naam
    INTO   v_LeverancierNaam
    FROM   Leverancier
    WHERE  Id = p_LeverancierId;

    IF v_ProductNaam IS NULL THEN
        SET v_Gelukt  = 0;
        SET v_Melding = 'Het opgegeven product bestaat niet.';
    ELSEIF v_LeverancierNaam IS NULL THEN
        SET v_Gelukt  = 0;
        SET v_Melding = 'De opgegeven leverancier bestaat niet.';
    ELSEIF v_IsActief = 0 THEN
        -- Scenario 02 van user story 02: NIETS opslaan, alleen de melding.
        SET v_Gelukt  = 0;
        SET v_Melding = CONCAT('Het product ', v_ProductNaam
                              ,' van de leverancier ', v_LeverancierNaam
                              ,' wordt niet meer geproduceerd');
    ELSE
        -- Scenario 01 van user story 02: beide acties in één transactie.
        START TRANSACTION;

            INSERT INTO ProductPerLeverancier
            (
                 LeverancierId
                ,ProductId
                ,DatumLevering
                ,Aantal
                ,DatumEerstVolgendeLevering
                ,IsActief
                ,Opmerking
                ,DatumAangemaakt
                ,DatumGewijzigd
            )
            VALUES
            (
                 p_LeverancierId
                ,p_ProductId
                ,CURDATE()
                ,p_Aantal
                ,p_DatumEerstVolgendeLevering
                ,1
                ,NULL
                ,NOW(6)
                ,NOW(6)
            );

            UPDATE Magazijn
            SET    AantalAanwezig = IFNULL(AantalAanwezig, 0) + p_Aantal
                  ,DatumGewijzigd = NOW(6)
            WHERE  ProductId = p_ProductId;

        COMMIT;
    END IF;

    SELECT v_Gelukt AS Gelukt, v_Melding AS Melding;
END
-- #PROCEDURE#
-- Goal: sp_AantalLeveranciers (opdracht 3)
-- Het totaal aantal actieve leveranciers. Nodig voor de server-side
-- paginering: hiermee rekent de class Paginering het aantal pagina's uit.
DROP PROCEDURE IF EXISTS sp_AantalLeveranciers;

CREATE PROCEDURE sp_AantalLeveranciers()
BEGIN
    SELECT   COUNT(*) AS Aantal
    FROM     Leverancier
    WHERE    IsActief = 1;
END
-- #PROCEDURE#
-- Goal: sp_OverzichtWijzigenLeveranciers - Wireframe-02 (opdracht 3, user story 01)
-- Eén pagina van het scherm Overzicht leveranciers: Naam, Contactpersoon,
-- Leveranciernummer en Mobiel, gesorteerd op Naam. Max. p_Limiet rijen
-- (in de applicatie 4) vanaf rij p_Offset.
DROP PROCEDURE IF EXISTS sp_OverzichtWijzigenLeveranciers;

CREATE PROCEDURE sp_OverzichtWijzigenLeveranciers(IN p_Offset INT UNSIGNED
                                                 ,IN p_Limiet INT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
    FROM     Leverancier L
    WHERE    L.IsActief = 1
    ORDER BY L.Naam ASC
            ,L.Id ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END
-- #PROCEDURE#
-- Goal: sp_LeverancierDetails - Wireframe-03 en Wireframe-04 (opdracht 3)
-- Alle gegevens van één leverancier inclusief het adres uit de tabel Contact
-- (JOIN via de foreign key Leverancier.ContactId).
DROP PROCEDURE IF EXISTS sp_LeverancierDetails;

CREATE PROCEDURE sp_LeverancierDetails(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
            ,C.Id           AS ContactId
            ,C.Straat
            ,C.Huisnummer
            ,C.Postcode
            ,C.Stad
    FROM     Leverancier L
    JOIN     Contact C      ON C.Id = L.ContactId
    WHERE    L.Id = p_LeverancierId
    AND      L.IsActief = 1;
END
-- #PROCEDURE#
-- Goal: sp_WijzigLeverancier - Wireframe-04 (opdracht 3, scenario_01 en _02)
-- Wijzigt in EEN transactie de leverancier (tabel Leverancier) en het adres
-- (tabel Contact). Het systeemveld DatumGewijzigd wordt op NOW(6) gezet.
--
-- Integriteitscontrole: een Nederlandse postcode bestaat uit 4 cijfers en
-- 2 letters. Faalt die controle, of gaat er een andere SQL-fout mis (bv. een
-- dubbel leveranciernummer), dan wordt ALLES teruggedraaid (ROLLBACK) en
-- geeft de procedure Gelukt = 0 terug. De applicatie toont dan de melding
-- "Door een technische storing ...".
-- In de testdata heeft De Bron de beschadigde postcode 145XC: daardoor
-- mislukt het opslaan van De Bron altijd (scenario_02), ook als je alleen
-- het mobiele nummer wijzigt.
--
-- Retourneert één rij met de kolom Gelukt (1 = opgeslagen, 0 = mislukt).
DROP PROCEDURE IF EXISTS sp_WijzigLeverancier;

CREATE PROCEDURE sp_WijzigLeverancier(IN p_LeverancierId     TINYINT UNSIGNED
                                     ,IN p_Naam              VARCHAR(50)
                                     ,IN p_ContactPersoon    VARCHAR(50)
                                     ,IN p_LeverancierNummer VARCHAR(15)
                                     ,IN p_Mobiel            VARCHAR(12)
                                     ,IN p_Straat            VARCHAR(50)
                                     ,IN p_Huisnummer        VARCHAR(6)
                                     ,IN p_Postcode          VARCHAR(6)
                                     ,IN p_Stad              VARCHAR(50))
BEGIN
    DECLARE v_ContactId TINYINT UNSIGNED DEFAULT NULL;

    -- Bij elke SQL-fout: alles terugdraaien en Gelukt = 0 teruggeven.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 0 AS Gelukt;
    END;

    START TRANSACTION;

        SELECT ContactId
        INTO   v_ContactId
        FROM   Leverancier
        WHERE  Id = p_LeverancierId
        AND    IsActief = 1
        FOR UPDATE;

        IF v_ContactId IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Leverancier bestaat niet of is niet actief';
        END IF;

        IF p_Postcode NOT REGEXP '^[1-9][0-9]{3}[A-Za-z]{2}$' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Integriteitscontrole Contact.Postcode mislukt';
        END IF;

        UPDATE Leverancier
        SET    Naam              = p_Naam
              ,ContactPersoon    = p_ContactPersoon
              ,LeverancierNummer = p_LeverancierNummer
              ,Mobiel            = p_Mobiel
              ,DatumGewijzigd    = NOW(6)
        WHERE  Id = p_LeverancierId;

        UPDATE Contact
        SET    Straat            = p_Straat
              ,Huisnummer        = p_Huisnummer
              ,Postcode          = UPPER(p_Postcode)
              ,Stad              = p_Stad
              ,DatumGewijzigd    = NOW(6)
        WHERE  Id = v_ContactId;

    COMMIT;

    SELECT 1 AS Gelukt;
END
-- #PROCEDURE#

-- Goal: sp_OverzichtAllergenen - Overzicht Allergenen (opdracht 4, scenario_01)
-- Levert een pagina van het scherm Overzicht Allergenen: per product-allergeen
-- combinatie de productnaam, allergeennaam, omschrijving en het aantal dat in
-- het magazijn aanwezig is. Alleen actieve producten/koppelingen. Gesorteerd op
-- productnaam oplopend. Met p_AllergeenId = NULL worden alle allergenen getoond;
-- anders wordt gefilterd op het gekozen allergeen (knop "Maak selectie").
-- Server-side paginering met p_Offset en p_Limiet (in de applicatie 4).
DROP PROCEDURE IF EXISTS sp_OverzichtAllergenen;

CREATE PROCEDURE sp_OverzichtAllergenen(IN p_Offset INT UNSIGNED
                                       ,IN p_Limiet INT UNSIGNED
                                       ,IN p_AllergeenId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id             AS ProductId
            ,P.Naam           AS ProductNaam
            ,A.Id             AS AllergeenId
            ,A.Naam           AS AllergeenNaam
            ,A.Omschrijving   AS AllergeenOmschrijving
            ,M.AantalAanwezig AS AantalAanwezig
    FROM     Product P
    JOIN     ProductPerAllergeen PPA ON PPA.ProductId = P.Id AND PPA.IsActief = 1
    JOIN     Allergeen A             ON A.Id = PPA.AllergeenId AND A.IsActief = 1
    LEFT JOIN Magazijn M             ON M.ProductId = P.Id
    WHERE    P.IsActief = 1
    AND      (p_AllergeenId IS NULL OR A.Id = p_AllergeenId)
    ORDER BY P.Naam ASC
            ,A.Naam ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END
-- #PROCEDURE#
-- Goal: sp_AantalAllergenenProducten (opdracht 4)
-- Het totaal aantal product-allergeen rijen voor het overzicht, eventueel
-- gefilterd op een allergeen. Nodig voor de server-side paginering (class
-- Paginering rekent hiermee het aantal pagina's uit).
DROP PROCEDURE IF EXISTS sp_AantalAllergenenProducten;

CREATE PROCEDURE sp_AantalAllergenenProducten(IN p_AllergeenId TINYINT UNSIGNED)
BEGIN
    SELECT   COUNT(*) AS Aantal
    FROM     Product P
    JOIN     ProductPerAllergeen PPA ON PPA.ProductId = P.Id AND PPA.IsActief = 1
    JOIN     Allergeen A             ON A.Id = PPA.AllergeenId AND A.IsActief = 1
    WHERE    P.IsActief = 1
    AND      (p_AllergeenId IS NULL OR A.Id = p_AllergeenId);
END
-- #PROCEDURE#
-- Goal: sp_AlleAllergenen (opdracht 4)
-- De lijst met actieve allergenen voor de keuzelijst (dropdown) boven het
-- Overzicht Allergenen. Gesorteerd op naam oplopend.
DROP PROCEDURE IF EXISTS sp_AlleAllergenen;

CREATE PROCEDURE sp_AlleAllergenen()
BEGIN
    SELECT   Id
            ,Naam
    FROM     Allergeen
    WHERE    IsActief = 1
    ORDER BY Naam ASC;
END
-- #PROCEDURE#
-- Goal: sp_LeverancierVanProduct - Overzicht leverancier gegevens (opdracht 4,
-- scenario_02 en scenario_03). Levert de leverancier van een product inclusief
-- adres uit tabel Contact. De LEFT JOIN zorgt ervoor dat een leverancier zonder
-- adres (ContactId IS NULL, bv. Hom Ken Food) ook terugkomt: de adreskolommen
-- zijn dan NULL en de view toont "Er zijn geen adresgegevens bekend". Heeft een
-- product meerdere leveranciers, dan wordt de leverancier van de laatste
-- levering gekozen.
DROP PROCEDURE IF EXISTS sp_LeverancierVanProduct;

CREATE PROCEDURE sp_LeverancierVanProduct(IN p_ProductId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id           AS ProductId
            ,P.Naam         AS ProductNaam
            ,L.Id           AS LeverancierId
            ,L.Naam         AS LeverancierNaam
            ,L.ContactPersoon
            ,L.Mobiel
            ,C.Straat
            ,C.Huisnummer
            ,C.Postcode
            ,C.Stad
    FROM     ProductPerLeverancier PPL
    JOIN     Product P      ON P.Id = PPL.ProductId
    JOIN     Leverancier L  ON L.Id = PPL.LeverancierId AND L.IsActief = 1
    LEFT JOIN Contact C     ON C.Id = L.ContactId
    WHERE    P.Id = p_ProductId
    GROUP BY P.Id, P.Naam, L.Id, L.Naam, L.ContactPersoon, L.Mobiel
            ,C.Straat, C.Huisnummer, C.Postcode, C.Stad
    ORDER BY MAX(PPL.DatumLevering) DESC
            ,L.Naam ASC
    LIMIT    1;
END
