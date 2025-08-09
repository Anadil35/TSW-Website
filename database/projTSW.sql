CREATE DATABASE Videogiochi_Sito;
use Videogiochi_Sito;

create table videogioco(
id_videogioco INT,
Titolo VARCHAR (50),
Genere VARCHAR (20),
Prezzo DECIMAL (5,2) NOT NULL,
Chiave_di_gioco VARCHAR (10),
primary key(Titolo, Chiave_di_gioco)
);

alter table videogioco add Descrizione text after Genere;
alter table videogioco add urlCopertina varchar(100) null;
alter table videogioco add Produttore varchar(15) null;

create table cliente(
id_cliente INT auto_increment,
Nome varchar(15), 
Cognome varchar(25),
Indirizzo varchar(30),
Email varchar(45),
Password VARCHAR(8),
primary key(id_cliente, password)
);

create table piattaforma(
Nome VARCHAR (25) primary key
);

alter table piattaforma add Prezzo decimal(5,2) not null;
alter table piattaforma add Descrizione text not null;

create table disponibile(
Titolo varchar(50),
NomePiattaforma varchar(25),
primary key(Titolo, NomePiattaforma),
foreign key(Titolo) references videogioco(Titolo),
foreign key(NomePiattaforma) references piattaforma(Nome)
);

/*è una relazione tra cliente e videogioco*/
CREATE TABLE wishlist (
  id_cliente INT,
  Titolo VARCHAR(50),
  Chiave_di_gioco VARCHAR(10),
  PRIMARY KEY (id_cliente, Titolo, Chiave_di_gioco),
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  FOREIGN KEY (Titolo, Chiave_di_gioco) REFERENCES videogioco(Titolo, Chiave_di_gioco)
);

drop table ordine;
/*è un altra relazione*/
create table ordine(
id_ordine INT,
id_cliente int,
Titolo VARCHAR(50),
Chiave_di_gioco VARCHAR(10),
Quantita INT NOT NULL,
Prezzo DECIMAL (5,2) NOT NULL,
PRIMARY KEY (id_ordine, id_cliente, Titolo, Chiave_di_gioco),
foreign key (id_cliente) references cliente(id_cliente),
FOREIGN KEY (Titolo, Chiave_di_gioco) REFERENCES videogioco(Titolo, Chiave_di_gioco)
);

CREATE TABLE carrello (
  id_cliente INT,
  Titolo VARCHAR(50),
  Chiave_di_gioco VARCHAR(10),
  quantita INT NOT NULL,
  PRIMARY KEY (id_cliente, Titolo, Chiave_di_gioco),
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
  FOREIGN KEY (Titolo, Chiave_di_gioco) REFERENCES videogioco(Titolo, Chiave_di_gioco)
);






