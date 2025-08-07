#1. wyświtelić date urodzenia najstarszej osoby

SELECT MIN(d_ur) najstarsza
FROM osoby;


#2. wyświetlić dane najstarszej osoby (imie + nazwisko, data ur)

SELECT INITCAP(nazwisko)||' '||INITCAP(imie1) osoba, d_ur
FROM osoby 
WHERE D_UR = (SELECT MIN(d_ur) FROM osoby);

#3. wyświetlić dane najstarszego mężczyzny (imie + nazwisko, data ur)

SELECT INITCAP(nazwisko)||' '||INITCAP(imie1) osoba, d_ur
FROM osoby 
WHERE plec = 'M' AND D_UR = (SELECT MIN(d_ur) FROM osoby WHERE plec = 'M');

# 2 warunki, bo jak są dwie osoby to wyświelti 2 osoby no i szybsze działanie. w podkwerendzie OBOWIĄZKOWO!!

# 4. najstarsze osoby z każdej płci. jeśli szukamy czegość w całości to nieskorelowana, jeśli w grupach to skorelowana

SELECT plec, INITCAP(nazwisko)||' '||INITCAP(imie1) osoba, d_ur najstarsza
FROM osoby a
WHERE D_UR = (SELECT MIN(d_ur) FROM osoby b WHERE a.plec = b.plec);

#5. osoby z posczególnych wydziałów które AKTUALNIE pobierają największa pensje 

SELECT initcap(nazwa) wydzial, INITCAP(nazwisko)||' '||INITCAP(imie1) osoba,  pensja
FROM osoby o JOIN zatrudnienia z on z.ID_OS = o.ID_OS JOIN wydzialy w ON z.ID_W = w.ID_W
WHERE z.do IS NULL AND pensja = (SELECT MAX(z2.pensja) FROM ZATRUDNIENIA z2 WHERE z.do IS NULL and z2.ID_W = w.ID_W)
ORDER BY 3 DESC;

#6. wyświetlić wydział który aktualnie zatrudnia najwięcej osób

#II sposób widok tymczasowy

WITH liczba_os AS 
(SELECT INITCAP(w.nazwa) wydzial, COUNT(z.id_os) liczba
FROM zatrudnienia z JOIN wydzialy w on z.id_w = w.id_w
WHERE z.do IS NULL
GROUP BY INITCAP(w.nazwa))
SELECT wydzial, liczba
FROM liczba_os
WHERE liczba = (SELECT MAX(liczba) FROM liczba_os);

#I sposób. Widok zwykły

CREATE OR REPLACE VIEW liczba_os AS
SELECT INITCAP(w.nazwa) wydzial, COUNT(z.id_os) liczba
FROM zatrudnienia z JOIN wydzialy w on z.id_w = w.id_w
WHERE z.do IS NULL
GROUP BY INITCAP(w.nazwa);

SELECT wydzial, liczba
FROM liczba_os
WHERE liczba = (SELECT MAX(liczba) FROM liczba_os);

#7. dla poszczególnych wydziałów wyświetlić tę płeć z której aktualnie więcej osób jest zatrudnionych

WITH liczba_os AS (
SELECT o.plec plec, COUNT(o.id_os) liczba_os, INITCAP(w.nazwa) wydzial
FROM osoby o JOIN zatrudnienia z on z.ID_OS = o.ID_OS JOIN wydzialy w ON z.ID_W = w.ID_W
WHERE z.do IS NULL
GROUP BY INITCAP(w.nazwa), plec)
SELECT wydzial, plec, liczba_os
FROM liczba_os los1
WHERE liczba_os = (SELECT MAX(liczba_os)FROM liczba_os los2 WHERE los1.wydzial = los2.wydzial)
ORDER BY 1 DESC);


CREATE VIEW liczba_os AS (
SELECT o.plec plec, COUNT(o.id_os) liczba_os, INITCAP(w.nazwa) wydzial
FROM osoby o JOIN zatrudnienia z on z.ID_OS = o.ID_OS JOIN wydzialy w ON z.ID_W = w.ID_W
WHERE z.do IS NULL
GROUP BY INITCAP(w.nazwa), plec)

SELECT wydzial, plec, liczba_os
FROM liczba_os los1
WHERE liczba_os = (SELECT MAX(los2.liczba_os) FROM liczba_os los2 WHERE los1.wydzial = los2.wydzial)
ORDER BY 1 DESC;




