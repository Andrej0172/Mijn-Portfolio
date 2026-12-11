<?php

namespace App\Database;

use DateTime;

/**
 * Eén regel van het scherm "Geleverde producten" (Wireframe-02).
 *
 * De ruwe rij uit de stored procedure sp_GeleverdeProducten wordt hierin
 * omgezet naar bruikbare waarden, zodat de view geen rekenwerk of
 * datumconversies hoeft te doen.
 */
class GeleverdProduct
{
    public function __construct(private readonly object $regel)
    {
    }

    public function productId(): int
    {
        return (int) $this->regel->ProductId;
    }

    public function naam(): string
    {
        return (string) $this->regel->ProductNaam;
    }

    public function aantalInMagazijn(): int
    {
        return (int) $this->regel->AantalInMagazijn;
    }

    /**
     * De verpakkingseenheid als leesbare tekst, bijvoorbeeld "5 kg".
     */
    public function verpakkingsEenheid(): string
    {
        $getal = number_format((float) $this->regel->VerpakkingsEenheid, 2, ',', '');

        return rtrim(rtrim($getal, '0'), ',').' kg';
    }

    /**
     * De datum van de laatste zending in dd-mm-jjjj.
     */
    public function laatsteLevering(): string
    {
        $datum = DateTime::createFromFormat('Y-m-d', (string) $this->regel->LaatsteLevering);

        return $datum === false ? '-' : $datum->format('d-m-Y');
    }
}
