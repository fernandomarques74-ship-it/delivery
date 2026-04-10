<?php
require_once(__DIR__ . "/../../conexao.php");
$tabela = 'vendas';
$data_hoje = date('Y-m-d');

// Filter for statuses relevant to the "esteira"
$status_esteira = "'Iniciado', 'Preparando', 'Entrega'";

// Query to fetch orders for the esteira
$query = $pdo->query("SELECT * FROM $tabela WHERE status IN ($status_esteira) ORDER BY data ASC, hora ASC");
$res = $query->fetchAll(PDO::FETCH_ASSOC);
$total_reg = @count($res);

/* 
// Contagem de pedidos prontos para entrega para o botão de rota
$pedidos_entrega = 0;
if ($total_reg > 0) {
    foreach ($res as $row) {
        if ($row['status'] == 'Entrega') $pedidos_entrega++;
    }
}

if ($pedidos_entrega > 0) {
    echo <<<HTML
    <div class="row mb-3" style="margin-bottom: 15px;">
        <div class="col-md-12">
            <button onclick="gerarRotaOtimizada()" class="btn btn-success btn-sm" style="border-radius: 20px; padding: 5px 15px;">
                <i class="fa fa-map-marker"></i> Gerar Rota para <b>{$pedidos_entrega}</b> Pedidos (Google Maps)
            </button>
        </div>
    </div>
HTML;
}
*/

if ($total_reg > 0) {
    echo <<<HTML
    <small>
    <table class="table table-hover" id="tabela_esteira">
    <thead> 
    <tr>
    <th style="width:20px"><input type="checkbox" id="seletor-todos"></th>
    <th>Pedido</th>    
    <th class="esc">Cliente</th>
    <th class="esc">Valor</th>
    <th class="esc">Hora</th>
    <th class="esc">Status</th>        
    <th>Ações</th>
    </tr> 
    </thead> 
    <tbody>    
HTML;

    for ($i = 0; $i < $total_reg; $i++) {
        foreach ($res[$i] as $key => $value) {}
        $id = $res[$i]['id'];    
        $cliente_id = $res[$i]['cliente'];
        $valor = $res[$i]['valor'];
        $hora = $res[$i]['hora'];
        $status = $res[$i]['status'];
        $pedido_num = $res[$i]['pedido']; // This is the 'pedido' field, e.g., 'IFD-123'
        $nome_cliente_ped = $res[$i]['nome_cliente'];
        $entrega_tipo = $res[$i]['entrega'];

        $valorF = number_format($valor, 2, ',', '.');

        // Determine client name
        $nome_cliente = $nome_cliente_ped; // Default to name from vendas table
        if (!empty($cliente_id)) {
            $query2 = $pdo->query("SELECT nome FROM clientes WHERE id = '$cliente_id'");
            $res2 = $query2->fetch(PDO::FETCH_ASSOC);
            if ($res2) {
                $nome_cliente = $res2['nome'];
            }
        }

        // Visual distinction for iFood orders
        $is_ifood_order = strpos($pedido_num, 'IFD-') === 0;
        $ifood_badge = '';
        $row_class = '';
        if ($is_ifood_order) {
            $ifood_badge = '<span class="badge bg-danger" style="background-color: #e40043 !important; margin-left: 5px;">iFood</span>'; // iFood red color
            $row_class = 'table-danger'; // Highlight row
        }

        echo <<<HTML
        <tr class="{$row_class}">
        <td><input type="checkbox" class="check-pedido" value="{$id}"></td>
        <td><b>{$pedido_num}</b> {$ifood_badge}</td>
        <td class="esc">{$nome_cliente}</td>
        <td class="esc">R$ {$valorF}</td>
        <td class="esc">{$hora}</td>
        <td class="esc">{$status}</td>
        <td>    
            <big><a href="#" onclick="mostrar('{$id}', '{$nome_cliente}', '{$valorF}', '{$hora}', '{$status}', '{$pedido_num}', '{$entrega_tipo}')" title="Ver Detalhes"><i class="fa fa-info-circle text-secondary"></i></a></big>
            
            <!-- Add actions relevant to esteira, e.g., change status -->
            <big><a href="#" onclick="mudarStatus('{$id}', 'Preparando')" title="Mover para Preparando"><i class="fa fa-cutlery text-warning"></i></a></big>
            <big><a href="#" onclick="mudarStatus('{$id}', 'Entrega')" title="Mover para Entrega"><i class="fa fa-motorcycle text-info"></i></a></big>
            <big><a href="#" onclick="mudarStatus('{$id}', 'Finalizado')" title="Finalizar Pedido"><i class="fa fa-check-square text-success"></i></a></big>
            <big><a href="#" onclick="mudarStatus('{$id}', 'Cancelado')" title="Cancelar Pedido"><i class="fa fa-times-circle text-danger"></i></a></big>
        </td>
        </tr>
HTML;
    }

    echo <<<HTML
    </tbody>
    </table>

    <div class="row mt-3" style="margin-top: 20px;">
        <div class="col-md-12">
            <button onclick="abrirModalDistribuir()" class="btn btn-primary btn-sm" style="border-radius: 20px; padding: 8px 20px;">
                <i class="fa fa-truck"></i> Enviar Selecionados para Motoboy (<span id="count-selecionados">0</span>)
            </button>
        </div>
    </div>

    <small><div align="center" id="mensagem-esteira"></div></small>
    </small>
HTML;

    // Modal para seleção do entregador
    ?>
    <div class="modal fade" id="modalDistribuir" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Despachar Pedidos</h4>
                    <button type="button" class="close" data-dismiss="modal" style="margin-top: -20px"><span>&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="form-group">
                        <label>Selecione o Entregador:</label>
                        <select class="form-control" id="motoboy_id">
                            <?php 
                            $q_motoboys = $pdo->query("SELECT * FROM usuarios WHERE nivel LIKE '%Entregador%' OR nivel LIKE '%Motoboy%' ORDER BY nome ASC");
                            $res_motoboys = $q_motoboys->fetchAll(PDO::FETCH_ASSOC);
                            foreach ($res_motoboys as $mb) {
                                echo "<option value='{$mb['id']}' data-phone='{$mb['telefone']}'>{$mb['nome']}</option>";
                            }
                            ?>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button onclick="confirmarDespacho()" class="btn btn-success">Confirmar e Enviar WhatsApp</button>
                </div>
            </div>
        </div>
    </div>
    <?php

} else {
    echo '<small>Nenhum pedido na esteira no momento.</small>';
}
?>

