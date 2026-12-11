<?php

namespace App\Http\Controllers;

use App\Database\AllergeenRepository;
use App\Models\Product;
use App\Support\Paginering;
use Illuminate\Contracts\View\View;
use Illuminate\Http\Request;

/**
 * User story 01 (opdracht 4): Overzicht Allergenen.
 *
 * De manager ziet de producten die een allergeen bevatten en kan filteren op
 * een allergeen (keuzelijst + knop "Maak selectie"). Via de info-link ("?")
 * opent het scherm Overzicht leverancier gegevens. Alle data komt via PDO en
 * stored procedures binnen (AllergeenRepository).
 */
class OverzichtAllergenenController extends Controller
{
    /**
     * `GET /allergenen` — het Overzicht Allergenen (Wireframe-02).
     *
     * Server-side paginering: maximaal 4 records per pagina. De sortering
     * (A-Z op productnaam) en het filter gebeuren in de stored procedure.
     */
    public function index(Request $request, AllergeenRepository $repository): View
    {
        // Het gekozen allergeen uit de keuzelijst; null = toon alle allergenen.
        $allergeenId = $request->integer('allergeen') ?: null;

        $paginering = new Paginering(
            $repository->aantal($allergeenId),
            $request->integer('pagina', 1)
        );

        return view('allergenen.overzicht', [
            'regels'            => $repository->overzicht($paginering, $allergeenId),
            'allergenen'        => $repository->allergenen(),
            'gekozenAllergeen'  => $allergeenId,
            'paginering'        => $paginering,
        ]);
    }

    /**
     * `GET /allergenen/product/{product}/leverancier` — Overzicht leverancier
     * gegevens (Wireframe-03 / Wireframe-04, scenario_02 en scenario_03).
     */
    public function leverancier(Product $product, AllergeenRepository $repository): View
    {
        return view('allergenen.leverancier', [
            'product'     => $product,
            'leverancier' => $repository->leverancierVanProduct($product->Id),
        ]);
    }
}
