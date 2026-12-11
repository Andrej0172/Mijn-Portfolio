use App\Database\DatabaseConnectie;
echo "== Scenario 01: filter Lactose (allergeen 4) ==\n";
foreach (DatabaseConnectie::procedure('sp_OverzichtAllergenen', [0, 4, 4]) as $r) {
    echo " - {$r->ProductNaam} | {$r->AllergeenNaam} | aantal=" . ($r->AantalAanwezig ?? 'NULL') . "\n";
}
echo "== Scenario 02: leverancier van Kruis Drop (product 12) ==\n";
$l = DatabaseConnectie::procedure('sp_LeverancierVanProduct', [12])[0] ?? null;
echo $l ? " - {$l->LeverancierNaam} | {$l->ContactPersoon} | {$l->Mobiel} | stad=" . ($l->Stad ?? 'NULL') . " straat=" . ($l->Straat ?? 'NULL') . "\n" : " - geen\n";
echo "== Scenario 03: leverancier van Drop ninja's (product 14) ==\n";
$l = DatabaseConnectie::procedure('sp_LeverancierVanProduct', [14])[0] ?? null;
echo $l ? " - {$l->LeverancierNaam} | {$l->ContactPersoon} | {$l->Mobiel} | stad=" . ($l->Stad ?? 'NULL') . " straat=" . ($l->Straat ?? 'NULL') . "  (NULL = geen adresgegevens -> melding)\n" : " - geen\n";
echo "== Aantallen: ongefilterd / Soja(5) ==\n";
echo " - totaal=" . DatabaseConnectie::procedure('sp_AantalAllergenenProducten', [null])[0]->Aantal;
echo " | soja="  . DatabaseConnectie::procedure('sp_AantalAllergenenProducten', [5])[0]->Aantal . "\n";
