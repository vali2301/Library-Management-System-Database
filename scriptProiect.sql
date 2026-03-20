

CREATE TABLE EDITURA (
    editura_id INT PRIMARY KEY,
    nume_editura VARCHAR2(50) NOT NULL UNIQUE,
    adresa VARCHAR2(100),
    an_infiintare INT CHECK (an_infiintare > 0)
);

CREATE TABLE DISTRIBUITOR (
    distribuitor_id INT PRIMARY KEY,
    nume VARCHAR2(50) NOT NULL,
    telefon VARCHAR2(15) NOT NULL,
    email VARCHAR2(50) UNIQUE,
    adresa VARCHAR2(100)
);

CREATE TABLE AUTOR (
    autor_id INT PRIMARY KEY,
    nume VARCHAR2(30) NOT NULL,
    prenume VARCHAR2(30) NOT NULL,
    nationalitate VARCHAR2(30)
);

CREATE TABLE CITITOR (
    cititor_id INT PRIMARY KEY,
    nume VARCHAR2(30) NOT NULL,
    prenume VARCHAR2(30) NOT NULL,
    telefon VARCHAR2(15) NOT NULL,
    CNP CHAR(13) NOT NULL UNIQUE,
    data_inscriere DATE NOT NULL
);

CREATE TABLE BIBLIOTECAR (
    bibliotecar_id INT PRIMARY KEY,
    nume VARCHAR2(30) NOT NULL,
    prenume VARCHAR2(30) NOT NULL,
    telefon VARCHAR2(15),
    email VARCHAR2(50) UNIQUE,
    data_angajare DATE NOT NULL
);

CREATE TABLE CARTE (
    carte_id INT PRIMARY KEY,
    titlu VARCHAR2(100) NOT NULL,
    an_aparitie INT CHECK (an_aparitie > 0),
    nr_pagini INT CHECK (nr_pagini > 0),
    gen_literar VARCHAR2(30),
    distribuitor_id INT NOT NULL,
    editura_id INT NOT NULL,
    FOREIGN KEY (distribuitor_id) REFERENCES DISTRIBUITOR(distribuitor_id),
    FOREIGN KEY (editura_id) REFERENCES EDITURA(editura_id)
);

CREATE TABLE EXEMPLAR (
    exemplar_id INT PRIMARY KEY,
    cod_inventar VARCHAR2(20) NOT NULL UNIQUE,
    stare VARCHAR2(20) NOT NULL CHECK (stare IN ('NOU', 'UZAT', 'DETERIORAT')),
    numar_raft INT CHECK (numar_raft > 0),
    carte_id INT NOT NULL,
    bibliotecar_id INT NOT NULL,
    FOREIGN KEY (carte_id) REFERENCES CARTE(carte_id) ON DELETE CASCADE,
    FOREIGN KEY (bibliotecar_id) REFERENCES BIBLIOTECAR(bibliotecar_id)
);

CREATE TABLE IMPRUMUT (
    exemplar_id INT,
    cititor_id INT,
    data_imprumut DATE NOT NULL,
    data_scadenta DATE NOT NULL,
    CHECK (data_scadenta >= data_imprumut),
    PRIMARY KEY (exemplar_id, cititor_id),
    FOREIGN KEY (exemplar_id) REFERENCES EXEMPLAR(exemplar_id) ON DELETE CASCADE,
    FOREIGN KEY (cititor_id) REFERENCES CITITOR(cititor_id) ON DELETE CASCADE
);

CREATE TABLE CARTE_AUTOR (
    carte_id INT,
    autor_id INT,
    PRIMARY KEY (carte_id, autor_id),
    FOREIGN KEY (carte_id) REFERENCES CARTE(carte_id) ON DELETE CASCADE,
    FOREIGN KEY (autor_id) REFERENCES AUTOR(autor_id) ON DELETE CASCADE
);


-- EDITURA
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (1, 'Humanitas', 'Bucuresti', 1990);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (2, 'Polirom', 'Iasi', 1995);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (3, 'Nemira', 'Bucuresti', 1991);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (4, 'Litera', 'Bucuresti', 1989);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (5, 'Curtea Veche', 'Bucuresti', 1998);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (6, 'RAO', 'Bucuresti', 1993);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (7, 'Corint', 'Bucuresti', 1994);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (8, 'Art', 'Bucuresti', 2001);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (9, 'Treira', 'Oradea', 1992);
INSERT INTO EDITURA (editura_id, nume_editura, adresa, an_infiintare)
VALUES (10, 'Paralela 45', 'Pitesti', 1994);

