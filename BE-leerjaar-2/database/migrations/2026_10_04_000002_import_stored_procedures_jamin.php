<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * De stored procedures uit database/stored_procedures.sql uitvoeren.
     *
     * In dat bestand staat elke procedure tussen twee regels met daarin
     * exact `-- #PROCEDURE#`. We splitten het bestand daarop en voeren elk
     * stuk één voor één uit met DB::unprepared(). Zo hoeven we geen
     * DELIMITER te gebruiken; dat is een commando van de mysql-client en
     * werkt niet via PDO.
     */
    public function up(): void
    {
        $script = file_get_contents(database_path('stored_procedures.sql'));

        if ($script === false) {
            throw new RuntimeException('Stored procedures stored_procedures.sql konden niet gelezen worden.');
        }

        foreach ($this->procedureStukken($script) as $stuk) {
            DB::unprepared($stuk);
        }
    }

    /**
     * De stored procedures weer weghalen.
     */
    public function down(): void
    {
        foreach ([
            'sp_LeverancierVanProduct',
            'sp_AlleAllergenen',
            'sp_AantalAllergenenProducten',
            'sp_OverzichtAllergenen',
            'sp_WijzigLeverancier',
            'sp_LeverancierDetails',
            'sp_OverzichtWijzigenLeveranciers',
            'sp_AantalLeveranciers',
            'sp_NieuweLevering',
            'sp_GetLeveringInfo',
            'sp_LeverancierOphalen',
            'sp_GeleverdeProducten',
            'sp_OverzichtLeveranciers',
        ] as $procedure) {
            DB::unprepared("DROP PROCEDURE IF EXISTS {$procedure}");
        }
    }

    /**
     * Het SQL-bestand splitsen op de scheidingsregels, waarbij lege stukken
     * en regels die alleen commentaar bevatten worden overgeslagen.
     *
     * @return array<int, string>
     */
    private function procedureStukken(string $script): array
    {
        $delen = preg_split('/^\s*--\s*#PROCEDURE#\s*$/m', $script) ?: [];

        $stukken = [];

        foreach ($delen as $deel) {
            $zonderCommentaar = preg_replace('/^\s*--.*$/m', '', $deel);

            if (trim((string) $zonderCommentaar) !== '') {
                $stukken[] = trim($deel);
            }
        }

        return $stukken;
    }
};
