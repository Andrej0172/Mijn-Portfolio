<?php

namespace App\Support;

use InvalidArgumentException;

/**
 * Server-side paginering voor de PDO-schermen.
 *
 * De database levert met LIMIT/OFFSET alleen de rijen van één pagina (zie
 * de stored procedures). Deze class rekent uit welke rijen dat zijn
 * (offset) en hoeveel pagina's er zijn, zodat de view de paginalinks kan
 * tonen. De class gebruikt geen database en is daardoor los te unit-testen
 * (tests/Unit/PagineringTest.php).
 */
final class Paginering
{
    /** Het maximaal aantal records per pagina uit de opdracht. */
    public const STANDAARD_PER_PAGINA = 4;

    private readonly int $huidigePagina;

    /**
     * @param  int  $totaal  Het totaal aantal records in de database
     * @param  int  $gevraagdePagina  Het paginanummer uit de URL (?pagina=)
     * @param  int  $perPagina  Het maximaal aantal records per pagina
     */
    public function __construct(
        private readonly int $totaal,
        int $gevraagdePagina = 1,
        private readonly int $perPagina = self::STANDAARD_PER_PAGINA
    ) {
        if ($perPagina < 1) {
            throw new InvalidArgumentException('Het aantal records per pagina moet minimaal 1 zijn.');
        }

        if ($totaal < 0) {
            throw new InvalidArgumentException('Het totaal aantal records kan niet negatief zijn.');
        }

        // Een te klein of te groot paginanummer (bv. ?pagina=99) wordt
        // begrensd, zodat de gebruiker nooit een lege pagina krijgt.
        $this->huidigePagina = min(max(1, $gevraagdePagina), $this->aantalPaginas());
    }

    public function totaal(): int
    {
        return $this->totaal;
    }

    public function perPagina(): int
    {
        return $this->perPagina;
    }

    public function huidigePagina(): int
    {
        return $this->huidigePagina;
    }

    /**
     * Het aantal pagina's; bij 0 records is er nog steeds 1 (lege) pagina.
     */
    public function aantalPaginas(): int
    {
        return max(1, (int) ceil($this->totaal / $this->perPagina));
    }

    /**
     * Het aantal rijen dat de database moet overslaan (OFFSET).
     */
    public function offset(): int
    {
        return ($this->huidigePagina - 1) * $this->perPagina;
    }

    public function heeftVorige(): bool
    {
        return $this->huidigePagina > 1;
    }

    public function heeftVolgende(): bool
    {
        return $this->huidigePagina < $this->aantalPaginas();
    }

    /**
     * Alle paginanummers, voor de links onder de tabel.
     *
     * @return array<int, int>
     */
    public function paginas(): array
    {
        return range(1, $this->aantalPaginas());
    }

    /**
     * Het nummer van het eerste record op deze pagina (voor "1 t/m 4 van 6").
     */
    public function eersteRecord(): int
    {
        return $this->totaal === 0 ? 0 : $this->offset() + 1;
    }

    /**
     * Het nummer van het laatste record op deze pagina.
     */
    public function laatsteRecord(): int
    {
        return min($this->offset() + $this->perPagina, $this->totaal);
    }
}
