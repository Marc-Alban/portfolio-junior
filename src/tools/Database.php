<?php
declare (strict_types = 1);

namespace App\Tools;

use Exception;
use \PDO;

class Database
{
/************************************PDO Connexion************************************************* */
    /**
     * Retourne la base de donnée si elle n'existe pas
     * Sinon reprend la bdd existante
     *
     * @return PDO
     */
    public static function getPdo(): PDO
    {
        try {
            if (self::$instance === null) {
                $pdoOptions[PDO::MYSQL_ATTR_INIT_COMMAND] = "SET NAMES utf8";
                self::$instance = new PDO(
                    'mysql:host=' . self::env('DB_HOST', 'localhost') . ';dbname=' . self::env('DB_NAME', 'bmfinance') . ';',
                    self::env('DB_USER', 'root'),
                    self::env('DB_PASSWORD', ''),
                    $pdoOptions
                );
            }
            return self::$instance;
        } catch (Exception $e) {
            die('Erreur : ' . $e->getMessage());
        }
    }

    /**
     * Lit une variable d'environnement avec une valeur par défaut
     */
    private static function env(string $key, string $default): string
    {
        $value = getenv($key);
        return ($value === false || $value === '') ? $default : $value;
    }

/************************************End PDO Connexion************************************************* */
    private static $instance = null;
}
