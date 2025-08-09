INSERT INTO videogioco (id_videogioco, Titolo, Genere, Descrizione, Prezzo, Chiave_di_gioco) VALUES
(1, 'Super Mario', 'Platform', 'Un classico gioco di piattaforme con Mario.', 59.99, 'SM123'),
(2, 'The Legend of Zelda', 'Adventure','Un epico gioco di avventura con Link.', 69.99, 'ZL456'),
(3, 'Minecraft', 'Sandbox', 'Un gioco di costruzione e avventura in un mondo aperto.', 29.99, 'MC789');

INSERT INTO piattaforma (Nome) VALUES
('Nintendo Switch'),
('PlayStation 5'),
('Xbox Series X');

UPDATE `videogiochi_sito`.`piattaforma` SET `Prezzo` = '229.99', `Descrizione` = 'La console portatile è estremamente compatta, leggera e offre comandi semplici ed intuitivi tramite l\'utilizzo del controller wireless Joy-Con. Le sue dimensioni sono di appena 10.2 cm di altezza, 23.9 cm di larghezza e 1.4 cm di spessore.' WHERE (`Nome` = 'Nintendo Switch');
UPDATE `videogiochi_sito`.`piattaforma` SET `Prezzo` = '399.99', `Descrizione` = 'Progettata per offrire un\'esperienza di gioco più veloce, più immersiva e più potente rispetto sua predecessora, PS4. Offre tempi di caricamento rapidi grazie a un SSD ad alta velocità, feedback aptico, trigger adattivi, audio 3D, e una nuova generazione di giochi PlayStation. ' WHERE (`Nome` = 'PlayStation 5');
UPDATE `videogiochi_sito`.`piattaforma` SET `Prezzo` = '249.99', `Descrizione` = 'Console di gaming di nuova generazione di Microsoft, progettata per offrire prestazioni di gioco di livello superiore e una qualità visiva eccezionale. È una console molto potente, con un hardware di alta qualità, in grado di supportare risoluzioni fino a 8K e frequenze di aggiornamento fino a 120 fps. ' WHERE (`Nome` = 'Xbox Series X');

INSERT INTO cliente (id_cliente, Nome, Cognome, Indirizzo, Email, Password) VALUES
(1, 'Mario', 'Rossi', 'Via Roma 1, Roma', 'mario.rossi@example.com', 'pass1234'),
(2, 'Luigi', 'Verdi', 'Via Milano 2, Milano', 'luigi.verdi@example.com', 'pass5678'),
(3, 'Peach', 'Bianchi', 'Via Napoli 3, Napoli', 'peach.bianchi@example.com', 'pass9101');

INSERT INTO videogioco (id_videogioco, Titolo, Genere, Descrizione, Prezzo, Chiave_di_gioco) VALUES
(4, 'Spider-man 2', 'Azione', 'Gioco del famoso Uomo Ragno', 49.99, 'QR296'),
(5, 'The Witcher 3', 'GDR', 'Gioco di ruolo ambientato in un mondo fantasy', 39.99, 'TW345'),
(6, 'FIFA 24', 'Sport', 'Simulazione calcistica con licenze ufficiali', 59.99, 'FF824'),    /*ricordati che hai messo doom e crash*/
(7, 'Cyberpunk 2077', 'RPG', 'Gioco di ruolo futuristico ambientato a Night City', 44.90, 'CP2077'),
(8, 'Mario Kart 8 Deluxe', 'Corsa', 'Gioco di corse arcade con i personaggi Nintendo', 49.99, 'MK888'),
(9, 'Elden Ring', 'Azione/RPG', 'Epico gioco di ruolo dark fantasy creato da FromSoftware', 59.99, 'ER001'),
(10, 'Animal Crossing: New Horizons', 'Simulazione', 'Simulatore di vita rilassante su un’isola paradisiaca', 54.99, 'AC2020');

UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/copertina_animalcrossing.png' WHERE (`Titolo` = 'Animal Crossing: New Horizons') and (`Chiave_di_gioco` = 'AC2020');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/copertina_crash.png' WHERE (`Titolo` = 'Crash Bandicoot') and (`Chiave_di_gioco` = 'FF824');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/cyber20077.png' WHERE (`Titolo` = 'Cyberpunk 2077') and (`Chiave_di_gioco` = 'CP2077');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/eldenring.png' WHERE (`Titolo` = 'Elden Ring') and (`Chiave_di_gioco` = 'ER001');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/mariokart.png' WHERE (`Titolo` = 'Mario Kart 8 Deluxe') and (`Chiave_di_gioco` = 'MK888');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/minecraft.png' WHERE (`Titolo` = 'Minecraft') and (`Chiave_di_gioco` = 'MC789');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/copertina_spider.png' WHERE (`Titolo` = 'Spider-man 2') and (`Chiave_di_gioco` = 'QR296');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/supermario.png' WHERE (`Titolo` = 'Super Mario') and (`Chiave_di_gioco` = 'SM123');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/zelda.png' WHERE (`Titolo` = 'The Legend of Zelda') and (`Chiave_di_gioco` = 'ZL456');
UPDATE `videogiochi_sito`.`videogioco` SET `urlCopertina` = '/images/copertina_doom.png' WHERE (`Titolo` = 'Doom') and (`Chiave_di_gioco` = 'TW345');


INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Doom', 'PlayStation 5');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Spider-man 2', 'PlayStation 5');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Animal Crossing: New Horizons', 'Nintendo Switch');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Crash Bandicoot', 'Xbox Series X');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Minecraft', 'Xbox Series X');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Super Mario', 'Nintendo Switch');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('The Legend of Zelda', 'PlayStation 5');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Elden Ring', 'PlayStation 5');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Cyberpunk 2077', 'Xbox Series X');
INSERT INTO `videogiochi_sito`.`disponibile` (`Titolo`, `NomePiattaforma`) VALUES ('Mario Kart 8 Deluxe', 'Nintendo Switch');