-- DISTRIBUITOR
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (1, 'Libris', '0722123456', 'contact@libris.ro', 'Brasov');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (2, 'Elefant', '0731123457', 'suport@elefant.ro', 'Bucuresti');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (3, 'Carturesti', '0721998800', 'info@carturesti.ro', 'Bucuresti');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (4, 'Direct Book', '0722111222', 'office@db.ro', 'Cluj');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (5, 'Bookzone', '0731005006', 'comenzi@bz.ro', 'Bucuresti');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (6, 'Grup Art', '0721224101', 'comenzi@art.ro', 'Bucuresti');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (7, 'Centrul Carte', '0744555666', 'dist@cc.ro', 'Timisoara');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (8, 'Logistic Book', '0755999888', 'log@lbook.ro', 'Iasi');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (9, 'Global Books', '0721333445', 'sales@gb.ro', 'Ilfov');
INSERT INTO DISTRIBUITOR (distribuitor_id, nume, telefon, email, adresa)
VALUES (10, 'EuroPress', '0788123123', 'contact@ep.ro', 'Constanta');

-- AUTOR
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (1, 'Shakespeare', 'William', 'Britanica');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (2, 'Eminescu', 'Mihai', 'Romana');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (3, 'Dante', 'Alighieri', 'Italiana');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (4, 'Hemingway', 'Ernest', 'Americana');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (5, 'Tolstoi', 'Lev', 'Rusa');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (6, 'Twain', 'Mark', 'Americana');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (7, 'Hugo', 'Victor', 'Franceza');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (8, 'Kafka', 'Franz', 'Austriaca');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (9, 'Creanga', 'Ion', 'Romana');
INSERT INTO AUTOR (autor_id, nume, prenume, nationalitate)
VALUES (10, 'Orwell', 'George', 'Britanica');

