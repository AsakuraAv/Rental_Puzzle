/*
create database myDB;
go
use myDB;
go
drop database myDB;
go
*/
set dateformat ymd;
go

--Tabela poziom
create table poziom (
	id_poziom INT IDENTITY(1,1) primary key,
	nazwa nvarchar(50) not null,
	opis nvarchar(50) not null,
	);
--Tabela puzzle
create table puzzle (
	id_puzzle INT IDENTITY(1,1) primary key,
	tytul nvarchar(50) NOT NULL,
	opis nvarchar(100) not null default 'ciekawa gra',
	id_poziom int not null references poziom(id_poziom)
	);
--Table gatunek
create table gatunek (
	id_gatunek INT IDENTITY(1,1) primary key,
	nazwa nvarchar(50) not null,
	opis varchar(100) not null
	);
--Table gatunek_puzzle
create table gatunek_puzzle (
	id_puzzle int not null references puzzle(id_puzzle),
	id_gatunek int not null references gatunek(id_gatunek)
	);
--Tabela firma
create table firma (
	id_firma INT IDENTITY(1,1) primary key,
	nazwa nvarchar(50) not null,
	opis varchar(100) not null
	);
--Table firma_puzzle
create table firma_puzzle (
	id_puzzle int not null references puzzle(id_puzzle),
	id_firma int not null references firma(id_firma)
	);
--Tabela typ
create table typ (
	id_typ INT IDENTITY(1,1) primary key,
	rodzaj nvarchar(50) not null,
	opis nvarchar(100) not null
	);
--Tabela egzemplarz
create table egzemplarz (
	id_egz INT IDENTITY(1,1) primary key,
	data_zakupu DATETIME not null default GETDATE(),
	dostepnosc nvarchar(10),
	cena_za_dzien int not null default 20,
	id_puzzle int not null references puzzle(id_puzzle),
	id_typ int not null references typ(id_typ)
	);
--Tabela adres
create table adres (
	id_adres int IDENTITY(1,1) primary key,
	kraj varchar(30),
	miasto varchar(30) not null,
	ulica varchar(30) not null,
	numer varchar(5),
	kod varchar(10),
	);
--Tabela pracownik
create table pracownik (
	id_pracownik INT IDENTITY(1,1) primary key,
	imie nvarchar(15) not null check(len(imie)>2),
	nazwisko nvarchar(20) not null check(len(nazwisko)>2),
	pesel char(11) not null unique default 'niema',
	telefon varchar(16) not null unique,
	email varchar(40) unique,
	id_adres int not null references adres(id_adres)
	);
--Tabela klient
create table klient (
	id_klient INT IDENTITY(1,1) primary key,
	imie nvarchar(15) not null check(len(imie)>2),
	nazwisko nvarchar(20) not null check(len(nazwisko)>2),
	telefon varchar(16) not null unique,
	email varchar(40) unique,
	id_adres int not null references adres(id_adres)
	);
--Table recenzja
create table recenzja (
	id_recenzja int primary key identity,
	tytul varchar(50) not null,
	tresc varchar(max) not null,
	datarecenzji datetime not null default GETDATE(),
	id_egz int not null references egzemplarz(id_egz),
    id_klient int not null references klient(id_klient),
	);
--Table ocena
create table ocena (
	id_ocena int primary key identity,
	wartosc int check (wartosc between 1 and 5),
	id_recenzja int not null references recenzja(id_recenzja),
    id_klient int not null references klient(id_klient),
	);
--Tabela dostawa_typ
create table dostawa_typ (
	id_dostawa_typ int IDENTITY(1,1) primary key,
	poczta varchar(30) not null check(len(poczta) > 3),
	rodzaj_dostawy varchar(30) not null default 'zwykla',
	id_adres int not null references adres(id_adres)
	);
--Tabela wypozyczenie
create table wyp (
	id_wyp int IDENTITY(1,1) primary key,
	data_wyp datetime not null default getdate(),
	id_pracownik int not null references pracownik(id_pracownik),
	id_klient int not null references klient(id_klient),
	id_dostawa_typ int not null references dostawa_typ(id_dostawa_typ),
	data_zwrotu datetime not null default getdate()
	);