<script type="text/javascript">
    $(document).ready(function () {
        $('#tabela_esteira').DataTable({
            "ordering": false,
            "stateSave": true
        });
        $('#tabela_esteira_filter label input').focus();

        $('#seletor-todos').click(function() {
            $('.check-pedido').prop('checked', this.checked);
            atualizarContagem();
        });

        $(document).on('change', '.check-pedido', function() {
            atualizarContagem();
        });
    });

    function atualizarContagem() {
        $('#count-selecionados').text($('.check-pedido:checked').length);
    }

    function mostrar(id, cliente, valor, hora, status, pedido_num, entrega_tipo){
        // Implement modal or detailed view for order details
        alert('Detalhes do Pedido:\nID: ' + id + '\nNúmero: ' + pedido_num + '\nCliente: ' + cliente + '\nValor: R$ ' + valor + '\nHora: ' + hora + '\nStatus: ' + status + '\nEntrega: ' + entrega_tipo);
        // You would typically open a modal here with more details
    }

    function mudarStatus(id, novoStatus){
        if (confirm('Deseja realmente mudar o status do pedido ' + id + ' para ' + novoStatus + '?')) {
            $.ajax({
                url: 'paginas/vendas/mudar_status_pedido.php', // Assuming a new file for status change
                method: 'POST',
                data: {id: id, status: novoStatus},
                dataType: "text",
                success: function(mensagem){
                    if(mensagem.trim() === "Status alterado com sucesso!"){
                        alert(mensagem);
                        location.reload(); // Reload the page to reflect changes
                    } else {
                        alert(mensagem);
                    }
                },
                error: function(xhr, status, error) {
                    alert("Erro ao mudar status: " + xhr.responseText);
                }
            });
        }
    }

    function abrirModalDistribuir() {
        if($('.check-pedido:checked').length == 0) {
            alert('Selecione ao menos um pedido!');
            return;
        }
        $('#modalDistribuir').modal('show');
    }

    function confirmarDespacho() {
        var ids = [];
        $('.check-pedido:checked').each(function() { ids.push($(this).val()); });
        
        var motoboy_id = $('#motoboy_id').val();
        var motoboy_nome = $("#motoboy_id option:selected").text();
        var motoboy_fone = $("#motoboy_id option:selected").data('phone');

        if(confirm('Enviar ' + ids.length + ' pedidos para ' + motoboy_nome + '?')) {
            $.ajax({
                url: 'paginas/vendas/mudar_status_lote.php',
                method: 'POST',
                data: {ids: ids.join(','), entregador: motoboy_id, status: 'Entrega'},
                success: function(msg) {
                    if (msg.trim() !== "Sucesso") {
                        alert("Erro ao atualizar status: " + msg);
                        return;
                    }
                    // Buscar rota otimizada para esses pedidos
                    $.ajax({
                        url: 'paginas/vendas/gerar_rota_otimizada.php',
                        method: 'GET',
                        data: {ids: ids.join(',')},
                        dataType: 'json',
                        success: function(resp) {
                            if(resp.status === 'sucesso') {
                                var msg_wa = "*ROTA DE ENTREGA - " + (motoboy_nome || 'ENTREGADOR').toUpperCase() + "*\n\n";
                                msg_wa += "*GPS Otimizado:* " + resp.link_rota + "\n\n";
                                msg_wa += "*Entregas:*\n";
                                
                                $.each(resp.pedidos, function(i, p) {
                                    msg_wa += (i+1) + " - " + p.pedido + " (" + p.cliente + ")\n";
                                    msg_wa += "Link: " + p.endereco + "\n\n";
                                });

                                var fone = motoboy_fone.replace(/\D/g, '');
                                if(fone.length > 0 && fone.indexOf('55') !== 0) fone = '55' + fone;

                                var url_wa = 'https://api.whatsapp.com/send?phone=' + fone + '&text=' + encodeURIComponent(msg_wa);
                                
                                // Tenta abrir o WhatsApp. Se falhar por bloqueio de popup, avisa o usuário.
                                if(!window.open(url_wa, '_blank')){
                                    alert('A rota foi gerada, mas o seu navegador bloqueou a abertura do WhatsApp. Por favor, libere os popups para este site.');
                                }
                                window.location.reload();
                            } else {
                                alert('Erro retornado pelo Google: ' + (resp.erro || 'Verifique sua chave de API'));
                            }
                        },
                        error: function(xhr, status, error) {
                            console.error("AJAX Error:", status, error, xhr.responseText); // Loga a resposta completa do servidor
                            alert('Erro crítico na API de Rotas. Detalhes no console (F12 > Console ou Network > Response).');
                        }
                    });
                }
            });
        }
    }
</script>