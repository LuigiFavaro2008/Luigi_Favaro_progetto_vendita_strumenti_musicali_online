-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Creato il: Dic 10, 2026 alle 10:11
-- Versione del server: 8.2.0
-- Versione PHP: 8.3.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `negozio_musica`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descrizione` text COLLATE utf8mb4_unicode_ci,
  `immagine_banner` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome`, `descrizione`, `immagine_banner`) VALUES
(1, 'Chitarre e Bassi', 'Chitarre elettriche, acustiche, classiche e bassi elettrici', NULL),
(2, 'Tastiere e Pianoforti', 'Sintetizzatori, workstation, pianoforti digitali e stage piano', NULL),
(3, 'Batterie e Percussioni', 'Batterie acustiche, elettroniche, piatti e rullanti', NULL),
(4, 'Audio e Studio', 'Schede audio, microfoni, monitor da studio e mixer', NULL);

-- --------------------------------------------------------

--
-- Struttura della tabella `indirizzo`
--

CREATE TABLE `indirizzo` (
  `id_indirizzo` int NOT NULL,
  `via` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero_civico` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cap` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `citta` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `provincia` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nazione` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Italia',
  `id_utente` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `indirizzo`
--

INSERT INTO `indirizzo` (`id_indirizzo`, `via`, `numero_civico`, `cap`, `citta`, `provincia`, `nazione`, `id_utente`) VALUES
(1, 'Via Roma', '15', '30035', 'Mirano', 'VE', 'Italia', 2);

-- --------------------------------------------------------

--
-- Struttura della tabella `marca`
--

CREATE TABLE `marca` (
  `id_marca` int NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descrizione` text COLLATE utf8mb4_unicode_ci,
  `sito_ufficiale` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `marca`
--

INSERT INTO `marca` (`id_marca`, `nome`, `logo`, `descrizione`, `sito_ufficiale`) VALUES
(1, 'Fender', NULL, 'Storico marchio americano di chitarre, bassi e amplificatori', 'https://www.fender.com'),
(2, 'Gibson', NULL, 'Iconico produttore americano di chitarre elettriche e acustiche', 'https://www.gibson.com'),
(3, 'Yamaha', NULL, 'Colosso giapponese di strumenti musicali e audio professionale', 'https://it.yamaha.com'),
(4, 'Roland', NULL, 'Leader mondiale nei sintetizzatori e nelle batterie elettroniche', 'https://www.roland.com'),
(5, 'Shure', NULL, 'Punto di riferimento mondiale per microfoni live e studio', 'https://www.shure.com');

-- --------------------------------------------------------

--
-- Struttura della tabella `ordine`
--

CREATE TABLE `ordine` (
  `id_ordine` int NOT NULL,
  `numero_ordine` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_ordine` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `totale_prodotti` decimal(10,2) NOT NULL,
  `spese_spedizione` decimal(10,2) NOT NULL DEFAULT '0.00',
  `totale_complessivo` decimal(10,2) NOT NULL,
  `stato_ordine` enum('in_elaborazione','spedito','consegnato','annullato') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'in_elaborazione',
  `id_utente` int NOT NULL,
  `id_indirizzo` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `ordine`
--

INSERT INTO `ordine` (`id_ordine`, `numero_ordine`, `data_ordine`, `totale_prodotti`, `spese_spedizione`, `totale_complessivo`, `stato_ordine`, `id_utente`, `id_indirizzo`) VALUES
(1, 'ORD-2026-0001', '2026-12-03 11:18:02', 878.00, 0.00, 878.00, 'consegnato', 2, 1);

-- --------------------------------------------------------

--
-- Struttura della tabella `ordine_prodotto`
--

CREATE TABLE `ordine_prodotto` (
  `quantita` int NOT NULL,
  `prezzo_acquisto` decimal(10,2) NOT NULL,
  `id_ordine` int NOT NULL,
  `id_prodotto` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `ordine_prodotto`
--

INSERT INTO `ordine_prodotto` (`quantita`, `prezzo_acquisto`, `id_ordine`, `id_prodotto`) VALUES
(1, 779.00, 1, 1),
(1, 99.00, 1, 6);

-- --------------------------------------------------------

--
-- Struttura della tabella `prodotto`
--

CREATE TABLE `prodotto` (
  `id_prodotto` int NOT NULL,
  `codice_articolo` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descrizione` text COLLATE utf8mb4_unicode_ci,
  `specifiche_tecniche` text COLLATE utf8mb4_unicode_ci,
  `prezzo_listino` decimal(10,2) NOT NULL,
  `prezzo_vendita` decimal(10,2) NOT NULL,
  `giacenza` int NOT NULL DEFAULT '0',
  `condizione` enum('Nuovo','Usato','Ex-Demo') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Nuovo',
  `garanzia_mesi` int NOT NULL DEFAULT '24',
  `immagine_principale` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'default.jpg',
  `id_categoria` int NOT NULL,
  `id_marca` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `prodotto`
--

INSERT INTO `prodotto` (`id_prodotto`, `codice_articolo`, `nome`, `descrizione`, `specifiche_tecniche`, `prezzo_listino`, `prezzo_vendita`, `giacenza`, `condizione`, `garanzia_mesi`, `immagine_principale`, `id_categoria`, `id_marca`) VALUES
(1, 'FEN-STRAT-01', 'Player Stratocaster MN Polar White', 'Chitarra elettrica dal suono classico e versatile.', 'Corpo in ontano, manico in acero profilo Modern C, 3 single-coil Alnico 5.', 849.00, 779.00, 6, 'Nuovo', 24, 'stratocaster.jpg', 1, 1),
(2, 'GIB-LP50-02', 'Les Paul Standard 50s Heritage Cherry', 'La leggendaria Les Paul con specifiche anni 50.', 'Top in acero figurato AA, corpo in mogano, pickup Burstbucker 1 & 2.', 2690.00, 2490.00, 2, 'Nuovo', 24, 'lespaul.jpg', 1, 2),
(3, 'FEN-JAZZ-03', 'Player Jazz Bass 3-Color Sunburst', 'Basso elettrico 4 corde standard per ogni genere.', 'Corpo in ontano, 2 pickup single-coil Jazz Bass, tastiera in pau ferro.', 869.00, 869.00, 4, 'Nuovo', 24, 'jazzbass.jpg', 1, 1),
(4, 'YAM-MODX-04', 'MODX6+ Sintetizzatore 61 Tasti', 'Sintetizzatore leggero con motore sonoro professionale.', 'Motori AWM2 e FM-X, schermo touch a colori da 7 pollici, peso 6.6 kg.', 1499.00, 1349.00, 3, 'Nuovo', 24, 'modx6.jpg', 2, 3),
(5, 'ROL-TD17-05', 'TD-17KVX2 V-Drums Kit', 'Batteria elettronica ideale per studio e live.', 'Rullante mesh PDX-12, piatti sottili CY-12C-T e CY-14R-T, modulo Bluetooth.', 1799.00, 1650.00, 5, 'Nuovo', 24, 'td17.jpg', 3, 4),
(6, 'SHU-SM58-06', 'SM58-LCE Microfono Dinamico Voce', 'Lo standard assoluto per la voce dal vivo.', 'Diagramma polare cardioide, risposta in frequenza 50Hz-15kHz, filtro antipop integrato.', 119.00, 99.00, 15, 'Nuovo', 24, 'sm58.jpg', 4, 5),
(7, 'GIB-SG-07', 'SG Standard 61 Vintage Cherry (Ex-Demo)', 'Modello esposto in negozio in condizioni pari al nuovo.', 'Corpo in mogano, manico SlimTaper, custodia rigida inclusa.', 1990.00, 1590.00, 1, 'Ex-Demo', 12, 'sg61.jpg', 1, 2),
(8, 'ROL-JUNO-08', 'Juno-DS61 Sintetizzatore', 'Sintetizzatore portatile con oltre 1200 suoni.', '61 tasti sensibili alla velocity, importazione campioni WAV, vocoder integrato.', 799.00, 749.00, 0, 'Nuovo', 24, 'junods61.jpg', 2, 4);

-- --------------------------------------------------------

--
-- Struttura della tabella `recensione`
--

CREATE TABLE `recensione` (
  `id_recensione` int NOT NULL,
  `voto` int NOT NULL,
  `titolo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `commento` text COLLATE utf8mb4_unicode_ci,
  `data_pubblicazione` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_utente` int NOT NULL,
  `id_prodotto` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `recensione`
--

INSERT INTO `recensione` (`id_recensione`, `voto`, `titolo`, `commento`, `data_pubblicazione`, `id_utente`, `id_prodotto`) VALUES
(1, 5, 'Chitarra fantastica!', 'Arrivata ben imballata e già settata. Suono cristallino tipico Fender, consigliatissima.', '2026-12-03 11:18:02', 2, 1);

-- --------------------------------------------------------

--
-- Struttura della tabella `utente`
--

CREATE TABLE `utente` (
  `id_utente` int NOT NULL,
  `nome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cognome` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ruolo` enum('cliente','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cliente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dump dei dati per la tabella `utente`
--

INSERT INTO `utente` (`id_utente`, `nome`, `cognome`, `email`, `password`, `telefono`, `ruolo`) VALUES
(1, 'Luigi', 'Favaro', 'admin@musicstore.it', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '3331234567', 'admin'),
(2, 'Marco', 'Rossi', 'marco.rossi@email.it', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '3409876543', 'cliente');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indici per le tabelle `indirizzo`
--
ALTER TABLE `indirizzo`
  ADD PRIMARY KEY (`id_indirizzo`),
  ADD KEY `id_utente` (`id_utente`);

--
-- Indici per le tabelle `marca`
--
ALTER TABLE `marca`
  ADD PRIMARY KEY (`id_marca`);

--
-- Indici per le tabelle `ordine`
--
ALTER TABLE `ordine`
  ADD PRIMARY KEY (`id_ordine`),
  ADD UNIQUE KEY `numero_ordine` (`numero_ordine`),
  ADD KEY `id_utente` (`id_utente`),
  ADD KEY `id_indirizzo` (`id_indirizzo`);

--
-- Indici per le tabelle `ordine_prodotto`
--
ALTER TABLE `ordine_prodotto`
  ADD PRIMARY KEY (`id_ordine`,`id_prodotto`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- Indici per le tabelle `prodotto`
--
ALTER TABLE `prodotto`
  ADD PRIMARY KEY (`id_prodotto`),
  ADD UNIQUE KEY `codice_articolo` (`codice_articolo`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_marca` (`id_marca`);

--
-- Indici per le tabelle `recensione`
--
ALTER TABLE `recensione`
  ADD PRIMARY KEY (`id_recensione`),
  ADD KEY `id_utente` (`id_utente`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- Indici per le tabelle `utente`
--
ALTER TABLE `utente`
  ADD PRIMARY KEY (`id_utente`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT per la tabella `indirizzo`
--
ALTER TABLE `indirizzo`
  MODIFY `id_indirizzo` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `marca`
--
ALTER TABLE `marca`
  MODIFY `id_marca` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT per la tabella `ordine`
--
ALTER TABLE `ordine`
  MODIFY `id_ordine` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `prodotto`
--
ALTER TABLE `prodotto`
  MODIFY `id_prodotto` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT per la tabella `recensione`
--
ALTER TABLE `recensione`
  MODIFY `id_recensione` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT per la tabella `utente`
--
ALTER TABLE `utente`
  MODIFY `id_utente` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `indirizzo`
--
ALTER TABLE `indirizzo`
  ADD CONSTRAINT `indirizzo_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utente` (`id_utente`) ON DELETE CASCADE;

--
-- Limiti per la tabella `ordine`
--
ALTER TABLE `ordine`
  ADD CONSTRAINT `ordine_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utente` (`id_utente`),
  ADD CONSTRAINT `ordine_ibfk_2` FOREIGN KEY (`id_indirizzo`) REFERENCES `indirizzo` (`id_indirizzo`);

--
-- Limiti per la tabella `ordine_prodotto`
--
ALTER TABLE `ordine_prodotto`
  ADD CONSTRAINT `ordine_prodotto_ibfk_1` FOREIGN KEY (`id_ordine`) REFERENCES `ordine` (`id_ordine`) ON DELETE CASCADE,
  ADD CONSTRAINT `ordine_prodotto_ibfk_2` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotto` (`id_prodotto`);

--
-- Limiti per la tabella `prodotto`
--
ALTER TABLE `prodotto`
  ADD CONSTRAINT `prodotto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  ADD CONSTRAINT `prodotto_ibfk_2` FOREIGN KEY (`id_marca`) REFERENCES `marca` (`id_marca`);

--
-- Limiti per la tabella `recensione`
--
ALTER TABLE `recensione`
  ADD CONSTRAINT `recensione_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utente` (`id_utente`) ON DELETE CASCADE,
  ADD CONSTRAINT `recensione_ibfk_2` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotto` (`id_prodotto`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
