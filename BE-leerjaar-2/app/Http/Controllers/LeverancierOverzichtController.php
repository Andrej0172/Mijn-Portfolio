<?php

namespace App\Http\Controllers;

use App\Database\LeverancierRepository;
use App\Support\Paginering;
use Illuminate\Contracts\View\View;
use Illuminate\Http\Request;

class LeverancierOverzichtController extends Controller
{
    /**
     * `GET /leveranciers` — Overzicht leveranciers (Wireframe-01).
     *
     * De sortering (aantal producten aflopend, bij gelijke aantallen de naam
     * oplopend) gebeurt in de stored procedure sp_OverzichtLeveranciers.
     */
    public function index(Request $request, LeverancierRepository $repository): View
    {
        // Opdracht 3: server-side paginering, max. 4 leveranciers per pagina.
        $paginering = new Paginering(
            $repository->aantalLeveranciers(),
            $request->integer('pagina', 1)
        );

        return view('leveranciers.overzicht', [
            'leveranciers' => $repository->overzicht($paginering),
            'paginering'   => $paginering,
        ]);
    }
}
