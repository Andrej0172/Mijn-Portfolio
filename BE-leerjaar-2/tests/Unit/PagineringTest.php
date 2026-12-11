<?php

namespace Tests\Unit;

use App\Support\Paginering;
use PHPUnit\Framework\TestCase;

/**
 * Unit tests voor de class-methods van App\Support\Paginering.
 *
 * Testdata: er staan 6 leveranciers in de database en de opdracht vraagt
 * maximaal 4 records per pagina.
 */
class PagineringTest extends TestCase
{
    /**
     * Unit test 1: offset() en aantalPaginas() bij 6 leveranciers.
     *
     * Pagina 1 toont record 1 t/m 4 (OFFSET 0), pagina 2 toont record 5 en 6
     * (OFFSET 4). Er zijn dus 2 pagina's.
     */
    public function test_offset_en_aantal_paginas_bij_zes_leveranciers(): void
    {
        $pagina1 = new Paginering(totaal: 6, gevraagdePagina: 1, perPagina: 4);
        $pagina2 = new Paginering(totaal: 6, gevraagdePagina: 2, perPagina: 4);

        $this->assertSame(2, $pagina1->aantalPaginas());
        $this->assertSame(0, $pagina1->offset());
        $this->assertSame(4, $pagina1->laatsteRecord());
        $this->assertTrue($pagina1->heeftVolgende());
        $this->assertFalse($pagina1->heeftVorige());

        $this->assertSame(4, $pagina2->offset());
        $this->assertSame(5, $pagina2->eersteRecord());
        $this->assertSame(6, $pagina2->laatsteRecord());
        $this->assertFalse($pagina2->heeftVolgende());
    }

    /**
     * Unit test 2: een ongeldig paginanummer uit de URL wordt begrensd.
     *
     * ?pagina=99 wordt de laatste pagina en ?pagina=-3 wordt pagina 1, zodat
     * de stored procedure nooit een onzinnige OFFSET krijgt.
     */
    public function test_ongeldig_paginanummer_wordt_begrensd(): void
    {
        $teHoog = new Paginering(totaal: 6, gevraagdePagina: 99);
        $teLaag = new Paginering(totaal: 6, gevraagdePagina: -3);
        $leeg = new Paginering(totaal: 0, gevraagdePagina: 5);

        $this->assertSame(2, $teHoog->huidigePagina());
        $this->assertSame(4, $teHoog->offset());

        $this->assertSame(1, $teLaag->huidigePagina());
        $this->assertSame(0, $teLaag->offset());

        $this->assertSame(1, $leeg->aantalPaginas());
        $this->assertSame(0, $leeg->offset());
        $this->assertSame(0, $leeg->eersteRecord());
    }
}
