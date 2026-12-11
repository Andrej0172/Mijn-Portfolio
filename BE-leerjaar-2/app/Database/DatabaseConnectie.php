<?php

namespace App\Database;

use PDO;
use PDOException;
use RuntimeException;

/**
 * De PDO-verbinding voor de schermen van de user stories.
 *
 * De bestaande schermen gebruiken Eloquent; de nieuwe schermen (overzicht
 * leveranciers, geleverde producten, levering product) werken bewust met
 * pure PDO zodat de opdracht (PDO met prepared statements + stored
 * procedures) gehaald wordt. De inloggegevens komen uit config/database.php
 * (.env): er staat dus geen wachtwoord in deze code.
 */
class DatabaseConnectie
{
    private static ?PDO $verbinding = null;

    /**
     * De enige PDO-verbinding van de applicatie (singleton).
     */
    public static function ophalen(): PDO
    {
        if (self::$verbinding instanceof PDO) {
            return self::$verbinding;
        }

        $config = config('database.connections.mysql');

        $dsn = sprintf(
            'mysql:host=%s;port=%s;dbname=%s;charset=utf8mb4',
            $config['host'],
            $config['port'],
            $config['database']
        );

        try {
            self::$verbinding = new PDO(
                $dsn,
                $config['username'],
                $config['password'] ?? '',
                [
                    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_OBJ,
                    // Nodig: alleen bij emulated prepares kun je een stored
                    // procedure aanroepen met gebonden parameters.
                    PDO::ATTR_EMULATE_PREPARES   => true,
                    PDO::ATTR_STRINGIFY_FETCHES  => false,
                ]
            );
        } catch (PDOException $e) {
            throw new RuntimeException(
                'Kon geen verbinding maken met de database: '.$e->getMessage(),
                0,
                $e
            );
        }

        return self::$verbinding;
    }

    /**
     * Een stored procedure uitvoeren met prepared statement.
     *
     * @param  array<int, mixed>  $parameters  Positieve parameters in de volgorde van de procedure
     * @return array<int, object> De rijen van de resultaatset
     */
    public static function procedure(string $naam, array $parameters = []): array
    {
        if (! preg_match('/^[A-Za-z0-9_]+$/', $naam)) {
            throw new RuntimeException("Ongeldige procedurenaam: {$naam}");
        }

        $verbinding = self::ophalen();

        $plaatsen = implode(',', array_fill(0, count($parameters), '?'));

        // Prepared statement: de waarden gaan nooit als SQL in de query.
        $statement = $verbinding->prepare("CALL {$naam}({$plaatsen})");
        $statement->execute(array_values($parameters));

        $rijen = $statement->fetchAll();

        // Een CALL levert naast de resultaatset ook een statusresultaat op.
        // Door de cursor te sluiten kan er direct daarna een volgende
        // procedure op dezelfde verbinding worden aangeroepen.
        $statement->closeCursor();

        return $rijen;
    }
}
