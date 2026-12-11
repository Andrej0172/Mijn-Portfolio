<?php

namespace App\Database;

use App\Support\Paginering;

/**
 * De datalaag van de user stories (opdracht 2 en 3).
 *
 * Elke methode roept één stored procedure aan via DatabaseConnectie. Er
 * wordt geen enkele UPDATE/INSERT in PHP uitgevoerd: dat gebeurt volledig
 * in de procedures (zie database/stored_procedures.sql).
 */
class LeverancierRepository
{
    /**
     * Wireframe-01 (opdracht 2): één pagina leveranciers met het aantal
     * verschillende producten. De paginering gebeurt in de database.
     *
     * @return array<int, object>
     */
    public function overzicht(Paginering $paginering): array
    {
        return DatabaseConnectie::procedure('sp_OverzichtLeveranciers', [
            $paginering->offset(),
            $paginering->perPagina(),
        ]);
    }

    /**
     * Het totaal aantal actieve leveranciers (voor de paginering).
     */
    public function aantalLeveranciers(): int
    {
        $rijen = DatabaseConnectie::procedure('sp_AantalLeveranciers');

        return (int) ($rijen[0]->Aantal ?? 0);
    }

    /**
     * Opdracht 3, Wireframe-02: één pagina van Overzicht leveranciers.
     *
     * @return array<int, object>
     */
    public function overzichtWijzigen(Paginering $paginering): array
    {
        return DatabaseConnectie::procedure('sp_OverzichtWijzigenLeveranciers', [
            $paginering->offset(),
            $paginering->perPagina(),
        ]);
    }

    /**
     * Opdracht 3, Wireframe-03/04: leverancier inclusief adres (Contact).
     */
    public function details(int $leverancierId): ?object
    {
        $rijen = DatabaseConnectie::procedure('sp_LeverancierDetails', [$leverancierId]);

        return $rijen[0] ?? null;
    }

    /**
     * Opdracht 3, Wireframe-04: de leverancier en het adres wijzigen.
     *
     * De procedure doet beide UPDATE's in één transactie en geeft true terug
     * als alles is opgeslagen. Bij een fout is alles teruggedraaid (false).
     *
     * @param  array{Naam: string, ContactPersoon: string, LeverancierNummer: string, Mobiel: string, Straat: string, Huisnummer: string, Postcode: string, Stad: string}  $gegevens
     */
    public function wijzig(int $leverancierId, array $gegevens): bool
    {
        $rijen = DatabaseConnectie::procedure('sp_WijzigLeverancier', [
            $leverancierId,
            $gegevens['Naam'],
            $gegevens['ContactPersoon'],
            $gegevens['LeverancierNummer'],
            $gegevens['Mobiel'],
            $gegevens['Straat'],
            $gegevens['Huisnummer'],
            $gegevens['Postcode'],
            $gegevens['Stad'],
        ]);

        return (int) ($rijen[0]->Gelukt ?? 0) === 1;
    }

    /**
     * De gegevens van één leverancier, ook als die geen producten levert.
     */
    public function leverancier(int $leverancierId): ?object
    {
        $rijen = DatabaseConnectie::procedure('sp_LeverancierOphalen', [$leverancierId]);

        return $rijen[0] ?? null;
    }

    /**
     * Wireframe-02: de geleverde producten van één leverancier.
     *
     * @return array<int, GeleverdProduct>
     */
    public function geleverdeProducten(int $leverancierId): array
    {
        $rijen = DatabaseConnectie::procedure('sp_GeleverdeProducten', [$leverancierId]);

        return array_map(fn (object $regel) => new GeleverdProduct($regel), $rijen);
    }

    /**
     * Wireframe-04: de gegevens op het scherm "Levering product".
     */
    public function leveringInfo(int $productId, int $leverancierId): ?object
    {
        $rijen = DatabaseConnectie::procedure('sp_GetLeveringInfo', [$productId, $leverancierId]);

        return $rijen[0] ?? null;
    }

    /**
     * Wireframe-04: een nieuwe zending opslaan.
     *
     * Geeft een object terug met twee eigenschappen:
     *  - Gelukt:  1 als het opgeslagen is, 0 als het niet mocht
     *  - Melding: null bij succes, anders de melding uit de procedure
     */
    public function nieuweLevering(
        int $leverancierId,
        int $productId,
        int $aantal,
        string $datumEerstVolgendeLevering
    ): object {
        $rijen = DatabaseConnectie::procedure('sp_NieuweLevering', [
            $leverancierId,
            $productId,
            $aantal,
            $datumEerstVolgendeLevering,
        ]);

        return $rijen[0];
    }
}
