-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Tempo de geração: 06/04/2026 às 16:21
-- Versão do servidor: 10.11.16-MariaDB-cll-lve
-- Versão do PHP: 8.4.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `agenci88_delivery`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `acessos`
--

CREATE TABLE `acessos` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `chave` varchar(35) NOT NULL,
  `grupo` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `acessos`
--

INSERT INTO `acessos` (`id`, `nome`, `chave`, `grupo`) VALUES
(1, 'Home', 'home', 0),
(2, 'Pedidos', 'pedidos', 0),
(3, 'Usuários', 'usuarios', 2),
(4, 'Funcionários', 'funcionarios', 2),
(5, 'Clientes', 'clientes', 2),
(6, 'Fornecedores', 'fornecedores', 2),
(7, 'Bairros / Locais', 'bairros', 3),
(8, 'Cargos', 'cargos', 3),
(9, 'Dias Fechado', 'dias', 3),
(10, 'Grupo Acessos', 'grupos', 3),
(11, 'Acessos', 'acessos', 3),
(12, 'Produtos', 'produtos', 4),
(13, 'Categorias', 'categorias', 4),
(14, 'Estoque', 'estoque', 4),
(15, 'Entradas', 'entradas', 4),
(16, 'Saídas', 'saidas', 4),
(17, 'Vendas', 'vendas', 5),
(18, 'Contas à Pagar', 'pagar', 5),
(19, 'Contas à Receber', 'receber', 5),
(20, 'Compras', 'compras', 5),
(21, 'Relatório Produtos', 'rel_produtos', 6),
(22, 'Relatório de Contas', 'rel_contas', 6),
(23, 'Relatório de Lucro', 'rel_lucro', 6),
(24, 'Relatório de Vendas', 'rel_vendas', 6),
(25, 'Configurações', 'configuracoes', 0),
(26, 'Banner Rotativo', 'banner_rotativo', 3),
(27, 'Mesas', 'mesas', 3),
(28, 'Pedidos Balcão', 'novo_pedido', 0),
(29, 'Cupom de Desconto', 'cupons', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `adicionais`
--

CREATE TABLE `adicionais` (
  `id` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `valor` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `adicionais`
--

INSERT INTO `adicionais` (`id`, `produto`, `nome`, `ativo`, `valor`) VALUES
(5, 4, 'Bacon', 'Sim', 6.00),
(6, 3, 'Nutela', 'Sim', 3.00),
(7, 3, 'Leite em Pó', 'Sim', 2.00),
(10, 1, 'Leite em Pó', 'Sim', 2.00),
(11, 1, 'Banana', 'Sim', 2.00),
(12, 16, 'Calabresa', 'Sim', 5.00),
(13, 16, 'Palmito', 'Sim', 3.00),
(14, 20, 'Bacon', 'Sim', 3.00),
(15, 20, 'Molho Especial', 'Sim', 2.00),
(16, 20, 'Cheddar', 'Sim', 4.00),
(17, 18, 'Cheddar', 'Sim', 5.00),
(18, 18, 'Bacon', 'Sim', 4.00),
(19, 19, 'Bacon', 'Sim', 4.00),
(20, 19, 'Cheddar', 'Sim', 4.00),
(22, 16, 'Borda Cheddar', 'Sim', 4.90),
(24, 14, 'Bacon', 'Sim', 5.00),
(25, 28, 'Bacon', 'Sim', 3.00),
(26, 28, 'Cheddar', 'Sim', 4.00),
(27, 28, 'Milho', 'Sim', 2.00),
(28, 28, 'Batata Grande', 'Sim', 3.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `adicionais_cat`
--

CREATE TABLE `adicionais_cat` (
  `id` int(11) NOT NULL,
  `categoria` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `valor` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `adicionais_cat`
--

INSERT INTO `adicionais_cat` (`id`, `categoria`, `nome`, `ativo`, `valor`) VALUES
(2, 1, 'Bacon', 'Sim', 4.00),
(3, 1, 'Catupiri', 'Sim', 3.00),
(5, 1, 'Cheddar', 'Sim', 5.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `bairros`
--

CREATE TABLE `bairros` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `valor` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `bairros`
--

INSERT INTO `bairros` (`id`, `nome`, `valor`) VALUES
(1, 'Santa Mônica', 3.00),
(2, 'São João Batista', 5.00),
(3, 'Santa Amélia', 5.00),
(4, 'Candelária', 4.50),
(5, 'Pampulha', 6.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `banner_rotativo`
--

CREATE TABLE `banner_rotativo` (
  `id` int(11) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `banner_rotativo`
--

INSERT INTO `banner_rotativo` (`id`, `foto`, `categoria`) VALUES
(5, '08-03-2024-16-09-09-11-04-2023-19-21-05-03.jpg', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `bordas`
--

CREATE TABLE `bordas` (
  `id` int(11) NOT NULL,
  `categoria` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `valor` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `bordas`
--

INSERT INTO `bordas` (`id`, `categoria`, `nome`, `ativo`, `valor`) VALUES
(1, 1, 'Borda Cheddar', 'Sim', 5.00),
(2, 1, 'Borda Catupiri', 'Sim', 4.00),
(3, 1, 'Borda Cream Chese', 'Sim', 5.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cargos`
--

CREATE TABLE `cargos` (
  `id` int(11) NOT NULL,
  `nome` varchar(35) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `cargos`
--

INSERT INTO `cargos` (`id`, `nome`) VALUES
(3, 'Administrador'),
(4, 'Gerente'),
(5, 'Recepcionista'),
(6, 'Atendente'),
(7, 'Entregador');

-- --------------------------------------------------------

--
-- Estrutura para tabela `carrinho`
--

CREATE TABLE `carrinho` (
  `id` int(11) NOT NULL,
  `sessao` varchar(35) NOT NULL,
  `cliente` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `total_item` decimal(8,2) NOT NULL,
  `obs` varchar(255) DEFAULT NULL,
  `pedido` int(11) NOT NULL,
  `data` date DEFAULT NULL,
  `id_sabor` int(11) NOT NULL,
  `categoria` int(11) NOT NULL,
  `item` int(11) NOT NULL,
  `variacao` int(11) NOT NULL,
  `mesa` varchar(25) DEFAULT NULL,
  `nome_cliente` varchar(50) DEFAULT NULL,
  `nome_produto` varchar(100) DEFAULT NULL,
  `sabores` int(11) DEFAULT NULL,
  `borda` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `descricao` varchar(255) DEFAULT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `cor` varchar(30) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `url` varchar(100) NOT NULL,
  `mais_sabores` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`, `descricao`, `foto`, `cor`, `ativo`, `url`, `mais_sabores`) VALUES
(4, 'Bebidas', 'Ah, Portal Pub, o lugar onde as bebidas são mais interessantes do que qualquer dimensão paralela! Aqui você vai encontrar uma seleção de bebidas que vão explodir sua mente, cara! ', '27-03-2024-11-30-27-Bebidas.jpg', 'azul-escuro', 'Sim', 'bebidas', 'Não'),
(14, 'Salgados', 'Poxa, cara, então olha só, esses salgados do Portal Pub são tipo uma aventura pro seu estômago, saca? Tipo, você dá uma mordida e já tá viajando pra um lugar onde o sabor é rei, ', '29-03-2024-14-21-37-07-03-2024-20-55-10-Salgados.jpg', 'rosa', 'Sim', 'salgados', 'Não'),
(15, 'Doces', 'Oh, olha só, Portal Pub, né? Essa categoria dos doces é tipo, uma viagem interdimensional direto para o paraíso do açúcar, meu chapa!', '29-03-2024-14-18-53-26-03-2024-14-47-47-coxinha-doce.png', 'verde', 'Sim', 'doces', 'Não'),
(16, 'Porções', 'Ah, cara, então, olha só essas porções do Portal Pub, tipo, elas são tipo um sonho que tá rolando, sabe? Tipo, você pede e BAM! Elas aparecem na sua porta, prontinhas pra te deixar felizão!', '29-03-2024-14-20-47-26-03-2024-14-55-42-porcoes-individuais-bar.jpg', 'amarelo', 'Sim', 'porcoes', 'Não'),
(17, 'Lanches', 'Ah, caramba, Morty, tá vendo só esse aqui? É tipo um universo de sabor compactado num só lanche!', '01-04-2024-09-54-06-Lanche.jpg', 'roxo', 'Sim', 'lanches', 'Não'),
(18, 'Panquecas', 'Pizza, Queijo, Carne e Frango com Requeijão.', '01-04-2024-10-15-15-Panquecas.jpg', 'verde-escuro', 'Sim', 'panquecas', 'Sim'),
(19, 'Espetinhos', 'Ah, cara, tá ligado nesses espetinhos de carne? Tipo, são pedaços suculentos de carne espetados em palitos, prontos pra serem devorados com um sabor que vai explodir na sua boca, tipo \"Wubba Lubba Dub Dub\" de tão bom!', '03-04-2024-08-11-30-Espetinhos-carne.jpg', 'laranja', 'Sim', 'espetinhos', 'Não'),
(20, 'promoção ', 'promoção', 'sem-foto.jpg', 'vermelho', 'Sim', 'promocao', 'Sim');

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `rua` varchar(35) NOT NULL,
  `numero` varchar(10) NOT NULL,
  `bairro` varchar(50) NOT NULL,
  `complemento` varchar(50) DEFAULT NULL,
  `data` date NOT NULL,
  `cep` varchar(20) DEFAULT NULL,
  `cidade` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `telefone`, `rua`, `numero`, `bairro`, `complemento`, `data`, `cep`, `cidade`) VALUES
(5, 'Fernando Marques ', '(41) 98451-1598', 'Rua Dilson Luiz', '660', 'Tatuquara', '', '2024-04-03', '81940-200', 'Curitiba'),
(6, 'Mauro Rocha', '(41) 99591-7243', 'Rua Dilson Luiz', '660', 'Tatuquara', '', '2024-04-03', '81940-200', 'Curitiba'),
(7, 'Leonardo ', '(41) 99804-9573', '', '', '', '', '2024-04-05', '', '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `config`
--

CREATE TABLE `config` (
  `id` int(11) NOT NULL,
  `nome_sistema` varchar(50) NOT NULL,
  `email_sistema` varchar(50) NOT NULL,
  `telefone_sistema` varchar(20) NOT NULL,
  `telefone_fixo` varchar(20) DEFAULT NULL,
  `endereco_sistema` varchar(255) DEFAULT NULL,
  `instagram_sistema` varchar(100) DEFAULT NULL,
  `tipo_rel` varchar(10) NOT NULL,
  `tipo_miniatura` varchar(10) NOT NULL,
  `status_whatsapp` varchar(5) NOT NULL,
  `previsao_entrega` int(11) NOT NULL,
  `horario_abertura` time NOT NULL,
  `horario_fechamento` time NOT NULL,
  `texto_fechamento_horario` varchar(255) DEFAULT NULL,
  `status_estabelecimento` varchar(20) NOT NULL,
  `texto_fechamento` varchar(255) DEFAULT NULL,
  `logo_sistema` varchar(100) NOT NULL,
  `favicon_sistema` varchar(100) NOT NULL,
  `logo_rel` varchar(100) NOT NULL,
  `tempo_atualizar` int(11) NOT NULL,
  `tipo_chave` varchar(35) DEFAULT NULL,
  `chave_pix` varchar(100) DEFAULT NULL,
  `cnpj` varchar(25) DEFAULT NULL,
  `dias_apagar` int(11) NOT NULL,
  `impressao_automatica` varchar(5) NOT NULL,
  `fonte_comprovante` int(11) NOT NULL,
  `banner_rotativo` varchar(5) NOT NULL,
  `token` varchar(50) DEFAULT NULL,
  `instancia` varchar(50) DEFAULT NULL,
  `ativo` varchar(5) DEFAULT NULL,
  `pedido_minimo` decimal(8,2) DEFAULT NULL,
  `mostrar_aberto` varchar(5) DEFAULT NULL,
  `entrega_distancia` varchar(5) DEFAULT NULL,
  `chave_api_maps` varchar(255) DEFAULT NULL,
  `latitude_rest` varchar(100) DEFAULT NULL,
  `longitude_rest` varchar(100) DEFAULT NULL,
  `distancia_entrega_km` int(11) DEFAULT NULL,
  `valor_km` int(11) DEFAULT NULL,
  `mais_sabores` varchar(25) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `config`
--

INSERT INTO `config` (`id`, `nome_sistema`, `email_sistema`, `telefone_sistema`, `telefone_fixo`, `endereco_sistema`, `instagram_sistema`, `tipo_rel`, `tipo_miniatura`, `status_whatsapp`, `previsao_entrega`, `horario_abertura`, `horario_fechamento`, `texto_fechamento_horario`, `status_estabelecimento`, `texto_fechamento`, `logo_sistema`, `favicon_sistema`, `logo_rel`, `tempo_atualizar`, `tipo_chave`, `chave_pix`, `cnpj`, `dias_apagar`, `impressao_automatica`, `fonte_comprovante`, `banner_rotativo`, `token`, `instancia`, `ativo`, `pedido_minimo`, `mostrar_aberto`, `entrega_distancia`, `chave_api_maps`, `latitude_rest`, `longitude_rest`, `distancia_entrega_km`, `valor_km`, `mais_sabores`) VALUES
(1, 'Portal Pub Delivery', 'portalpubdelivery@gmail.com', '(41) 98451-1598', '', 'Rua Londrina, 1017 - Sitio Cercado', 'https://www.instagram.com/portalpubdelivey/', 'PDF', 'Foto', 'Api', 50, '13:01:00', '23:59:00', 'Estamos Fechados, funcionamos das 18:00 ás 00:00', 'Aberto', 'INAUGURAÇÃO 03/04/2024', '08-03-2024-16-11-50-7.png', '28-03-2024-16-26-04-Morty-heineken.png', '08-03-2024-16-11-50-7.jpg', 30, 'CNPJ', '18.314.555/5558-05', '18.314.555/5558-05', 30, 'Site', 11, 'Sim', 'ad935561-8c2c-4b7b-aaa0-8f97bc98f6c7', 'yek2AS8FuvbWKrsfe3Qs7PN6djNcu70Fmm2vDdJVui9Pf0BjpH', 'Sim', 20.00, 'Sim', 'Sim', 'AIzaSyCjS8FIK4ccHcA7wpY9Mjv0HZ7tQs9hcqg', '-25.53934001059345', '-49.28464144233025', 10, 2, 'Média');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cupons`
--

CREATE TABLE `cupons` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `data` date DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `valor_minimo` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `cupons`
--

INSERT INTO `cupons` (`id`, `codigo`, `valor`, `data`, `quantidade`, `valor_minimo`) VALUES
(4, '20', 20.00, NULL, NULL, NULL),
(5, '25', 25.00, NULL, NULL, NULL),
(6, '30', 30.00, NULL, NULL, NULL),
(8, '3', 3.00, '2024-06-14', 28, 0.00),
(9, '5', 5.00, '0000-00-00', 8, NULL),
(10, '8', 8.00, '2023-06-13', 0, NULL),
(11, '1', 1.00, '2023-06-12', 0, NULL),
(12, '7', 7.00, '2023-06-15', 8, 30.00),
(13, '008', 8.00, '2023-06-17', 10, 30.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `dias`
--

CREATE TABLE `dias` (
  `id` int(11) NOT NULL,
  `dia` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `entradas`
--

CREATE TABLE `entradas` (
  `id` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `motivo` varchar(50) NOT NULL,
  `usuario` int(11) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `entradas`
--

INSERT INTO `entradas` (`id`, `produto`, `quantidade`, `motivo`, `usuario`, `data`) VALUES
(1, 34, 1000, 'Entrada', 1, '2024-03-07'),
(2, 33, 10000, 'Entrada', 1, '2024-03-07'),
(3, 35, 10000, 'entrada', 1, '2024-03-19'),
(4, 36, 1000, 'entrada', 1, '2024-03-19'),
(5, 36, 9000, 'entrada', 1, '2024-03-19'),
(6, 37, 10000, 'entrada', 1, '2024-03-19'),
(7, 38, 10000, 'entrada', 1, '2024-03-19'),
(8, 39, 10000, 'entrada', 1, '2024-03-19'),
(9, 40, 10000, 'entrada', 1, '2024-03-26'),
(10, 41, 10000, 'entrada', 1, '2024-03-26'),
(11, 7, 50, 'entrada', 1, '2024-03-28'),
(12, 42, 50, 'entrada', 1, '2024-03-28'),
(13, 6, 50, 'Entrada', 1, '2024-04-01'),
(14, 43, 50, 'Entrada', 1, '2024-04-01'),
(15, 44, 50, 'Entrada', 1, '2024-04-01'),
(16, 45, 50, 'Entrada', 1, '2024-04-01'),
(17, 46, 50, 'Entrada', 1, '2024-04-01'),
(18, 47, 50, 'Entrada', 1, '2024-04-01'),
(19, 48, 50, 'Entrada', 1, '2024-04-01'),
(20, 49, 50, 'Entrada', 1, '2024-04-01'),
(21, 50, 50, 'Entrada', 1, '2024-04-01'),
(22, 51, 50, 'Entrada', 1, '2024-04-01'),
(23, 52, 50, 'Entrada', 1, '2024-04-01'),
(24, 53, 50, 'Entrada', 1, '2024-04-01'),
(25, 54, 50, 'Entrada', 1, '2024-04-01'),
(26, 55, 50, 'Entrada', 1, '2024-04-01'),
(27, 56, 50, 'Entrada', 1, '2024-04-01'),
(28, 57, 50, 'Entrada', 1, '2024-04-01'),
(29, 58, 50, 'Entrada', 1, '2024-04-01'),
(30, 59, 50, 'Entrada', 1, '2024-04-01'),
(31, 60, 50, 'Entrada', 1, '2024-04-01'),
(32, 61, 50, 'Entrada', 1, '2024-04-01'),
(33, 62, 50, 'Entrada', 1, '2024-04-01'),
(34, 63, 50, 'Entrada', 1, '2024-04-01'),
(35, 64, 50, 'Reposição', 1, '2024-04-01'),
(36, 65, 50, 'Reposição', 1, '2024-04-01'),
(37, 66, 50, 'Entrada', 1, '2024-04-01'),
(38, 67, 50, 'Entrada', 1, '2024-04-01'),
(39, 68, 50, 'Entrada', 1, '2024-04-01'),
(40, 69, 50, 'Entrada', 1, '2024-04-02'),
(41, 70, 50, 'Entrada', 1, '2024-04-02'),
(42, 71, 50, 'Entrada', 1, '2024-04-02'),
(43, 72, 50, 'Entrada', 1, '2024-04-02'),
(44, 70, 2, 'entrrada', 1, '2024-04-02'),
(45, 73, 50, 'Entrada', 1, '2024-04-03'),
(46, 74, 50, 'Entrada', 1, '2024-04-03'),
(47, 75, 50, 'Entrada', 1, '2024-04-03'),
(48, 76, 50, 'Entrada', 1, '2024-04-03'),
(49, 77, 50, 'Entrada', 1, '2024-04-03'),
(50, 78, 50, 'Entrada', 1, '2024-04-03'),
(51, 79, 50, 'Entrada', 1, '2024-04-03'),
(52, 80, 50, 'Entrada', 1, '2024-04-03'),
(53, 81, 50, 'Entrada', 1, '2024-04-03'),
(54, 82, 50, 'Entrada', 1, '2024-04-03'),
(55, 83, 10, 'entrada', 6, '2024-04-03'),
(56, 84, 30, '...', 6, '2024-04-05'),
(57, 84, 30, '...', 6, '2024-04-05'),
(58, 84, 30, 'kkk', 6, '2024-04-05'),
(59, 84, 50, 'entrada', 1, '2024-04-05'),
(60, 85, 50, 'kkk', 6, '2024-04-06'),
(61, 86, 50, 'kkk', 6, '2024-04-10'),
(62, 88, 50, 'kkk', 6, '2024-04-19'),
(63, 88, 55, 'kkk', 6, '2024-04-19'),
(64, 89, 55, 'kkk', 6, '2024-04-19');

-- --------------------------------------------------------

--
-- Estrutura para tabela `fornecedores`
--

CREATE TABLE `fornecedores` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `endereco` varchar(100) DEFAULT NULL,
  `data` date NOT NULL,
  `tipo_chave` varchar(30) DEFAULT NULL,
  `chave_pix` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `grupo_acessos`
--

CREATE TABLE `grupo_acessos` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `grupo_acessos`
--

INSERT INTO `grupo_acessos` (`id`, `nome`) VALUES
(2, 'Pessoas'),
(3, 'Cadastros'),
(4, 'Produtos'),
(5, 'Financeiro'),
(6, 'Relatórios');

-- --------------------------------------------------------

--
-- Estrutura para tabela `guarnicoes`
--

CREATE TABLE `guarnicoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `produto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `guarnicoes`
--

INSERT INTO `guarnicoes` (`id`, `nome`, `ativo`, `produto`) VALUES
(1, 'Leite em Pó', 'Sim', 3),
(2, 'Chocobol', 'Sim', 3),
(3, 'Bombom', 'Sim', 3),
(4, 'Morango', 'Sim', 3),
(5, 'Banana', 'Sim', 3),
(6, 'Manga', 'Sim', 3),
(7, 'Confete', 'Sim', 3),
(11, 'Leite em Pó', 'Sim', 1),
(12, 'Banana', 'Sim', 1),
(13, 'Manga', 'Sim', 1),
(14, 'Nutela', 'Sim', 1),
(15, 'Chocobol', 'Sim', 1),
(16, 'Morango', 'Sim', 1),
(17, 'Chocobol', 'Sim', 25),
(18, 'Bombom', 'Sim', 25),
(19, 'Catupiri', 'Sim', 17),
(20, 'Borda Cheddar', 'Sim', 17),
(21, 'Presunto', 'Sim', 17),
(22, 'Leite em Pó', 'Sim', 24),
(23, 'Nutela', 'Sim', 24),
(24, 'Chocobol', 'Sim', 24),
(25, 'Confete', 'Sim', 24),
(26, 'fdfdsf', 'Sim', 32);

-- --------------------------------------------------------

--
-- Estrutura para tabela `ingredientes`
--

CREATE TABLE `ingredientes` (
  `id` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `ativo` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `ingredientes`
--

INSERT INTO `ingredientes` (`id`, `produto`, `nome`, `ativo`) VALUES
(6, 4, 'Tomate', 'Sim'),
(7, 4, 'Cebola', 'Sim'),
(8, 4, 'Molho Especial', 'Sim'),
(9, 3, 'Creme de Acaí', 'Sim'),
(10, 3, 'Leite em Pó', 'Sim'),
(11, 1, 'Crocante', 'Sim'),
(12, 1, 'Leite em Pó', 'Sim'),
(13, 16, 'Cebola', 'Sim'),
(14, 16, 'Borda Cheddar', 'Sim'),
(15, 16, 'Calabresa', 'Sim'),
(16, 16, 'Palmito', 'Sim'),
(17, 20, 'Cebola', 'Sim'),
(18, 20, 'Alface', 'Sim'),
(19, 20, 'Tomate', 'Sim'),
(20, 20, 'Cheddar', 'Sim'),
(21, 20, 'Molho Especial', 'Sim'),
(22, 18, 'Cheddar', 'Sim'),
(23, 18, 'Bacon', 'Sim'),
(24, 18, 'Cebola', 'Sim'),
(25, 18, 'Alface', 'Sim'),
(26, 19, 'Cebola', 'Sim'),
(27, 19, 'Alface', 'Sim'),
(28, 19, 'Cheddar', 'Sim'),
(29, 19, 'Bacon', 'Sim'),
(31, 17, 'Cebola', 'Sim'),
(32, 28, 'Cebola', 'Sim'),
(33, 28, 'Picles', 'Sim'),
(34, 28, 'Alface', 'Sim'),
(35, 32, 'fdfsd', 'Sim');

-- --------------------------------------------------------

--
-- Estrutura para tabela `mesas`
--

CREATE TABLE `mesas` (
  `id` int(11) NOT NULL,
  `nome` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `mesas`
--

INSERT INTO `mesas` (`id`, `nome`) VALUES
(1, '01'),
(2, '02'),
(3, '03'),
(4, '04'),
(5, '05'),
(6, '06');

-- --------------------------------------------------------

--
-- Estrutura para tabela `pagar`
--

CREATE TABLE `pagar` (
  `id` int(11) NOT NULL,
  `descricao` varchar(50) DEFAULT NULL,
  `tipo` varchar(30) NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `data_lanc` date NOT NULL,
  `data_venc` date NOT NULL,
  `data_pgto` date NOT NULL,
  `usuario_lanc` int(11) NOT NULL,
  `usuario_baixa` int(11) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `pessoa` int(11) NOT NULL,
  `pago` varchar(5) NOT NULL,
  `produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `funcionario` int(11) NOT NULL,
  `cliente` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `descricao` varchar(1000) DEFAULT NULL,
  `categoria` int(11) NOT NULL,
  `valor_compra` decimal(8,2) NOT NULL,
  `valor_venda` decimal(8,2) NOT NULL,
  `estoque` int(11) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `nivel_estoque` int(11) NOT NULL,
  `tem_estoque` varchar(5) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `url` varchar(100) NOT NULL,
  `guarnicoes` int(11) DEFAULT NULL,
  `promocao` varchar(5) DEFAULT NULL,
  `combo` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `descricao`, `categoria`, `valor_compra`, `valor_venda`, `estoque`, `foto`, `nivel_estoque`, `tem_estoque`, `ativo`, `url`, `guarnicoes`, `promocao`, `combo`) VALUES
(6, 'Água Mineral 510 ML', 'Água Garrafa 510 ML', 4, 0.00, 3.00, 50, '10-07-2022-10-59-20-AGUA.jpg', 15, 'Sim', 'Sim', 'agua-mineral-510-ml', 0, '', ''),
(7, 'Coca Cola Lata 350 ML', 'Lata 350 ML', 4, 0.00, 4.50, 60, '10-07-2022-10-58-50-COCACOLA.jpg', 0, 'Sim', 'Sim', 'coca-cola-lata-350-ml', 0, '', ''),
(27, 'Enérgetico Red Bull', 'Red Bull 476 ML', 4, 0.00, 9.00, 20, '05-09-2022-14-29-17-red.jpg', 5, 'Sim', 'Sim', 'energetico-red-bull', 0, '', ''),
(35, 'Coxinha ', '25 unidades', 14, 0.00, 19.90, 10001, '19-03-2024-19-17-23-coxinha.jpg', 0, 'Sim', 'Sim', 'coxinha', 0, 'Não', 'Não'),
(36, 'Bolinhas de Queijo ', '25 unidades', 14, 0.00, 19.90, 10000, '19-03-2024-19-38-57-bolinhas-de-quijo.jpg', 0, 'Sim', 'Sim', 'bolinhas-de-queijo', 0, 'Não', 'Não'),
(37, 'Kibe ', '25 unidades', 14, 0.00, 19.90, 10000, '19-03-2024-19-46-20-kibe.jpeg', 0, 'Sim', 'Sim', 'kibe', 0, 'Não', 'Não'),
(38, 'Enroladinho de Vina', '25 unidades', 14, 0.00, 19.90, 9999, '19-03-2024-20-07-06-enroladinho-de-vina.jpg', 0, 'Sim', 'Sim', 'enroladinho-de-vina', 0, 'Não', 'Não'),
(39, 'Travesseiro de Carne', '25 unidades', 14, 0.00, 19.90, 10000, '19-03-2024-20-19-27-Travessiro-de-Carne.png', 0, 'Sim', 'Sim', 'travesseiro-de-carne', 0, 'Não', 'Não'),
(40, 'Mini Churros', '25 unidades', 15, 0.00, 19.90, 10000, '26-03-2024-15-02-08-mini-churros.png', 0, 'Sim', 'Sim', 'mini-churros', 0, 'Não', 'Não'),
(41, 'Coxinhas Doce (Romeu e Julieta)', '25 unidades ', 15, 0.00, 19.90, 10000, '26-03-2024-15-16-43-Coxinha-Romeu-e-Julieta.jpg', 0, 'Sim', 'Sim', 'coxinhas-doce-(romeu-e-julieta)', 0, 'Não', 'Não'),
(42, 'Energético Monster 473 ml', 'Lata 473 ml', 4, 0.00, 9.00, 51, '03-04-2024-07-52-32-Energetico-monster.jpg', 0, 'Sim', 'Sim', 'energetico-monster-473-ml', 0, 'Não', 'Não'),
(43, 'Água Mineral com Gas 510 ml', 'Água Mineral com Gas 510 ml', 4, 0.00, 3.00, 50, '01-04-2024-08-25-00-Agua-mineral-com-gas.jpg', 15, 'Sim', 'Sim', 'agua-mineral-com-gas-510-ml', 0, 'Não', 'Não'),
(44, 'Coca Cola Zero Lata 350 Ml', 'Coca Cola Zero Lata 350 Ml', 4, 0.00, 4.50, 51, '01-04-2024-08-27-31-coca-cola-sero.jpg', 15, 'Sim', 'Sim', 'coca-cola-zero-lata-350-ml', 0, 'Não', 'Não'),
(45, 'Pepsi Lata 350 Ml', 'Pepsi Lata 350 Ml', 4, 0.00, 4.50, 50, '01-04-2024-08-30-43-Pepsi-lata-350-ml.jpg', 15, 'Sim', 'Sim', 'pepsi-lata-350-ml', 0, 'Não', 'Não'),
(46, 'Guaraná Lata 350 Ml', 'Guaraná Lata 350 Ml', 4, 0.00, 4.50, 49, '01-04-2024-08-33-14-Guarana-Antartica-lata-350ml.jpg', 15, 'Sim', 'Sim', 'guarana-lata-350-ml', 0, 'Não', 'Não'),
(47, 'Coca Cola 2 lt', 'Coca Cola 2 lt', 4, 0.00, 12.50, 49, '01-04-2024-08-34-58-Coca-cola-2lt.jpg', 15, 'Sim', 'Sim', 'coca-cola-2-lt', 0, 'Não', 'Não'),
(48, 'Gasosa Cini 2 lt', 'Gasosa Cini 2 lt', 4, 0.00, 8.00, 50, '01-04-2024-08-36-48-Gasosa-Cini-2lt.jpg', 0, 'Sim', 'Sim', 'gasosa-cini-2-lt', 0, 'Não', 'Não'),
(49, 'Fanta Uva 2 lt', 'Fanta Uva 2 lt', 4, 0.00, 10.50, 50, '03-04-2024-08-35-41-Fanta-Uva.jpg', 15, 'Sim', 'Sim', 'fanta-uva-2-lt', 0, 'Não', 'Não'),
(50, 'Fanta Laranja 2 lt', 'Fanta Laranja 2 lt', 4, 0.00, 10.50, 50, '01-04-2024-08-44-29-Fanta-Laranja.jpg', 0, 'Sim', 'Sim', 'fanta-laranja-2-lt', 0, 'Não', 'Não'),
(51, 'Sprite 2 lt', 'Sprite 2 lt', 4, 0.00, 10.50, 50, '01-04-2024-08-47-17-Sprite-2lt.jpg', 0, 'Sim', 'Sim', 'sprite-2-lt', 0, 'Não', 'Não'),
(52, 'Coca Cola Zero 2 lt', 'Coca Cola Zero 2 lt', 4, 0.00, 12.50, 50, '01-04-2024-08-53-17-coca-caola-zero-2lt.jpg', 0, 'Sim', 'Sim', 'coca-cola-zero-2-lt', 0, 'Não', 'Não'),
(53, 'Cerveja Brahma Lata 350 ml', 'Cerveja Brahma Lata 350 ml', 4, 0.00, 4.50, 50, '01-04-2024-08-56-07-cerveja-lata-bhrama.jpg', 0, 'Sim', 'Sim', 'cerveja-brahma-lata-350-ml', 0, 'Não', 'Não'),
(54, 'Cerveja Amstel Lata 350 ml', 'Cerveja Amstel Lata 350 ml', 4, 0.00, 4.50, 50, '01-04-2024-08-57-57-Cerveja-Amstel-Lata-350ml.jpg', 0, 'Sim', 'Sim', 'cerveja-amstel-lata-350-ml', 0, 'Não', 'Não'),
(55, 'Churrasquinho', 'Pão de brioche c/ churrasquinho de carne com vinagrete e queijo mussarela, acompanha batata fritas.', 17, 0.00, 22.00, 49, '01-04-2024-09-16-14-Churrasquinho-no-Pao.jpg', 0, 'Sim', 'Sim', 'churrasquinho', 0, 'Não', 'Não'),
(56, 'Choripan Tradicional ', 'Pão de brioche c/ linguiça, queijo mussarela e molho chimichurri', 17, 0.00, 18.00, 49, '01-04-2024-09-21-27-Choripan-tradicional.jpg', 0, 'Sim', 'Sim', 'choripan-tradicional', 0, 'Não', 'Não'),
(57, 'Choripan no Pão de Alho', 'Pão de alho, linguiça de pernil c/ vinagrete, queijo mussarela e molho chimichurri.', 17, 0.00, 22.00, 50, '01-04-2024-09-24-08-Choripan-no-pao-de-alho.jpg', 0, 'Sim', 'Sim', 'choripan-no-pao-de-alho', 0, 'Não', 'Não'),
(58, 'Churrasquinho no Pão de Alho', 'Churrasquinho de carne c/ vinagrete, queijo mussarela e molho chimichurri.', 17, 0.00, 26.00, 49, '01-04-2024-09-57-17-CHURRASQUINHO-NO-PÃO-DE-ALHO.jpg', 0, 'Sim', 'Sim', 'churrasquinho-no-pao-de-alho', 0, 'Não', 'Não'),
(59, 'Chrrasquinho no Prato', '02 espetinhos, arroz, salada e batata fritas.', 17, 0.00, 23.00, 54, '01-04-2024-10-02-09-churrasquinho-no-prato.jpg', 0, 'Sim', 'Sim', 'chrrasquinho-no-prato', 0, 'Não', 'Não'),
(61, 'Panquecas', 'Pizza, Queijo, Carne e Frango com Requeijão.', 18, 0.00, 10.00, 48, '01-04-2024-10-16-00-Panquecas.jpg', 0, 'Sim', 'Sim', 'panquecas', 0, 'Não', 'Não'),
(62, 'Panqueca Com Salada', 'Panqueca com salada', 18, 0.00, 22.00, 50, '01-04-2024-10-29-18-Panqueca-com-salada.jpg', 0, 'Sim', 'Sim', 'panqueca-com-salada', 0, 'Não', 'Não'),
(64, 'Panqueca Chocolate Preto', 'Deliciosa pnqueca de chocolate preto', 15, 0.00, 12.00, 50, '01-04-2024-10-53-50-Panquecas-Chocolete-preto.jpg', 0, 'Sim', 'Sim', 'panqueca-chocolate-preto', 0, 'Não', 'Não'),
(65, 'Panqueca Chocolate Branco', 'Deliciosa pnqueca de chocolate branco', 15, 0.00, 12.00, 50, '01-04-2024-10-56-15-Panquecas-Chocolete-Branco.jpg', 0, 'Sim', 'Sim', 'panqueca-chocolate-branco', 0, 'Não', 'Não'),
(66, 'Fango a Passarinho 500 gr', 'Nossa porção de frango à passarinho é um petisco irresistível que conquista paladares com sua crocância e sabor único. Feito com pedaços suculentos de frango marinados em temperos especiais e fritos até ficarem dourados e crocantes, este prato é perfeito para compartilhar com amigos e familiares.', 16, 0.00, 26.00, 50, '01-04-2024-11-04-53-porcao-frango-a-passarinho-portal-pub-delivery.jpg', 0, 'Sim', 'Sim', 'fango-a-passarinho-500-gr', 0, 'Não', 'Não'),
(68, 'Frango Crispy de Peito', 'Saboreie uma porção de Frango Crispy - Peito e descubra a perfeição crocante em cada pedaço. O peito de frango é cuidadosamente preparado com uma crosta crocante e temperada, que garante uma textura irresistível e um sabor delicioso em cada mordida.', 16, 0.00, 34.00, 50, '01-04-2024-11-10-50-Frango-Crispy-peito.jpg', 0, 'Sim', 'Sim', 'frango-crispy-de-peito', 0, 'Não', 'Não'),
(69, 'Bolinho de Mandioca com Carne Seca 400 gr', 'Desfrute de uma porção generosa de bolinhos de mandioca recheados com carne seca, uma combinação de sabores tradicionais e irresistíveis. Cada mordida revela a maciez da mandioca e o sabor marcante da carne seca, proporcionando uma experiência gastronômica única e deliciosa. ', 16, 0.00, 22.00, 50, '02-04-2024-10-55-15-Bolinho-mandioca-carne-seca.jpg', 0, 'Sim', 'Sim', 'bolinho-de-mandioca-com-carne-seca-400-gr', 0, 'Não', 'Não'),
(70, 'Bolinho de Mandioca com Queijo 400 gr', 'Delicie-se com a irresistível porção de bolinho de mandioca com queijo, uma explosão de sabores que vai encantar o seu paladar. Feitos com mandioca fresca e queijo derretido no ponto certo, esses bolinhos são crocantes por fora e macios por dentro, proporcionando uma experiência gastronômica única a cada mordida.', 16, 0.00, 22.00, 52, '02-04-2024-10-58-29-Bolinho-mandioca-queijo.jpg', 0, 'Sim', 'Sim', 'bolinho-de-mandioca-com-queijo-400-gr', 0, 'Não', 'Não'),
(71, 'Porção Batata Frita 400 gr', 'Desfrute de uma porção generosa de batatas fritas crocantes, um clássico irresistível que vai satisfazer todos os seus desejos. ', 16, 0.00, 16.00, 50, '02-04-2024-11-02-15-Porção-batata-frita.jpg', 0, 'Sim', 'Sim', 'porcao-batata-frita-400-gr', 0, 'Não', 'Não'),
(72, 'Porção Calabresa Acebolada 400 gr', 'Delicie-se com uma porção suculenta de calabresa acebolada, uma explosão de sabores que vai aguçar seus sentidos. Preparada com fatias generosas de calabresa defumada e cebolas frescas, essa iguaria é cuidadosamente temperada e refogada até atingir o ponto perfeito de sabor e maciez. ', 16, 0.00, 12.00, 50, '02-04-2024-11-11-30-porção-calabresa-acebolada.jpg', 0, 'Sim', 'Sim', 'porcao-calabresa-acebolada-400-gr', 0, 'Não', 'Não'),
(73, 'Anéis de Cebola 400 gr', 'Uma generosa porção de anéis de cebola crocantes e dourados, perfeitamente temperados e fritos até a perfeição.', 16, 0.00, 20.00, 50, '03-04-2024-07-59-38-Porção-Aneis-de-cebola.jpg', 0, 'Sim', 'Sim', 'aneis-de-cebola-400-gr', 0, 'Não', 'Não'),
(74, 'Batata Carinha 400 gr', 'Uma porção divertida e saborosa de batatas em formato de carinhas, perfeitas para animar qualquer refeição. Cada batata é cuidadosamente esculpida em um rostinho simpático e crocante, garantindo uma experiência única e deliciosa. ', 16, 0.00, 12.00, 50, '03-04-2024-08-03-47-porção-batata-carinha.jpg', 0, 'Sim', 'Sim', 'batata-carinha-400-gr', 0, 'Não', 'Não'),
(75, 'Polenta Frita 250 gr', 'Uma porção irresistível de polenta frita, com uma crosta crocante por fora e um interior macio e saboroso. Cada pedaço é cuidadosamente preparado para garantir a combinação perfeita de texturas e sabores. ', 16, 0.00, 12.00, 50, '03-04-2024-08-06-17-porção-batata-polenta-frita.jpg', 0, 'Sim', 'Sim', 'polenta-frita-250-gr', 0, 'Não', 'Não'),
(76, 'Espetinho de Carne 60 gr', 'Os espetinhos de carne de 60g são pedaços suculentos de carne temperada e grelhada no ponto certo, perfeitos para um momento de prazer gastronômico. ', 19, 0.00, 5.00, 50, '03-04-2024-08-15-20-Espetinhos-de-carne.jpg', 0, 'Sim', 'Sim', 'espetinho-de-carne-60-gr', 0, 'Não', 'Não'),
(77, 'Espetinho de Carne 100 gr', 'Os espetinhos de carne de 100g são uma verdadeira delícia para os amantes de churrasco! ', 19, 0.00, 8.00, 50, '03-04-2024-08-17-36-Espetinhos-de-Carne-100-gr.jpg', 0, 'Sim', 'Sim', 'espetinho-de-carne-100-gr', 0, 'Não', 'Não'),
(78, 'Kafta', 'A kafta é uma iguaria saborosa e tradicional da culinária árabe, feita com carne moída temperada com especiarias e ervas aromáticas.', 19, 0.00, 6.00, 50, '03-04-2024-08-20-06-Kafta.jpg', 0, 'Sim', 'Sim', 'kafta', 0, 'Não', 'Não'),
(79, 'Pão de Alho', 'Os espetinhos de pão de alho são uma combinação irresistível de pão macio e saboroso, recheado com uma deliciosa pasta de alho e ervas, grelhado até ficar crocante por fora e cremoso por dentro.', 19, 0.00, 8.00, 50, '03-04-2024-08-22-37-Espetinho-pao-de-alho.jpg', 0, 'Sim', 'Sim', 'pao-de-alho', 0, 'Não', 'Não'),
(82, 'Coração de Frango', 'Os espetinhos de coração de frango são uma opção deliciosa e cheia de sabor para os apreciadores de carne de frango. Cada espetinho é preparado com suculentos pedaços de coração de frango, temperados e grelhados para garantir uma textura macia e um sabor marcante. ', 19, 0.00, 8.00, 50, '03-04-2024-08-31-34-Espetinho-coração.jpg', 0, 'Sim', 'Não', 'coracao-de-frango', 0, 'Não', 'Não'),
(84, 'porção de bolinho de aipim, batata, calabresa', '400g', 16, 0.00, 20.00, 47, '05-04-2024-14-49-58-WhatsApp-Image-2024-04-05-at-14.15.50.jpeg', 0, 'Sim', 'Sim', 'porcao-de-bolinho-de-aipim,-batata,-calabresa', 0, 'Não', 'Sim'),
(85, 'Porção Sortida e uma Cine', 'Porção 50 unidades (coxinha, quibe, enroladinho de salsicha, bolinha de queijo e travesseirinho de carne). E 1 Cine', 14, 0.00, 45.00, 50, '06-04-2024-19-54-14-WhatsApp-Image-2024-04-06-at-19.18.09.jpeg', 0, 'Sim', 'Sim', 'porcao-sortida-e-uma-cine', 0, 'Não', 'Sim'),
(86, 'Porção Sortida', 'Porção Sortida de 50 salgados', 16, 0.00, 30.00, 50, '16-04-2024-16-36-15-WhatsApp-Image-2024-04-10-at-16.39.34.jpeg', 0, 'Sim', 'Sim', 'porcao-sortida', 0, 'Não', 'Não'),
(88, 'batata carinha', '500g ', 20, 0.00, 20.00, 55, '19-04-2024-18-05-48-WhatsApp-Image-2024-04-19-at-18.04.57.jpeg', 0, 'Sim', 'Sim', 'batata-carinha', 0, 'Sim', 'Não'),
(89, 'anel de cebola', '500g', 20, 0.00, 20.00, 55, '19-04-2024-18-11-13-WhatsApp-Image-2024-04-19-at-18.10.49.jpeg', 0, 'Sim', 'Sim', 'anel-de-cebola', 0, 'Sim', 'Não');

-- --------------------------------------------------------

--
-- Estrutura para tabela `receber`
--

CREATE TABLE `receber` (
  `id` int(11) NOT NULL,
  `descricao` varchar(50) DEFAULT NULL,
  `tipo` varchar(30) NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `data_lanc` date NOT NULL,
  `data_venc` date NOT NULL,
  `data_pgto` date NOT NULL,
  `usuario_lanc` int(11) NOT NULL,
  `usuario_baixa` int(11) NOT NULL,
  `foto` varchar(100) NOT NULL,
  `pessoa` int(11) NOT NULL,
  `pago` varchar(5) NOT NULL,
  `produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `funcionario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `saidas`
--

CREATE TABLE `saidas` (
  `id` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `motivo` varchar(50) NOT NULL,
  `usuario` int(11) NOT NULL,
  `data` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `saidas`
--

INSERT INTO `saidas` (`id`, `produto`, `quantidade`, `motivo`, `usuario`, `data`) VALUES
(1, 62, 5, 'hhh', 6, '2024-04-03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `temp`
--

CREATE TABLE `temp` (
  `id` int(11) NOT NULL,
  `sessao` varchar(35) NOT NULL,
  `tabela` varchar(25) NOT NULL,
  `id_item` int(11) NOT NULL,
  `carrinho` int(11) NOT NULL,
  `data` date DEFAULT NULL,
  `categoria` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `cpf` varchar(20) DEFAULT NULL,
  `senha` varchar(35) NOT NULL,
  `senha_crip` varchar(100) NOT NULL,
  `nivel` varchar(30) NOT NULL,
  `ativo` varchar(5) NOT NULL,
  `data` date NOT NULL,
  `foto` varchar(100) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `tipo_chave` varchar(35) DEFAULT NULL,
  `chave_pix` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `cpf`, `senha`, `senha_crip`, `nivel`, `ativo`, `data`, `foto`, `telefone`, `tipo_chave`, `chave_pix`) VALUES
(1, 'Administrador', 'contato@agenciawebcuritiba.com.br', '039.861.309-50', '123', '202cb962ac59075b964b07152d234b70', 'Administrador', 'Sim', '2022-07-04', '06-03-2024-18-02-19-logo-512x512.png', '(41) 98451-1598', NULL, NULL),
(6, 'Leonardo Dinisio', 'portalpubdelivery@gmail.com', '000.000.000-00', '123', '202cb962ac59075b964b07152d234b70', 'Administrador', 'Sim', '2022-07-05', '02-04-2024-14-45-44-08-03-2024-16-11-50-7.png', '(41) 99804-9573', 'CPF', '555.555.555-57'),
(8, 'Balconista Teste', 'balconista@hotmail.com', '222.222.222-22', '123', '202cb962ac59075b964b07152d234b70', 'Atendente', 'Sim', '2022-07-06', 'sem-foto.jpg', '(14) 52222-2222', 'Código', '013525555'),
(9, 'Mateus', 'entregador1@hotmail.com', '333.333.333-33', '123', '202cb962ac59075b964b07152d234b70', 'Entregador', 'Sim', '2023-04-11', 'sem-foto.jpg', '(41) 98748-7710', 'CPF', '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios_permissoes`
--

CREATE TABLE `usuarios_permissoes` (
  `id` int(11) NOT NULL,
  `usuario` int(11) NOT NULL,
  `permissao` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `usuarios_permissoes`
--

INSERT INTO `usuarios_permissoes` (`id`, `usuario`, `permissao`) VALUES
(1, 5, 1),
(2, 5, 2),
(3, 5, 4),
(4, 5, 3),
(5, 5, 8),
(6, 5, 9),
(7, 5, 14),
(8, 5, 19),
(9, 5, 20),
(11, 6, 1),
(12, 6, 2),
(13, 6, 3),
(14, 6, 4),
(15, 6, 5),
(16, 6, 6),
(17, 6, 7),
(18, 6, 8),
(19, 6, 9),
(20, 6, 10),
(21, 6, 11),
(22, 6, 12),
(23, 6, 13),
(24, 6, 14),
(25, 6, 15),
(26, 6, 16),
(31, 6, 21),
(32, 6, 22),
(33, 6, 23),
(34, 6, 24),
(36, 6, 25),
(37, 8, 2),
(38, 8, 28),
(39, 8, 29);

-- --------------------------------------------------------

--
-- Estrutura para tabela `variacoes`
--

CREATE TABLE `variacoes` (
  `id` int(11) NOT NULL,
  `produto` int(11) NOT NULL,
  `sigla` varchar(5) NOT NULL,
  `nome` varchar(35) DEFAULT NULL,
  `descricao` varchar(50) DEFAULT NULL,
  `valor` decimal(8,2) NOT NULL,
  `ativo` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `variacoes`
--

INSERT INTO `variacoes` (`id`, `produto`, `sigla`, `nome`, `descricao`, `valor`, `ativo`) VALUES
(2, 4, 'M', 'Médio', '25CM', 35.00, 'Sim'),
(3, 0, 'f', 'f', 'f', 50.00, 'Sim'),
(4, 0, 'M', 'Média', '6 Fatias', 30.00, 'Sim'),
(12, 3, '300ML', 'Pequeno', 'Pote de 300 ML', 15.00, 'Sim'),
(13, 3, '500ML', 'Médio', 'Pote de 500 ML', 20.00, 'Sim'),
(14, 3, '700ML', 'Grande', 'Pote de 500 ML', 25.00, 'Sim'),
(15, 1, '300ML', 'Pequena', 'Vitamina 300 ML', 10.00, 'Sim'),
(16, 1, '500ML', 'Média', 'Vitamina de 500 ML', 18.00, 'Sim'),
(20, 14, 'P', 'Pequena', '4 Fatias', 25.00, 'Sim'),
(21, 14, 'M', 'Média', '6 Fatias', 30.00, 'Sim'),
(22, 14, 'G', 'Grande', '8 Fatias', 35.00, 'Sim'),
(26, 25, 'P', '300 ML', 'Pote Pequeno', 25.00, 'Sim'),
(27, 25, 'M', '500 ML', '', 35.00, 'Sim'),
(29, 31, 'P', 'Pequena', '4 Fatias', 25.00, 'Sim'),
(30, 31, 'M', 'Média', '6 Fatias', 30.00, 'Sim'),
(31, 31, 'G', 'Grande', '8 Fatias', 35.00, 'Sim'),
(32, 31, 'GG', 'Gigante', '10 Fatias', 40.00, 'Sim'),
(33, 17, 'P', 'Pequena', '4 Fatias', 28.00, 'Sim'),
(34, 17, 'M', 'Média', '6 Fatias', 32.00, 'Sim'),
(35, 17, 'G', 'Grande', '8 Fatias', 37.00, 'Sim'),
(36, 17, 'GG', 'Gigante', '10 Fatias', 45.00, 'Sim'),
(38, 16, 'P', 'Pequena', '4 Fatias', 22.00, 'Sim'),
(39, 16, 'M', 'Média', '6 Fatias', 25.00, 'Sim'),
(40, 16, 'G', 'Grande', '8 Fatias', 30.00, 'Sim'),
(41, 16, 'GG', 'Gigante', '10 Fatias', 35.00, 'Sim'),
(42, 14, 'GG', 'Gigante', '10 Fatias', 42.00, 'Sim'),
(43, 32, 'P', 'Pequena', '4 Fatias', 10.00, 'Sim'),
(53, 33, '10und', '10 Unidades', '10 Unidades', 5.00, 'Sim'),
(54, 33, '20und', '20 Unidades', '20 Unidades', 10.00, 'Sim'),
(55, 33, '30und', '30 Unidades', '30 Unidades', 15.00, 'Sim'),
(57, 34, '10und', '10 Unidades', '10 Unidades', 5.00, 'Sim'),
(58, 34, '20und', '20 Unidades', '20 Unidades', 10.00, 'Sim'),
(59, 34, '30und', '30 Unidades', '30 Unidades', 15.00, 'Sim'),
(60, 35, '25', '25 Unidades', '25 Unidades', 19.90, 'Sim'),
(61, 35, '50', '50 Unidades', '50 Unidades', 37.90, 'Sim'),
(62, 35, '75', '75 Unidades', '75 Unidades', 57.90, 'Sim'),
(63, 35, '100', '100 Unidades', '100 Unidades', 75.90, 'Sim'),
(64, 36, '25', '25 Unidades', '25 Unidades', 19.90, 'Sim'),
(65, 36, '50', '50 Unidades', '50 Unidades', 37.90, 'Sim'),
(66, 36, '75', '75 Unidades', '75 Unidades', 57.90, 'Sim'),
(67, 36, '100', '100 Unidades', '100 Unidades', 75.90, 'Sim'),
(68, 37, '25', '25 Unidades', '25 Unidades', 19.90, 'Sim'),
(69, 37, '50', '50 Unidades', '50 Unidades', 37.90, 'Sim'),
(70, 37, '75', '75 Unidades', '75 Unidades', 57.90, 'Sim'),
(71, 37, '100', '100 Unidades', '100 Unidades', 75.90, 'Sim'),
(72, 38, '25', '25 Unidades', '25 Unidades', 19.90, 'Sim'),
(73, 38, '50', '50 Unidades', '50 Unidades', 37.90, 'Sim'),
(74, 38, '75', '75 Unidades', '75 Unidades', 57.90, 'Sim'),
(75, 38, '100', '100 Unidades', '100 Unidades', 75.90, 'Sim'),
(76, 39, '25', '25 Unidades', '25 Unidades', 19.90, 'Sim'),
(77, 39, '50', '50 Unidades', '50 Unidades', 37.90, 'Sim'),
(78, 39, '75', '75 Unidades', '75 Unidades', 57.90, 'Sim'),
(79, 39, '100', '100 Unidades', '100 Unidades', 75.90, 'Sim'),
(80, 40, 'CH25', 'Mini Churros', '25 unidades', 23.00, 'Sim'),
(81, 40, 'CH50', 'Mini Churros', '50 unidades', 42.50, 'Sim'),
(82, 40, 'CH75', 'Mini Churros', '75 unidades', 63.75, 'Sim'),
(83, 40, 'CH100', 'Mini Churros', '100 unidades', 85.00, 'Sim'),
(84, 41, 'CXD25', 'Coxinha Doce', '25 Unidades', 21.80, 'Sim'),
(85, 41, 'CXD50', 'Coxinha Doce', '50 Unidades', 43.60, 'Sim'),
(86, 41, 'CXD75', 'Coxinha Doce', '75 Unidades', 65.40, 'Sim'),
(87, 41, 'CX100', 'Coxinha Doce', '100 Unidades', 87.20, 'Sim'),
(102, 62, 'QUJ', 'Queijo', 'Queijo', 22.00, 'Sim'),
(103, 61, 'QUJ', 'Queijo', 'Queijo', 10.00, 'Sim'),
(104, 61, 'CARNE', 'Carne', 'Carne', 10.00, 'Sim'),
(105, 61, 'PIZZA', 'Pizza', 'Pizza', 10.00, 'Sim'),
(107, 62, 'CARNE', 'Carne', 'Carne', 22.00, 'Sim'),
(108, 62, 'PIZZA', 'Pizza', 'Pizza', 22.00, 'Sim'),
(110, 62, 'FR/RE', 'Frango com Requeijão', 'Frango com Requeijão', 22.00, 'Sim'),
(111, 61, 'FR/RE', 'Frango com Requeijão', 'Frango com Requeijão', 10.00, 'Sim');

-- --------------------------------------------------------

--
-- Estrutura para tabela `variacoes_cat`
--

CREATE TABLE `variacoes_cat` (
  `id` int(11) NOT NULL,
  `categoria` int(11) NOT NULL,
  `sigla` varchar(15) NOT NULL,
  `nome` varchar(35) DEFAULT NULL,
  `descricao` varchar(50) DEFAULT NULL,
  `sabores` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `variacoes_cat`
--

INSERT INTO `variacoes_cat` (`id`, `categoria`, `sigla`, `nome`, `descricao`, `sabores`) VALUES
(9, 1, 'P', 'Pequena', '4 Fatias', 2),
(10, 1, 'M', 'Média', '6 Fatias', 2),
(11, 1, 'G', 'Grande', '8 Fatias', 4),
(12, 1, 'GG', 'Gigante', '10 Fatias', 6),
(13, 8, 'P', 'Pequeno', '300 ML', 0),
(14, 8, 'M', 'Médio', '500 ML', 0),
(15, 8, 'G', 'Grande', '700 ML', 0),
(32, 14, '25', '25 Unidades', '25 Unidades', 0),
(33, 14, '50', '50 Unidades', '50 Unidades', 0),
(34, 14, '75', '75 Unidades', '75 Unidades', 0),
(35, 14, '100', '100 Unidades', '100 Unidades', 0),
(36, 16, 'CH25', 'Mini Churros', '25 Unidades', 0),
(37, 16, 'CH50', 'Mini Churros', '50 Unidades', 0),
(38, 16, 'CH75', 'Mini Churros', '75 Unidades', 0),
(39, 16, 'CH100', 'Mini Churros', '100 Unidades', 0),
(40, 15, 'CH25', 'Mini Churros', '25 unidades', 0),
(41, 15, 'CH50', 'Mini Churros', '50 unidades', 0),
(42, 15, 'CH75', 'Mini Churros', '75 unidades', 0),
(43, 15, 'CH100', 'Mini Churros', '100 unidades', 0),
(44, 15, 'CXD25', 'Coxinha Doce', '25 Unidades', 0),
(45, 15, 'CXD50', 'Coxinha Doce', '50 Unidades', 0),
(46, 15, 'CXD75', 'Coxinha Doce', '75 Unidades', 0),
(47, 15, 'CX100', 'Coxinha Doce', '100 Unidades', 0),
(55, 18, 'QUJ', 'Queijo', 'Queijo', 1),
(56, 18, 'CARNE', 'Carne', 'Carne', 1),
(57, 18, 'PIZZA', 'Pizza', 'Pizza', 1),
(59, 18, 'FR/RE', 'Frango com Requeijão', 'Frango com Requeijão', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `vendas`
--

CREATE TABLE `vendas` (
  `id` int(11) NOT NULL,
  `cliente` int(11) NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `total_pago` decimal(8,2) NOT NULL,
  `troco` decimal(8,2) NOT NULL,
  `data` date NOT NULL,
  `hora` time NOT NULL,
  `status` varchar(25) NOT NULL,
  `pago` varchar(5) NOT NULL,
  `obs` varchar(100) DEFAULT NULL,
  `taxa_entrega` decimal(8,2) NOT NULL,
  `tipo_pgto` varchar(25) NOT NULL,
  `usuario_baixa` int(11) NOT NULL,
  `entrega` varchar(25) NOT NULL,
  `mesa` varchar(15) DEFAULT NULL,
  `nome_cliente` varchar(50) DEFAULT NULL,
  `cupom` decimal(8,2) DEFAULT NULL,
  `entregador` int(11) DEFAULT NULL,
  `pago_entregador` varchar(5) DEFAULT NULL,
  `pedido` int(11) DEFAULT NULL,
  `impressao` varchar(5) DEFAULT NULL,
  `ref_api` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Despejando dados para a tabela `vendas`
--

INSERT INTO `vendas` (`id`, `cliente`, `valor`, `total_pago`, `troco`, `data`, `hora`, `status`, `pago`, `obs`, `taxa_entrega`, `tipo_pgto`, `usuario_baixa`, `entrega`, `mesa`, `nome_cliente`, `cupom`, `entregador`, `pago_entregador`, `pedido`, `impressao`, `ref_api`) VALUES
(18, 5, 42.00, 42.00, 0.00, '2024-04-03', '14:09:44', 'Cancelado', 'Sim', '', 10.00, 'Cartão de Débito', 0, 'Delivery', '', 'Fernando ', 0.00, 9, 'Não', 1, 'Sim', '75523311710'),
(20, 5, 28.50, 28.50, 0.00, '2024-04-03', '20:08:57', 'Finalizado', 'Sim', '', 6.00, 'Pix', 0, 'Delivery', '', 'Fernando Marques ', 0.00, 9, 'Não', 2, 'Sim', '75316515739'),
(21, 6, 58.50, 58.50, 0.00, '2024-04-03', '22:47:29', 'Finalizado', 'Sim', '', 6.00, 'Cartão de Crédito', 0, 'Delivery', '', 'Mauro Rocha', 0.00, 9, 'Não', 3, 'Sim', '75326062773'),
(22, 7, 57.90, 0.00, -57.90, '2024-04-05', '20:47:15', 'Finalizado', 'Sim', '', 0.00, 'Cartão de Débito', 0, 'Retirar', '', 'Leonardo ', 0.00, NULL, 'Não', 1, 'Sim', ''),
(23, 5, 58.50, 58.50, 0.00, '2024-04-19', '20:17:03', 'Finalizado', 'Sim', '', 6.00, 'Cartão de Débito', 0, 'Delivery', '', 'Fernando Marques ', 0.00, 9, 'Não', 1, 'Sim', '76664919868');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `acessos`
--
ALTER TABLE `acessos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `adicionais`
--
ALTER TABLE `adicionais`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `adicionais_cat`
--
ALTER TABLE `adicionais_cat`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `bairros`
--
ALTER TABLE `bairros`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `banner_rotativo`
--
ALTER TABLE `banner_rotativo`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `bordas`
--
ALTER TABLE `bordas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cargos`
--
ALTER TABLE `cargos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `carrinho`
--
ALTER TABLE `carrinho`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `config`
--
ALTER TABLE `config`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `cupons`
--
ALTER TABLE `cupons`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `dias`
--
ALTER TABLE `dias`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `entradas`
--
ALTER TABLE `entradas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `grupo_acessos`
--
ALTER TABLE `grupo_acessos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `guarnicoes`
--
ALTER TABLE `guarnicoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `ingredientes`
--
ALTER TABLE `ingredientes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `mesas`
--
ALTER TABLE `mesas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `pagar`
--
ALTER TABLE `pagar`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `receber`
--
ALTER TABLE `receber`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `saidas`
--
ALTER TABLE `saidas`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `temp`
--
ALTER TABLE `temp`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios_permissoes`
--
ALTER TABLE `usuarios_permissoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `variacoes`
--
ALTER TABLE `variacoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `variacoes_cat`
--
ALTER TABLE `variacoes_cat`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `vendas`
--
ALTER TABLE `vendas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `acessos`
--
ALTER TABLE `acessos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT de tabela `adicionais`
--
ALTER TABLE `adicionais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de tabela `adicionais_cat`
--
ALTER TABLE `adicionais_cat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `bairros`
--
ALTER TABLE `bairros`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `banner_rotativo`
--
ALTER TABLE `banner_rotativo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `bordas`
--
ALTER TABLE `bordas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `cargos`
--
ALTER TABLE `cargos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `carrinho`
--
ALTER TABLE `carrinho`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `config`
--
ALTER TABLE `config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `cupons`
--
ALTER TABLE `cupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `dias`
--
ALTER TABLE `dias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `entradas`
--
ALTER TABLE `entradas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT de tabela `fornecedores`
--
ALTER TABLE `fornecedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `grupo_acessos`
--
ALTER TABLE `grupo_acessos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `guarnicoes`
--
ALTER TABLE `guarnicoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `ingredientes`
--
ALTER TABLE `ingredientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de tabela `mesas`
--
ALTER TABLE `mesas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `pagar`
--
ALTER TABLE `pagar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT de tabela `receber`
--
ALTER TABLE `receber`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `saidas`
--
ALTER TABLE `saidas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `temp`
--
ALTER TABLE `temp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `usuarios_permissoes`
--
ALTER TABLE `usuarios_permissoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT de tabela `variacoes`
--
ALTER TABLE `variacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT de tabela `variacoes_cat`
--
ALTER TABLE `variacoes_cat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT de tabela `vendas`
--
ALTER TABLE `vendas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
