-- AI generated
-- USERS
INSERT INTO USERS (email, userName, passwordHash, birth) VALUES
('anna@example.com', 'Anna', 'hash_anna_123', '1998-04-12'),
('peter@example.com', 'Peter', 'hash_peter_456', '2002-09-21'),
('lilla@example.com', 'Lilla', 'hash_lilla_789', '1995-01-30'),
('mark@example.com', 'Mark', 'hash_mark_321', '2005-07-15'),
('zsofi@example.com', 'Zsofi', 'hash_zsofi_654', '2010-11-03');

-- ART
INSERT INTO ART (title, preview, audience, bookType, creator) VALUES
('Az elveszett királyság',
 'Egy fiatal kalandor útra kel, hogy megtalálja az elveszett királyságot.',
 'young adult', 'book', 1),

('Törött szavak',
 'Egy versciklus az emberi kapcsolatokról és az elhallgatott érzésekről.',
 'adult', 'poem cycle', 2),

('A csillagok között',
 'Egy különös utazás a galaxis távoli vidékein.',
 'middle grade', 'book', 3),

('Nevetés a sötétben',
 'Rövid, humoros történetek egy szokatlan kisváros lakóiról.',
 'children book', 'book', 4),

('Árnyékba zárva',
 'Egy sötét hangulatú történet titkokról és eltűnésekről.',
 'adult', 'book', 1),

('Tavaszi gondolatok',
 'Rövid versek az évszakokról, az életről és a változásról.',
 'middle grade', 'poem cycle', 5);

-- BOOK_CHAPTERS_AND_POEMS
INSERT INTO BOOK_CHAPTERS_AND_POEMS
(title, content, serialNumber, book) VALUES
('Az indulás',
 'A történet egy kis faluban kezdődik, ahol a főhős különös térképre bukkan.',
 1, 1),

('Az első próba',
 'Az erdő mélyén egy rejtélyes idegennel találkozik.',
 2, 1),

('A királyság nyomában',
 'Az út egyre veszélyesebbé válik.',
 3, 1),

('Első vers',
 'A szavak néha többet mondanak, mint a csend.',
 4, 2),

('Elveszett érzések',
 'A múlt emlékei lassan visszatérnek.',
 5, 2),

('Új kezdet',
 'Minden vég egy új történet kezdete lehet.',
 6, 2),

('Indulás az űrbe',
 'A kis űrhajó elhagyja a Föld légkörét.',
 7, 3),

('Ismeretlen bolygó',
 'Egy különös világ tárul fel az utazók előtt.',
 8, 3),

('A szomszéd',
 'A szomszéd ismét összekeverte a házszámokat.',
 9, 4),

('A furcsa levél',
 'Egy névtelen levél teljesen felforgatja a kisváros életét.',
 10, 5),

('A nyom',
 'A nyomozó egy régi fényképet talál.',
 11, 5),

('Tavaszi reggel',
 'A nap első sugarai új reményt hoznak.',
 12, 6),

('Eső után',
 'Az eső elmossa a tegnap nyomait.',
 13, 6);

-- COMIC
INSERT INTO COMIC
(title, serialNumber, preview, audience, creator) VALUES
('Hősök hétköznapjai', 1,
 'Szuperhősök, akiknek a legnagyobb problémája a hétköznapi élet.',
 'children book', 3),

('Vérhold', 2,
 'Egy kisvárosban minden teliholdkor különös dolgok történnek.',
 'adult', 1),

('A nagy szökés', 3,
 'Három barát megpróbál megszökni egy szigorú bentlakásos iskolából.',
 'young adult', 4),

('Robot és én', 4,
 'Egy gyerek és egy robot különös barátsága.',
 'middle grade', 5);

-- COMIC_CHAPTERS
INSERT INTO COMIC_CHAPTERS
(title, serialNumber, comic) VALUES
('Az első nap', 1, 1),
('A hősök találkoznak', 2, 1),
('A vérhold éjszakája', 3, 2),
('Az eltűnés', 4, 2),
('A terv', 5, 3),
('A szökés', 6, 3),
('Az új barát', 7, 4);

-- COMIC_PAGES
INSERT INTO COMIC_PAGES (serialNumber, comicChapter) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 2),
(5, 2),
(6, 3),
(7, 3),
(8, 3),
(9, 4),
(10, 4),
(11, 5),
(12, 5),
(13, 6),
(14, 6),
(15, 7),
(16, 7);

-- GENRE_SET_ART
INSERT INTO GENRE_SET_ART (genre, art) VALUES
(1, 1),
(5, 1),
(8, 2),
(6, 2),
(9, 3),
(5, 3),
(4, 4),
(3, 5),
(7, 5),
(8, 6);

-- GENRE_SET_COMIC
INSERT INTO GENRE_SET_COMIC (genre, comic) VALUES
(4, 1),
(5, 1),
(3, 2),
(7, 2),
(4, 3),
(5, 3),
(9, 4),
(6, 4);
