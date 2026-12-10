<?php

class Database{
    private string $host = 'localhost';
    private string $dbName = 'negozio_musica';
    private string $username = 'root';
    private string $password = '';
    private ?PDO $conn = null;


    public function getConnection(): PDO{
        if($this->conn == null){
            $dsn = "mysql.host={$this->host};dbName={$this->dbName};charset=utf8mb4";
            $opzioni = [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            ];
            $this->conn = new PDO($dsn, $this->username, $this->password, $opzioni);
        }
        return $this->conn;
    }
}