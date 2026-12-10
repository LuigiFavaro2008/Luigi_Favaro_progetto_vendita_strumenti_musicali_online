<?php


class Utente
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }


    //funzione per registrare un nuovo utente
    public function registra(string $nome, string $email, string $password): bool
    {
        $sqlControllo = "SELECT id 
                        FROM utenti 
                        WHERE email = :email 
                        LIMIT 1";
        $stmtControllo = $this->db->prepare($sqlControllo);
        $stmtControllo->execute(['email' => $email]);

        if ($stmtControllo->fetch()) {
            return false; //email già registrata
        }

        $passwordHash = password_hash($password, PASSWORD_DEFAULT);
        $sql = "INSERT INTO utenti (nome, email, password, ruolo) 
                VALUES (:nome, :email, :password, 'cliente')";
        $stmt = $this->db->prepare($sql);


        return $stmt->execute([
            'nome' => $nome,
            'email' => $email,
            'password' => $passwordHash,
        ]);
    }


    //funzione per login utente
    public function login(string $email, string $password): bool
    {
        $sql = "SELECT id, nome, email, password, ruolo FROM utenti WHERE email = :email LIMIT 1";
        $stmt = $this->db->prepare($sql);
        $stmt->execute(['email' => $email]);
        $utente = $stmt->fetch();

        if ($utente && password_verify($password, $utente['password'])) {
            if (session_status() === PHP_SESSION_NONE) {
                session_start();
            }
            $_SESSION['utente_id'] = $utente['id'];
            $_SESSION['utente_nome'] = $utente['nome'];
            $_SESSION['utente_ruolo'] = $utente['ruolo'];
            return true;
        }
        return false;
    }

    //funzione per il logout
    public function logout(): void
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_start();
        }
        session_unset();
        session_destroy();
    }
}