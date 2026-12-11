# Jamin Magazijn – Backend leerjaar 2

Webapplicatie voor het magazijn van snoepgroothandel **Jamin**, gebouwd voor het vak Backend (BE) in leerjaar 2. Elke opdracht voegde een nieuwe functie aan de site toe.

## Wat kan de applicatie?
- **Magazijnoverzicht** – alle producten met voorraad, plus leveringsinformatie en allergenen per product
- **Overzicht leveranciers** – leveranciers met het aantal producten dat ze leveren, en per leverancier de geleverde producten
- **Levering toevoegen** – een nieuwe levering voor een product registreren, met validatie en een melding als een product niet actief is
- **Leverancier wijzigen** – overzicht, detailscherm en bewerkformulier voor leveranciersgegevens
- **Overzicht allergenen** – producten filteren op allergeen en de bijbehorende leverancier bekijken
- **Voorraadbeheer** – voorraad in het magazijn bijwerken
- **Gebruikers en rollen** – inloggen (Laravel Breeze) en rechten per rol; een beheerder kan rollen van gebruikers wijzigen
- **Paginering** – lange overzichten worden over pagina's verdeeld

## Technieken
- **Laravel 13** (PHP 8.3) met Blade-views en Tailwind CSS
- **MySQL** met **stored procedures** voor de data (`database/stored_procedures.sql`), bijvoorbeeld `sp_OverzichtLeveranciers`, `sp_NieuweLevering` en `sp_WijzigLeverancier`
- Autorisatie met Gates/middleware (`can:magazijn.bekijken`, `can:leverancier.wijzigen`, ...)
- **PHPUnit**-tests, o.a. voor de paginering (`tests/Unit/PagineringTest.php`)
- Git-workflow met feature-branches

## Documentatie
In de map [`docs`](./docs):
- Klassendiagram (`Klassendiagram.png` / `.drawio`)
- Database-specificatie, testplan en testrapport
- Screenshots van testscenario's en het unittest-resultaat

In [`vids`](./vids) staat een demovideo van het allergenenoverzicht.

## Lokaal draaien
```bash
composer install
npm install && npm run build
cp .env.example .env
php artisan key:generate
# vul de databasegegevens in .env in
php artisan migrate --seed
php artisan serve
```
Het databasescript staat ook los in `database/create_script.sql` en de stored procedures in `database/stored_procedures.sql`.

## Mijn bijdrage
Ik heb dit project zelf gebouwd: de database en stored procedures, de controllers, de views en de tests.