--Tabela wypozyczone_pozycje
create table wypozyczone_pozycje (
	id_wyp_poz int IDENTITY(1,1) primary key,
	id_wyp int not null references wyp(id_wyp),
	id_egz int not null references egzemplarz(id_egz)
	);

--Wstawiania rekordów do tabeli poziom
insert into poziom(nazwa, opis)
values
	('easy', '0-300'),
	('medium', '300-750'),
	('hard', '750-1000'),
	('extremely', '1000-2000'),
	('imposible', '2000 i więcej')
	;
--Wstawiania rekordów do tabeli puzzle
insert into puzzle (tytul, opis, id_poziom)
values 
	('tytul1', 'opis1', 5),
	('tytul2', 'opis2', 1),
	('tytul3', 'opis3', 4),
	('tytul4', 'opis4', 3),
	('tytul5', 'opis5', 2)
	;
--Wstawiania rekordów do tabeli firma
insert into firma (nazwa, opis)
values 
	('nazwa1', 'opis1'),
	('nazwa2', 'opis2'),
	('nazwa3', 'opis3'),
	('nazwa4', 'opis4'),
	('nazwa5', 'opis5')
	;
--Wstawiania rekordów do tabeli gatunek
insert into gatunek (nazwa, opis)
values 
	('gatunek1', 'opis1'),
	('gatunek2', 'opis2'),
	('gatunek3', 'opis3'),
	('gatunek4', 'opis4'),
	('gatunek5', 'opis5')
	;
--Wstawiania rekordów do tabeli gatunek_puzzle
insert into gatunek_puzzle (id_gatunek, id_puzzle)
values
	(1, 2),
	(2, 3),
	(3, 4),
	(4, 5),
	(5, 1)
	;
--Wstawiania rekordów do tabeli firma_puzzle
insert into firma_puzzle(id_puzzle, id_firma)
values 
	(1, 3),
	(4, 2),
	(3, 5),
	(1, 4),
	(2, 5)
	;
--Wstawiania rekordów do tabeli typ
insert into typ (rodzaj, opis)
values
	('rodzaj1', 'opis1'),
	('rodzaj2', 'opis2'),
	('rodzaj3', 'opis3'),
	('rodzaj4', 'opis4'),
	('rodzaj5', 'opis5')
	;
--Wstawiania rekordów do tabeli egzemplarz
insert into egzemplarz (data_zakupu, dostepnosc, cena_za_dzien, id_puzzle, id_typ)
values
	('23-12-11 11:18', 'tak', 150, 1, 2),
	('23-10-09 23:21', 'nie', 30, 2, 3),
	('22-07-29 12:26', 'nie', 120, 3, 4),
	('23-05-30 03:37', 'tak', 75, 4, 5),
	('22-01-28 09:49', 'tak', 50, 5, 1)
	;
--Wstawiania rekordów do tabeli adres
insert into adres (kraj, miasto, ulica, numer, kod)
values 
	('Poland', 'Gdańsk', 'Kochanowskiego', '12', '91-200'),
	('Poland', 'Warszawa', 'Lotnicza', '13', '32-134'),
	('Ukraine', 'Odesa', 'Deribasowska', '38', '65-000'),
	('Hispania', 'Madrid', 'Plaza Cibeles', '7', '28-014'),
	('Poland', 'Katowice', 'Lewartowskiego', '23', '83-200'),
	('Poland', 'Gdańsk', 'Kochanowskiego', '12', '91-200'),
	('Poland', 'Warszawa', 'Lotnicza', '13', '32-134'),
	('Ukraine', 'Odesa', 'Deribasowska', '38', '65-000'),
	('Hispania', 'Madrid', 'Plaza Cibeles', '7', '28-014'),
	('Poland', 'Katowice', 'Lewartowskiego', '23', '83-200')
	;
