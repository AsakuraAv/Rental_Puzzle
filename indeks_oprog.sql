/*
use myDB;
go
*/

create view ViewSredniaOcenaWydarzen as
select 
    e.id_puzzle,
    avg(o.wartosc) as SredniaOcena
	from egzemplarz e
		join recenzja r on e.id_egz = r.id_egz
		join ocena o on r.id_recenzja = o.id_recenzja
			group by e.id_egz, e.id_puzzle;

GO

/*
select id_puzzle, SredniaOcena from ViewSredniaOcenaWydarzen;
drop view ViewSredniaOcenaWydarzen;
*/

create view ViewIloscPuzzle as
select
	e.id_egz,
	pz.id_poziom,
	count(p.id_puzzle) as IloscPuzzle
	from egzemplarz e
		join puzzle p on e.id_puzzle = p.id_puzzle
		join poziom pz on p.id_poziom = pz.id_poziom
			group by e.id_egz, pz.id_poziom;
go

/*
select id_poziom, IloscPuzzle from ViewIloscPuzzle;
drop view ViewIloscPuzzle;
*/

create function FnLiczbaWypozyczonychPuzzle(@id_wyp int)
returns int
as
begin
	return (select count(*) from wypozyczone_pozycje where id_wyp = @id_wyp);
end
go

/*
select dbo.FnLiczbaWypozyczonychPuzzle(2);
drop function dbo.FnLiczbaWypozyczonychPuzzle;
*/

create function FnDochodZWypozyczania(@id_egz int)
returns decimal(10,2)
as
begin
	declare @czastok int;
	select @czastok = datediff(dd, data_wyp, data_zwrotu)
		from wyp
			where id_wyp in (select id_wyp from wypozyczone_pozycje where id_egz = @id_egz);
	declare @dochod decimal(10,2);
	select @dochod = cena_za_dzien * @czastok 
		from egzemplarz
			where id_egz = @id_egz;
					return @dochod;
end
go

/*
select dbo.FnDochodZWypozyczania(3);
drop function dbo.FnDochodZWypozyczania;
*/

create procedure ProcDodaniaPuzzle
	@tytul nvarchar(50), @opis nvarchar(50), @id_poziom int,
	@data_zakupu datetime, @dostepnosc nvarchar(10), @cena_za_dzien int, @id_typ int
		as
		begin
			insert into puzzle (tytul, opis, id_poziom)
			values
				(@tytul, @opis, @id_poziom);

			declare @id_puzzle int = scope_identity();

			insert into egzemplarz (id_puzzle, data_zakupu, dostepnosc, cena_za_dzien, id_typ)
			values
				(@id_puzzle, @data_zakupu, @dostepnosc, @cena_za_dzien, @id_typ);
end
go

/*
exec ProcDodaniaPuzzle 'assawawaa', 'edqrs', 3, '2023-12-29', 'tak', 75, 1
drop proc ProcDodaniaPuzzle
*/

create procedure ProcAktualizacjaStatusuPuzzle
	@id_puzzle int,
	@nowy_status nvarchar(10)
		as
		begin
			update egzemplarz
			set dostepnosc = @nowy_status
				where id_puzzle = @id_puzzle;
end
go

/*
exec ProcAktualizacjaStatusuPuzzle 1, 'nie'
drop proc ProcAktualizacjaStatusuPuzzle
*/

create trigger TriggerWeryfikacjaEmailKlient
	on klient
after update
as
begin
	if exists (
		select * from inserted i join klient k
			on k.email = i.email and k.id_klient <> i.id_klient
			)
	begin
		raiserror ('Email musi być unikalny dla każdego klienta.', 16, 1);
		rollback transaction;
		end
end
go

/*
drop trigger TriggerWeryfikacjaEmailKlient
*/

create trigger TriggerWeryfikacjaEmailPracownik
	on pracownik
after update
as
begin
	if exists (
		select * from inserted i join pracownik p
			on p.email = i.email and p.id_pracownik <> i.id_pracownik
			)
	begin
		raiserror ('Email musi być unikalny dla każdego pracownika.', 16, 1);
		rollback transaction;
		end
end
go

/*
drop trigger TriggerWeryfikacjaEmailPracownik
*/

create trigger TriggerAutomatyczneTworzenieEgzemplarzu
	on puzzle
after insert
as
begin
	insert into egzemplarz(id_puzzle)
	select id_puzzle from inserted;
end
go

/*
drop trigger TriggerAutomatyczneTworzenieEgzemplarzu
*/

create trigger TriggerUsuwaniePuzzle
	on puzzle
after delete 
as
begin
	delete from egzemplarz
		where id_puzzle in (select id_puzzle from deleted);
end
go

/*
drop trigger TriggerUsuwaniePuzzle
*/

/*
create trigger TriggerUsunKlienta
	on klient
after delete
as
begin
	delete from wyp
		where id_klient in
			(select id_klient from deleted)
end
go
*/

/*
drop trigger TriggerUsunKlienta
*/

create trigger TriggerAktualizacjiCenyNaSwieta
	on egzemplarz
after update
as
begin
	update egzemplarz
		set cena_za_dzien = cena_za_dzien * 0.5
			where month (getdate()) = 1;
end;
go

/*
drop trigger TriggerAktualizacjiCenuNaSwiata;
*/