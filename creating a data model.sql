CREATE TABLE Czytelnik(
  nr_karty CHAR(5) CONSTRAINT czytelnik_pk PRIMARY KEY,
  nazwisko varchar2(50) CONSTRAINT czyt_nazwisko_nn NOT NULL,
  imie varchar2(50) CONSTRAINT czyt_imie_nn NOT NULL,
  pesel varchar2(11) CONSTRAINT pesel_nn NOT NULL CONSTRAINT czyt_pesel_u UNIQUE,
  data_ur DATE CONSTRAINT czyt_dataur_nn NOT NULL,
  plec CHAR(1) CONSTRAINT plec_nn NOT NULL,
  telefon CHAR(7),
  
  CONSTRAINT plec_ch CHECK (plec IN('K', 'M')),
  CONSTRAINT czyt_nr_karty_ch CHECK(SUBSTR(nr_karty,1,1) BETWEEN 'A' AND 'Z' 
  AND SUBSTR(nr_karty,2,1)BETWEEN 'A' AND 'Z' 
  AND SUBSTR(nr_karty,3,1) BETWEEN '0' AND '9'
  AND SUBSTR(nr_karty,4,1) BETWEEN '0' AND '9' 
  AND SUBSTR(nr_karty,5,1) BETWEEN '0' AND '9'),
  
  CONSTRAINT czyt_pesel_ch CHECK(SUBSTR(pesel,1,1) BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,2,1)BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,3,1) BETWEEN '0' AND '9'
  AND SUBSTR(pesel,4,1) BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,5,1) BETWEEN '0' AND '9'
  AND SUBSTR(pesel,6,1)BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,7,1) BETWEEN '0' AND '9'
  AND SUBSTR(pesel,8,1) BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,9,1) BETWEEN '0' AND '9'
  AND SUBSTR(pesel,10,1)BETWEEN '0' AND '9' 
  AND SUBSTR(pesel,11,1) BETWEEN '0' AND '9')
);

CREATE TABLE pracownik(
  nr_pracownika number CONSTRAINT pr_pk PRIMARY KEY,
  nazwisko varchar2(20)CONSTRAINT pr_nazwisko_nn NOT NULL,
  imie varchar2(20) CONSTRAINT pr_imie_nn NOT NULL,
  data_ur DATE CONSTRAINT pr_dataur_nn NOT NULL,
  data_zatr DATE,
  plec CHAR(1) CONSTRAINT pr_plec_ch CHECK (plec IN('K', 'M')),
  szef number,
  CONSTRAINT szef_fk FOREIGN KEY (szef) REFERENCES pracownik(nr_pracownika),
  CONSTRAINT data_ur_ch CHECK (data_zatr > data_ur)
);
--- nr_pracownika i szef muszą mieć te same typy

CREATE TABLE autor(
  id_autor number CONSTRAINT id_autor_pk PRIMARY KEY,
  nazwisko varchar(50) CONSTRAINT nazwisko_autor_nn NOT NULL,
  imie varchar(50) CONSTRAINT imie_autor_nn NOT NULL,
  pseudonim varchar(50),
  data_ur DATE CONSTRAINT dataur_autor_nn NOT NULL,
  data_smierci DATE,
  kraj varchar(20) CONSTRAINT kraj_nn NOT NULL,
  CONSTRAINT dataur_autor_ch CHECK (data_smierci > data_ur)
);

CREATE TABLE ksiazki(
  sygn number CONSTRAINT sygn_pk PRIMARY KEY,
  id_wyd number,
  tytul varchar2(50) CONSTRAINT tytul_nn NOT NULL,
  cena number(4,2) CONSTRAINT ks_cena_ch CHECK(cena>0) CONSTRAINT ks_cena_nn NOT NULL,
  strony number CONSTRAINT strony_ch CHECK(strony>1),
  gatunek varchar2(25) CONSTRAINT gatunek_nn NOT NULL,
  CONSTRAINT gatunek_ch CHECK(gatunek IN('powieść', 'powieść historyczna', 'dla dzieci', 'wiersze', 'kryminał', 'powieść science','fiction', 'książka naukowa', 'poezja')),
  CONSTRAINT id_wyd_fk FOREIGN KEY (id_wyd) REFERENCES wydawnictwo(kod_wydawcy)
);

CREATE TABLE tworczosc(
  sygn number,
  id_a number,
  debiut CHAR(3) CONSTRAINT debiut_ch CHECK(debiut IN('Tak','Nie')),
  Nobel CHAR(3) CONSTRAINT nobel_ch CHECK(Nobel IN('Tak','Nie')),
  CONSTRAINT sygn_tw_fk FOREIGN KEY(sygn) REFERENCES ksiazki(sygn),
  CONSTRAINT id_a_fk FOREIGN KEY(id_a) REFERENCES autor(id_autor),
  CONSTRAINT tworczosc_pk PRIMARY KEY(sygn, id_a)
);

CREATE TABLE wydawnictwo(
  kod_wydawcy number CONSTRAINT kod_wyd_pk PRIMARY KEY,
  nazwa varchar2(30) CONSTRAINT nazwa_wyd_nn NOT NULL,
  miasto varchar2(30) CONSTRAINT miasto_wyd_nn NOT NULL,
  telefon CHAR(7)
);



CREATE TABLE wypozyczenia(
  nr_wyp number CONSTRAINT wyp_pk PRIMARY KEY,
  sygn number,
  nr_czyt CHAR(5), 
  nr_p number,
  data_w DATE CONSTRAINT data_w_nn NOT NULL,
  data_z DATE,
  kara number(5, 2)  DEFAULT 0 CONSTRAINT kara_ch CHECK(kara>=0),
  CONSTRAINT sygn_fk FOREIGN KEY (sygn) REFERENCES ksiazki(sygn),
  CONSTRAINT nr_czyt_fk FOREIGN KEY (nr_czyt) REFERENCES czytelnik(nr_karty),
  CONSTRAINT nr_p_fk FOREIGN KEY (nr_p) REFERENCES pracownik(nr_pracownika),
  CONSTRAINT data_z_ch CHECK (data_z > data_w),
  
  CONSTRAINT wyp_nrczyt_ch CHECK(SUBSTR(nr_czyt,1,1) BETWEEN 'A' AND 'Z' 
  AND SUBSTR(nr_czyt,2,1)BETWEEN 'A' AND 'Z' 
  AND SUBSTR(nr_czyt,3,1) BETWEEN '0' AND '9'
  AND SUBSTR(nr_czyt,4,1) BETWEEN '0' AND '9' 
  AND SUBSTR(nr_czyt,5,1) BETWEEN '0' AND '9')
);