--Wstawiania rekordów do tabeli pracownik
insert into pracownik (imie, nazwisko, pesel, telefon, email, id_adres)
values 
	('Jan', 'Wiśniewski', '82021607051', '433-133-332', 'pracownik1@example.com',1),
	('Anna', 'Dobrowolski', '81092407285', '422-132-354', 'pracownik2@example.com', 3),
	('Paweł', 'Paprocka', '84062109895', '442-211-109', 'pracownik3@example.com', 5),
	('Katarzyna', 'Michalski', '59071203186', '423-681-129', 'pracownik4@example.com', 2),
	('Michał', 'Szykowny', '81071600533', '122-127-647', 'pracownik5@example.com', 4)
	;
--Wstawiania rekordów do tabeli klient
insert into klient (imie, nazwisko, telefon, email, id_adres)
values 
	('Jan', 'Wiśniewski', '555-233-256', 'klient1@example.com', 6),
	('Anna', 'Dobrowolski', '543-123-456', 'klient2@example.com', 8),
	('Paweł', 'Paprocka', '167-763-234', 'klient3@example.com', 10),
	('Katarzyna', 'Michalski', '963-733-231', 'klient4@example.com', 7),
	('Michał', 'Szykowny', '911-135-536', 'klient5@example.com', 9)
	;
--Wstawiania rekordów do tabeli recenzja
insert into recenzja(id_egz, id_klient, tytul, tresc)
values 
	(1, 1, 'Fantastyczny puzzle!', 'Niesamowite wrażenia.'),
	(2, 2, 'Amazing', 'Dobrze się bawiłem.'),
	(3, 3, 'Piękne zabawa', 'Ciekawa gra.'),
	(4, 4, 'Niezapomniany uczucie', 'Puzzle były naprawdę wyjątkowe.'),
	(5, 5, 'Super', 'Wiele interesujących tematów.')
	;
-- Wstawianie rekordów do tabeli Ocena
insert into ocena(id_recenzja, id_klient, wartosc)
values
	(1, 1, 5),
	(2, 2, 4),
	(3, 3, 4),
	(4, 4, 5),
	(5, 5, 5)
	;
--Wstawiania rekordów do tabeli dostawa_typ
insert into dostawa_typ (poczta, rodzaj_dostawy, id_adres)
values 
	('poczta1', 'typ1', 1),
	('poczta2', 'typ2', 7),
	('poczta3', 'typ3', 3),
	('poczta4', 'typ2', 9),
	('poczta5', 'typ1', 5)
	;
--Wstawiania rekordów do tabeli wypozycznenie
insert into wyp(data_wyp, id_pracownik, id_klient, id_dostawa_typ)
values 
	('23-12-27 12:12', 1, 2, 4),
	('23-12-24 21:21', 2, 4, 3),
	('22-10-29 11:25', 3, 5, 1),
	('23-07-02 09:37', 4, 3, 2),
	('22-03-31 10:26', 5, 1, 5)
	;
--Wstawiania rekordów do tabeli wypozyczone_pozycje
insert into wypozyczone_pozycje (id_egz, id_wyp)
values 
	(5, 1), 
	(4, 2),
	(1, 3),
	(3, 5),
	(2, 4)
	;

select * from poziom;
select * from puzzle;
select * from gatunek;
select * from gatunek_puzzle;
select * from firma;
select * from firma_puzzle;
select * from recenzja;
select * from ocena;
select * from typ;
select * from egzemplarz;
select * from adres;
select * from pracownik;
select * from klient;
select * from dostawa_typ;
select * from wyp;
select * from wypozyczone_pozycje;



/*
truncate table gatunek_puzzle;
truncate table firma_puzzle;
truncate table wypozyczone_pozycje;
truncate table wyp;
truncate table dostawa_typ;
truncate table ocena;
truncate table recenzja;
truncate table egzemplarz;
truncate table pracownik;
truncate table klient;
truncate table adres;
truncate table typ;
truncate table firma;
truncate table gatunek;
truncate table puzzle;
truncate table poziom;

drop table gatunek_puzzle;
drop table firma_puzzle;
drop table wypozyczone_pozycje;
drop table wyp;
drop table dostawa_typ;
drop table ocena;
drop table recenzja;
drop table egzemplarz;
drop table pracownik;
drop table klient;
drop table adres;
drop table typ;
drop table firma;
drop table gatunek;
drop table puzzle;
drop table poziom;
*/
