<?php

namespace App\Http\Controllers;

use App\Database\LeverancierRepository;
use Illuminate\Contracts\View\View;

class GeleverdeProductenController extends Controller
{
    /**
     * `GET /leveranciers/{leverancier}/producten` — Geleverde producten
     * (Wireframe-02 bij producten, Wireframe-03 zonder producten).
     *
     * De sortering op "Aantal in Magazijn" aflopend zit in de stored
     * procedure sp_GeleverdeProducten. Een leverancier zonder producten levert
     * een lege lijst; de view toont dan de melding uit de user story en laadt
     * na 3 seconden het overzicht weer op.
     */
    public function show(int $leverancier, LeverancierRepository $repository): View
    {
        $bedrijf = $repository->leverancier($leverancier);

        abort_if($bedrijf === null, 404);

        return view('leveranciers.geleverde-producten', [
            'leverancier' => $bedrijf,
            'producten'   => $repository->geleverdeProducten($leverancier),
        ]);
    }
}
