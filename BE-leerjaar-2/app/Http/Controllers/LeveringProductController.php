<?php

namespace App\Http\Controllers;

use App\Database\LeverancierRepository;
use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;

class LeveringProductController extends Controller
{
    /**
     * `GET /leveranciers/{leverancier}/producten/{product}/levering`
     * — Scherm "Levering product" (Wireframe-04).
     */
    public function show(
        int $leverancier,
        int $product,
        LeverancierRepository $repository
    ): View {
        $gegevens = $repository->leveringInfo($product, $leverancier);

        abort_if($gegevens === null, 404);

        return view('leveranciers.levering-product', [
            'gegevens' => $gegevens,
            'melding'  => null,
        ]);
    }

    /**
     * `POST /leveranciers/{leverancier}/producten/{product}/levering`
     * — Een nieuwe zending opslaan (scenario 01 en 02 van user story 02).
     *
     * De validatie gebeurt in de controller; het opslaan zelf volledig in de
     * stored procedure sp_NieuweLevering (transactie, controle op IsActief).
     * Bij een niet meer actief product wordt er dus niets geschreven en komt
     * de melding uit de procedure terug op ditzelfde scherm.
     */
    public function store(
        Request $request,
        int $leverancier,
        int $product,
        LeverancierRepository $repository
    ): RedirectResponse|View {
        $gegevens = $repository->leveringInfo($product, $leverancier);

        abort_if($gegevens === null, 404);

        $gevalideerd = $request->validate(
            [
                'Aantal' => ['required', 'integer', 'min:1'],
                'DatumEerstVolgendeLevering' => ['required', 'date'],
            ],
            [
                'Aantal.required' => 'Vul een aantal producteenheden in.',
                'Aantal.integer' => 'Het aantal producteenheden moet een geheel getal zijn.',
                'Aantal.min' => 'Het aantal producteenheden moet groter zijn dan 0.',
                'DatumEerstVolgendeLevering.required' => 'Vul de datum van de eerstvolgende levering in.',
                'DatumEerstVolgendeLevering.date' => 'Vul een geldige datum in, bijvoorbeeld 29-05-2024.',
            ]
        );

        $resultaat = $repository->nieuweLevering(
            $leverancier,
            $product,
            (int) $gevalideerd['Aantal'],
            $gevalideerd['DatumEerstVolgendeLevering']
        );

        // Scenario 01: opgeslagen. Terug naar het scherm Geleverde producten,
        // waar de gewijzigde voorraad en de laatste levering zichtbaar zijn.
        if ((int) $resultaat->Gelukt === 1) {
            return redirect()
                ->route('leverancier.producten', $leverancier)
                ->with('status', __('De nieuwe zending is opgeslagen en de voorraad is bijgewerkt.'));
        }

        // Scenario 02: er is niets opgeslagen, alleen de melding tonen.
        return view('leveranciers.levering-product', [
            'gegevens' => $gegevens,
            'melding' => $resultaat->Melding,
        ]);
    }
}
