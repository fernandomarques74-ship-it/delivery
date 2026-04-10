--- /dev/null
<?php

class RotaManager {
    private $pdo;
    private $apiKey;

    public function __construct($pdo, $apiKey) {
        $this->pdo = $pdo;
        $this->apiKey = $apiKey;
    }

    public function getOrGeocode($vendaId, $cliente, $endereco, $idIfood = null) {
        // 1. Tenta buscar no banco local (cache)
        try {
            $stmt = $this->pdo->prepare("SELECT * FROM pedidos_entrega WHERE endereco_completo = :addr LIMIT 1");
            $stmt->bindValue(':addr', $endereco);
            $stmt->execute();
            $registro = $stmt->fetch(PDO::FETCH_ASSOC);

            if ($registro && !empty($registro['latitude'])) {
                return $registro;
            }
        } catch (Exception $e) {
            // Tabela pedidos_entrega pode não existir ainda
        }

        // 2. Se não tem no banco, busca na Geocoding API do Google
        $url = "https://maps.googleapis.com/maps/api/geocode/json?address=" . urlencode($endereco) . "&key=" . $this->apiKey;

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1);
        curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
        $response = curl_exec($ch);
        curl_close($ch);

        $data = json_decode($response);

        if ($data && $data->status === 'OK') {
            $lat = $data->results[0]->geometry->location->lat;
            $lng = $data->results[0]->geometry->location->lng;
            $lastId = 0;

            // 3. Tenta salvar para futuras consultas
            try {
                $sql = "INSERT INTO pedidos_entrega (venda_id, id_ifood, cliente, endereco_completo, latitude, longitude, status) 
                        VALUES (:vid, :ifd, :cli, :addr, :lat, :lng, 'Pendente')
                        ON DUPLICATE KEY UPDATE latitude = :lat, longitude = :lng";
                
                $insert = $this->pdo->prepare($sql);
                $insert->bindValue(':vid', $vendaId);
                $insert->bindValue(':ifd', $idIfood);
                $insert->bindValue(':cli', $cliente);
                $insert->bindValue(':addr', $endereco);
                $insert->bindValue(':lat', $lat);
                $insert->bindValue(':lng', $lng);
                $insert->execute();
                $lastId = $this->pdo->lastInsertId();
            } catch (Exception $e) {
                // Ignora erro de inserção se a tabela não existir
            }

            return [
                'id' => $lastId,
                'latitude' => $lat,
                'longitude' => $lng,
                'endereco_completo' => $endereco
            ];
        }

        return null;
    }

    public function atualizarOrdem($id, $ordem) {
        $stmt = $this->pdo->prepare("UPDATE pedidos_entrega SET ordem_na_rota = :ordem, status = 'Rota' WHERE id = :id");
        $stmt->bindValue(':ordem', $ordem);
        $stmt->bindValue(':id', $id);
        $stmt->execute();
    }

    public function limparRotaAnterior($ids) {
        if (empty($ids)) return;
        $this->pdo->query("UPDATE pedidos_entrega SET ordem_na_rota = 0 WHERE venda_id IN ($ids)");
    }
}
