<?php

class Prodotto
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }


    //restituisce tutti i prodotti disponibili o filtrati per categoria
    public function getProdotti(?int $idCategoria = null): array
    {
        if ($idCategoria !== null) {
            $sql = "SELECT * 
                    FROM prodotti 
                    WHERE id_categoria = :id_categoria 
                    ORDER BY nome asc";
            $stmt = $this->db->prepare($sql);
            $stmt->execute(['id_categoria' => $idCategoria]);
        } else {
            $sql = "SELECT * 
                    FROM prodotti 
                    ORDER BY nome ASC";
            $stmt = $this->db->query($sql);
        }

        return $stmt->fetchAll();
    }

    //restituisce un singolo prodotti tramite id
    public function getById(int $id): ?array
    {
        $sql = "SELECT * 
                FROM prodotti 
                WHERE id = :id 
                LIMIT 1";
        $stmt = $this->db->prepare($sql);
        $stmt->execute(['id' => $id]);
        $prodotto = $stmt->fetch();

        return $prodotto ?: null;
    }

    //aggiorna prezzo e quantità a magazzino (admin)
    public function aggiornaPrezzoMagazzino(int $id, float $prezzo, int $quantita): bool
    {
        $sql = "UPDATE prodotti 
                SET prezzo = :prezzo, quantita_magazzino = :quantita 
                WHERE id = :id";
        $stmt = $this->db->prepare($sql);

        return $stmt->execute([
            'id' => $id,
            'prezzo' => $prezzo,
            'quantita' => $quantita,
        ]);
    }
}