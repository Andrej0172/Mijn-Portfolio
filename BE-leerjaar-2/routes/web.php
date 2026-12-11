<?php

use App\Http\Controllers\AllergenenOverzichtController;
use App\Http\Controllers\GebruikerBeheerController;
use App\Http\Controllers\GeleverdeProductenController;
use App\Http\Controllers\LeverancierOverzichtController;
use App\Http\Controllers\LeveringInformatieController;
use App\Http\Controllers\LeveringProductController;
use App\Http\Controllers\MagazijnOverzichtController;
use App\Http\Controllers\OverzichtAllergenenController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\VoorraadBeheerController;
use App\Http\Controllers\WijzigenLeverancierController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    /*
     * Leesrecht op het magazijn: Magazijnmedewerker en Administrator.
     * De gebruiker zonder recht krijgt hier een 403, ook via de URL.
     */
    Route::middleware('can:magazijn.bekijken')->group(function () {
        Route::get('/magazijn', [MagazijnOverzichtController::class, 'index'])
            ->name('magazijn.index');

        Route::get('/magazijn/product/{product}/levering', [LeveringInformatieController::class, 'show'])
            ->name('magazijn.levering');

        Route::get('/magazijn/product/{product}/allergenen', [AllergenenOverzichtController::class, 'show'])
            ->name('magazijn.allergenen');

        /*
         * User story 01: overzicht leveranciers en de door hen geleverde
         * producten. Deze schermen werken met PDO en stored procedures.
         */
        Route::get('/leveranciers', [LeverancierOverzichtController::class, 'index'])
            ->name('leverancier.overzicht');

        Route::get('/leveranciers/{leverancier}/producten', [GeleverdeProductenController::class, 'show'])
            ->name('leverancier.producten');
    });

    /*
     * Opdracht 4 - User story 01: Overzicht Allergenen (Manager, Magazijn-
     * medewerker en Administrator). PDO, stored procedures en server-side
     * paginering (max. 4 records per pagina).
     */
    Route::middleware('can:allergenen.bekijken')->group(function () {
        Route::get('/allergenen', [OverzichtAllergenenController::class, 'index'])
            ->name('allergenen.overzicht');

        Route::get('/allergenen/product/{product}/leverancier', [OverzichtAllergenenController::class, 'leverancier'])
            ->whereNumber('product')
            ->name('allergenen.leverancier');
    });

    /*
     * User story 02: een nieuwe zending van een product toevoegen.
     */
    Route::middleware('can:magazijn.bekijken')->group(function () {
        Route::get('/leveranciers/{leverancier}/producten/{product}/levering', [LeveringProductController::class, 'show'])
            ->name('levering.product');

        Route::post('/leveranciers/{leverancier}/producten/{product}/levering', [LeveringProductController::class, 'store'])
            ->name('levering.opslaan');
    });

    /*
     * Opdracht 3 - User story 01: Wijzigen leverancier (Manager en
     * Administrator). PDO, stored procedures en server-side paginering.
     */
    Route::middleware('can:leverancier.wijzigen')->group(function () {
        Route::get('/leveranciers/wijzigen', [WijzigenLeverancierController::class, 'index'])
            ->name('leverancier.wijzigen.overzicht');

        Route::get('/leveranciers/wijzigen/{leverancier}', [WijzigenLeverancierController::class, 'show'])
            ->whereNumber('leverancier')
            ->name('leverancier.wijzigen.details');

        Route::get('/leveranciers/wijzigen/{leverancier}/bewerken', [WijzigenLeverancierController::class, 'edit'])
            ->whereNumber('leverancier')
            ->name('leverancier.wijzigen.bewerken');

        Route::put('/leveranciers/wijzigen/{leverancier}', [WijzigenLeverancierController::class, 'update'])
            ->whereNumber('leverancier')
            ->name('leverancier.wijzigen.opslaan');
    });

    /*
     * Schrijfrechten: alleen de Administrator.
     */
    Route::middleware('can:magazijn.voorraad-bijwerken')->group(function () {
        Route::get('/magazijn/voorraad', [VoorraadBeheerController::class, 'index'])
            ->name('magazijn.voorraad');

        Route::put('/magazijn/voorraad/{magazijn}', [VoorraadBeheerController::class, 'update'])
            ->name('magazijn.voorraad.bijwerken');
    });

    Route::middleware('can:gebruiker.beheren')->group(function () {
        Route::get('/gebruikers', [GebruikerBeheerController::class, 'index'])
            ->name('gebruiker.index');

        Route::patch('/gebruikers/{user}/rol', [GebruikerBeheerController::class, 'wijzigRol'])
            ->name('gebruiker.rol');
    });

    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';
