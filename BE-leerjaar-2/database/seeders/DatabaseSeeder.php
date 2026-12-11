<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class DatabaseSeeder extends Seeder
{
    /**
     * De inlogaccounts uit de opdracht aanmaken.
     *
     * Het wachtwoord is overal `password`, zodat je in kunt loggen om de
     * schermen (en de rechten van elke rol) te bekijken.
     */
    public function run(): void
    {
        /*
         * De rollen voor de overgebleven `roles`-tabel (role_id in users).
         * De volgorde is vast: id 2 is de standaardrol van een nieuw account.
         */
        $rollen = [
            ['id' => 1, 'name' => User::ROL_GEBRUIKER, 'description' => 'Zonder magazijntoegang'],
            ['id' => 2, 'name' => User::ROL_MAGAZIJNMEDEWERKER, 'description' => 'Mag het magazijn bekijken'],
            ['id' => 3, 'name' => User::ROL_ADMINISTRATOR, 'description' => 'Alle rechten'],
            ['id' => 4, 'name' => User::ROL_MANAGER, 'description' => 'Mag leveranciergegevens wijzigen'],
        ];

        foreach ($rollen as $rol) {
            DB::table('roles')->updateOrInsert(
                ['id' => $rol['id']],
                [
                    'name' => $rol['name'],
                    'description' => $rol['description'],
                    'created_at' => now(),
                    'updated_at' => now(),
                ]
            );
        }

        $accounts = [
            ['name' => 'Magazijnmedewerker Jamin', 'email' => 'magazijn@jamin.nl', 'rolenum' => User::ROL_MAGAZIJNMEDEWERKER],
            ['name' => 'Administrator Jamin', 'email' => 'admin@jamin.nl', 'rolenum' => User::ROL_ADMINISTRATOR],
            ['name' => 'Manager Jamin', 'email' => 'manager@jamin.nl', 'rolenum' => User::ROL_MANAGER],
            ['name' => 'Gebruiker Jamin', 'email' => 'gebruiker@jamin.nl', 'rolenum' => User::ROL_GEBRUIKER],
            ['name' => 'Test Magazijnmedewerker', 'email' => 'test@example.com', 'rolenum' => User::ROL_MAGAZIJNMEDEWERKER],
        ];

        foreach ($accounts as $account) {
            User::firstOrCreate(
                ['email' => $account['email']],
                [
                    'name' => $account['name'],
                    'rolenum' => $account['rolenum'],
                    'password' => 'password',
                    'email_verified_at' => now(),
                ]
            );
        }
    }
}
