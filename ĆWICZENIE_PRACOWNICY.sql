#1. Stwórz Bazę Pracownicy
CREATE DATABASE PRACOWNICY;
#2. Stwórz Tabelę Pracownicy z pięcioma kolumnami, a także dobierz i ustaw dla każdej CONSTRAINTS:
CREATE table PRACOWNICY(
ID INT PRIMARY KEY auto_increment NOT NULL,
IMIĘ TEXT,
NAZWISKO TEXT,
WIEK INTEGER,
KURS TEXT);
#3. Każdą tabelę uzupełnij danymi z tabeli z załącznika.
INSERT INTO PRACOWNICY (IMIĘ,NAZWISKO,WIEK,KURS) VALUES
('Anna', 'NOWAK', 34, 'DS.'),
('Roman', 'KOWALSKI', 42, 'DS.'),
('Tomasz', 'WIŚNIEWSKI', 33, 'DS.'),
('Agata', 'WÓJCIK', 43, 'DS.'),
('Elżbieta', 'KOWALCZYK', 28, 'Java'),
('Przemysław', 'KAMIŃSKI', 34, 'Java'),
('Robert', 'LEWANDOWSKI', 35, 'Java'),
('Radosław', 'ZIELIŃSKI', 38, 'Java'),
('Anna', 'WOŹNIAK', 26, 'Java'),
('Robert', 'SZYMAŃSKI', 34, 'Java'),
('Radosław', 'DĄBROWSKI', 35, 'UX'),
('Robert', 'KOZŁOWSKI', 38, 'UX'),
('Joanna', 'MAZUR', 26, 'UX'),
('Radosław', 'JANKOWSKI', 27, 'UX'),
('Patryk', 'LEWANDOWSKI', 28, 'Tester'),
('Patryk', 'ZIELIŃSKI', 28, 'Tester'),
('Andrzej', 'WOŹNIAK', 31, 'Tester'),
('Andrzej', 'LEWANDOWSKI', 30, 'Tester'),
('Roman', 'ZIELIŃSKI', 39, 'Tester'),
('Ewa', 'WOŹNIAK', 31, 'Tester');
#4. Wyświetl listę pracowników starszych niż 30 lat.
SELECT*
FROM pracownicy
WHERE WIEK>30;
#5. Wyświetl listę pracowników młodszych niż 30 lat.
SELECT*
FROM pracownicy
WHERE WIEK<30;
#6. Wyświetl listę pracowników, których nazwisko zaczyna się na „K” i kończy na „ki”
SELECT*
FROM pracownicy
WHERE NAZWISKO LIKE 'K%ki';
#7. Zmień nazwę kolumny „ID” na „NR”
ALTER TABLE PRACOWNICY CHANGE COLUMN ID NR INT;
#8. Wyświetl pozycje, w których są puste pola.
SELECT*
FROM pracownicy
WHERE IMIĘ IS NULL
   OR NAZWISKO IS NULL
   OR WIEK IS NULL
   OR KURS IS NULL;
#9. Wyświetl wszystkich pracowników z kursu „Java”.
SELECT*
FROM PRACOWNICY
WHERE KURS='JAVA';