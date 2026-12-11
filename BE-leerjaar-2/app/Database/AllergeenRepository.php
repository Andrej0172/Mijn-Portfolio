<?php

namespace App\Database;

use App\Support\Paginering;

/**
 * De datalaag van user story 01 (opdracht 4): Overzicht Allergenen.
 *
 * Elke methode roept via DatabaseConnectie één stored procedure aan met
 * prepared statements (PDO). Er wordt geen SQL in PHP opgebouwd.
 */
class AllergeenRepository
{
    /**
     * Eén pagina van het Overzicht Allergenen (scenario_01). Met $allergeenId
     * = null worden alle allergenen getoond, anders wordt gefilterd op het
     * gekozen allergeen. De paginering gebeurt in de database (LIMIT/OFFSET).
     *
     * @return array<int, object>
     */
    public function overzicht(Paginering $paginering, ?int $allergeenId = null): array
    {
        return DatabaseConnectie::procedure('sp_OverzichtAllergenen', [
            $paginering->offset(),
            $paginering->perPagina(),
            $allergeenId,
        ]);
    }

    /**
     * Het totaal aantal product-allergeen rijen (voor de paginering),
     * eventueel gefilterd op een allergeen.
     */
    public function aantal(?int $allergeenId = null): int
    {
        $rijen = DatabaseConnectie::procedure('sp_AantalAllergenenProducten', [
            $allergeenId,
        ]);

        return (int) ($rijen[0]->Aantal ?? 0);
    }

    /**
     * De allergenen voor de keuzelijst (dropdown) boven het overzicht.
     *
     * @return array<int, object>
     */
    public function allergenen(): array
    {
        return DatabaseConnectie::procedure('sp_AlleAllergenen');
    }

    /**
     * De leverancier van een product inclusief adres (scenario_02 en _03).
     * Is er geen adres bekend (ContactId is NULL), dan zijn de adreskolommen
     * null en toont de view "Er zijn geen adresgegevens bekend".
     */
    public function leverancierVanProduct(int $productId): ?object
    {
        $rijen = DatabaseConnectie::procedure('sp_LeverancierVanProduct', [$productId]);

        return $rijen[0] ?? null;
    }
}