-- BIBLIOTECAR
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (1, 'Popescu', 'Ionut', '0721111222', 'p.ionut@gmail.com', TO_DATE('2015-05-10', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (2, 'Ionescu', 'Elena', '0745222333', 'i.elena@gmail.com', TO_DATE('2016-08-20', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (3, 'Dumitru', 'Andrei', '0766333444', 'd.andrei@gmail.com', TO_DATE('2018-01-15', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (4, 'Stoica', 'Anca', '0723444555', 's.anca@gmail.com', TO_DATE('2020-11-02', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (5, 'Radu', 'Mihai', '0733555666', 'r.mihai@gmail.com', TO_DATE('2012-03-30', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (6, 'Mihai', 'Lucia', '0740666777', 'm.lucia@gmail.com', TO_DATE('2021-06-10', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (7, 'Constantin', 'Dan', '0755777888', 'c.dan@gmail.com', TO_DATE('2019-09-25', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (8, 'Lupu', 'Oana', '0767888999', 'l.oana@gmail.com', TO_DATE('2014-12-12', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (9, 'Nistor', 'Marius', '0732999000', 'n.marius@gmail.com', TO_DATE('2017-02-28', 'YYYY-MM-DD'));
INSERT INTO BIBLIOTECAR (bibliotecar_id, nume, prenume, telefon, email, data_angajare)
VALUES (10, 'Albu', 'Elena', '0722101010', 'a.elena@gmail.com', TO_DATE('2022-04-01', 'YYYY-MM-DD'));

-- CITITOR
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (1, 'Vasile', 'Dan', '0711222333', '1960523123457', TO_DATE('2023-01-10', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (2, 'Marin', 'Ana', '0722333444', '2920202123492', TO_DATE('2023-02-15', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (3, 'Lupu', 'Ion', '0733444555', '1850415123464', TO_DATE('2023-03-20', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (4, 'Ganea', 'Maria', '0744555666', '2950808123428', TO_DATE('2023-04-25', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (5, 'Micu', 'Paul', '0755666777', '5010721123476', TO_DATE('2023-05-30', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (6, 'Dinu', 'Elena', '0766777888', '6020606123415', TO_DATE('2023-06-05', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (7, 'Sava', 'George', '0777888999', '1930101123489', TO_DATE('2023-07-10', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (8, 'Rusu', 'Cristina', '0788999000', '2940927123421', TO_DATE('2023-08-15', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (9, 'Enache', 'Victor', '0712123123', '5010315123498', TO_DATE('2023-09-20', 'YYYY-MM-DD'));
INSERT INTO CITITOR (cititor_id, nume, prenume, telefon, CNP, data_inscriere)
VALUES (10, 'Sandu', 'Ioana', '0723123123', '6021118123462', TO_DATE('2023-10-25', 'YYYY-MM-DD'));

-- CARTE
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (1, 'Hamlet', 1603, 160, 'Tragedie', 1, 1);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (2, 'Poezii', 1884, 300, 'Poezie', 2, 1);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (3, 'Divina Comedie', 1320, 500, 'Epica', 3, 2);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (4, 'Batranul si marea', 1952, 127, 'Nuvela', 1, 6);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (5, 'Razboi si pace', 1869, 1200, 'Istoric', 5, 6);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (6, 'Aventurile lui Tom Sawyer', 1876, 274, 'Aventura', 4, 3);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (7, 'Mizerabilii', 1862, 1400, 'Clasic', 3, 7);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (8, 'Metamorfoza', 1915, 80, 'Absurd', 8, 8);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (9, 'Amintiri din copilarie', 1881, 150, 'Autobiografic', 9, 6);
INSERT INTO CARTE (carte_id, titlu, an_aparitie, nr_pagini, gen_literar, distribuitor_id, editura_id)
VALUES (10, '1984', 1949, 328, 'Dystopian', 10, 3);

-- EXEMPLAR
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (1, 'INV-SH-01', 'NOU', 1, 1, 1);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (2, 'INV-EM-01', 'UZAT', 2, 2, 2);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (3, 'INV-DA-01', 'NOU', 3, 3, 1);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (4, 'INV-HE-01', 'DETERIORAT', 4, 4, 3);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (5, 'INV-TO-01', 'NOU', 5, 5, 4);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (6, 'INV-TW-01', 'UZAT', 6, 6, 1);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (7, 'INV-HU-01', 'NOU', 7, 7, 5);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (8, 'INV-KA-01', 'NOU', 8, 8, 6);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (9, 'INV-CR-01', 'UZAT', 9, 9, 7);
INSERT INTO EXEMPLAR (exemplar_id, cod_inventar, stare, numar_raft, carte_id, bibliotecar_id)
VALUES (10, 'INV-OR-01', 'NOU', 10, 10, 1);

-- IMPRUMUT
INSERT INTO IMPRUMUT (exemplar_id, cititor_id, data_imprumut, data_scadenta)
VALUES (1, 1, TO_DATE('2024-01-05', 'YYYY-MM-DD'), TO_DATE('2024-01-19', 'YYYY-MM-DD'));
INSERT INTO IMPRUMUT (exemplar_id, cititor_id, data_imprumut, data_scadenta)
VALUES (3, 2, TO_DATE('2024-01-06', 'YYYY-MM-DD'), TO_DATE('2024-01-20', 'YYYY-MM-DD'));
INSERT INTO IMPRUMUT (exemplar_id, cititor_id, data_imprumut, data_scadenta)
VALUES (5, 3, TO_DATE('2024-01-10', 'YYYY-MM-DD'), TO_DATE('2024-01-24', 'YYYY-MM-DD'));
INSERT INTO IMPRUMUT (exemplar_id, cititor_id, data_imprumut, data_scadenta)
VALUES (6, 4, TO_DATE('2024-01-12', 'YYYY-MM-DD'), TO_DATE('2024-01-26', 'YYYY-MM-DD'));
INSERT INTO IMPRUMUT (exemplar_id, cititor_id, data_imprumut, data_scadenta)
VALUES (7, 5, TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2024-01-29', 'YYYY-MM-DD'));

-- CARTE_AUTOR
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (1, 1);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (2, 2);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (3, 3);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (4, 4);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (5, 5);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (6, 6);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (7, 7);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (8, 8);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (9, 9);
INSERT INTO CARTE_AUTOR (carte_id, autor_id)
VALUES (10, 10);


COMMIT;
