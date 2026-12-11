<?php

namespace App\Http\Controllers;

use App\Database\LeverancierRepository;
use App\Support\Paginering;
use Illuminate\Contracts\View\View;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use RuntimeException;

/**
 * Opdracht 3 - User story 01: Wijzigen leverancier.
 *
 * Alle database-acties lopen via LeverancierRepository (PDO + stored
 * procedures). Deze controller valideert alleen de invoer en kiest de view.
 */
class WijzigenLeverancierController extends Controller
{
    /** Melding scenario_01. */
    public const MELDING_GELUKT = 'De wijzigingen zijn doorgevoerd';

    /** Melding scenario_02. */
    public const MELDING_STORING = 'Door een technische storing is het niet mogelijk de wijziging door te voeren. Probeer het op een later moment nog eens';

    /**
     * `GET /leveranciers/wijzigen` — Overzicht leveranciers (Wireframe-02),
     * server-side gepagineerd met maximaal 4 records per pagina.
     */
    public function index(Request $request, LeverancierRepository $repository): View
    {
        $paginering = new Paginering(
            $repository->aantalLeveranciers(),
            $request->integer('pagina', 1)
        );

        return view('leveranciers.wijzigen.overzicht', [
            'leveranciers' => $repository->overzichtWijzigen($paginering),
            'paginering'   => $paginering,
        ]);
    }

    /**
     * `GET /leveranciers/wijzigen/{leverancier}` — Leverancier Details
     * (Wireframe-03).
     */
    public function show(int $leverancier, LeverancierRepository $repository): View
    {
        $gegevens = $repository->details($leverancier);

        abort_if($gegevens === null, 404);

        return view('leveranciers.wijzigen.details', [
            'leverancier' => $gegevens,
        ]);
    }

    /**
     * `GET /leveranciers/wijzigen/{leverancier}/bewerken` — Wijzig
     * Leveranciergegevens (Wireframe-04).
     */
    public function edit(int $leverancier, LeverancierRepository $repository): View
    {
        $gegevens = $repository->details($leverancier);

        abort_if($gegevens === null, 404);

        return view('leveranciers.wijzigen.bewerken', [
            'leverancier' => $gegevens,
        ]);
    }

    /**
     * `PUT /leveranciers/wijzigen/{leverancier}` — Sla op.
     *
     * Scenario_01: de procedure slaat alles op -> melding "De wijzigingen
     * zijn doorgevoerd". Scenario_02: de procedure draait alles terug (of de
     * database is niet bereikbaar) -> melding over de technische storing.
     * In beide gevallen gaat de gebruiker na 3 seconden naar Leverancier
     * Details (zie de view bewerken.blade.php).
     */
    public function update(Request $request, int $leverancier, LeverancierRepository $repository): RedirectResponse
    {
        abort_if($repository->details($leverancier) === null, 404);

        $gegevens = $request->validate(
            [
                'Naam'              => ['required', 'string', 'max:50'],
                'ContactPersoon'    => ['required', 'string', 'max:50'],
                'LeverancierNummer' => ['required', 'string', 'max:15'],
                'Mobiel'            => ['required', 'string', 'max:12'],
                'Straat'            => ['required', 'string', 'max:50'],
                'Huisnummer'        => ['required', 'string', 'max:6'],
                'Postcode'          => ['required', 'string', 'max:6'],
                'Stad'              => ['required', 'string', 'max:50'],
            ],
            [
                'required' => 'Het veld :attribute is verplicht.',
                'max'      => 'Het veld :attribute mag maximaal :max tekens bevatten.',
            ],
            [
                'Naam'              => 'Naam',
                'ContactPersoon'    => 'Contactpersoon',
                'LeverancierNummer' => 'Leveranciernummer',
                'Straat'            => 'Straatnaam',
            ]
        );

        try {
            $gelukt = $repository->wijzig($leverancier, $gegevens);
        } catch (RuntimeException) {
            // PDOException is ook een RuntimeException: database onbereikbaar.
            $gelukt = false;
        }

        return redirect()
            ->route('leverancier.wijzigen.bewerken', $leverancier)
            ->with('gelukt', $gelukt)
            ->with('melding', $gelukt ? self::MELDING_GELUKT : self::MELDING_STORING);
    }
}
