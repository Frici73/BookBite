CREATE DATABASE BOOKBITE CHARACTER SET UTF8;
USE BOOKBITE;

CREATE TABLE GENRES(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genreName VARCHAR(30)
);

CREATE TABLE USERS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) UNIQUE,
    userName VARCHAR(50),
    passwordHash VARCHAR(255),
    img MEDIUMBLOB,
    birth DATE
);

CREATE TABLE ART(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(60),
    preview TEXT,
    audience ENUM('children book', 'middle grade', 'young adult', 'adult'),
    bookType ENUM('book', 'poem cycle'),
    creator int,
        CONSTRAINT fk_User
        FOREIGN KEY (creator)
        REFERENCES USERS(id)
);

CREATE TABLE BOOK_CHAPTERS_AND_POEMS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(60),
    content MEDIUMTEXT,
    serialNumber SMALLINT UNIQUE,
    book int,
        CONSTRAINT fk_art
        FOREIGN KEY (book)
        REFERENCES ART(id)
);

CREATE TABLE COMIC(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(60),
    serialNumber SMALLINT UNIQUE,
    preview TEXT,
    audience ENUM('children book', 'middle grade', 'young adult', 'adult'),
    creator int,
        CONSTRAINT fk_User
        FOREIGN KEY (creator)
        REFERENCES USERS(id)
);

CREATE TABLE COMIC_CHAPTERS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(60),
    serialNumber SMALLINT UNIQUE,
    comic int,
        CONSTRAINT fk_comic
        FOREIGN KEY (comic)
        REFERENCES COMIC(id)
);

CREATE TABLE COMIC_PAGES(
    id INT PRIMARY KEY AUTO_INCREMENT,
    serialNumber SMALLINT UNIQUE,
    comicChapter INT,
        CONSTRAINT fk_comic_chapters
        FOREIGN KEY (comicChapter)
        REFERENCES COMIC_CHAPTERS(id)
);

CREATE TABLE GENRE_SET_COMIC(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genre INT,
        CONSTRAINT fk_genre
        FOREIGN KEY (genre)
        REFERENCES GENRES(id),
    comic INT,
        CONSTRAINT fk_comic
        FOREIGN KEY (comic)
        REFERENCES COMIC(id)
);

CREATE TABLE GENRE_SET_ART(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genre INT,
        CONSTRAINT fk_genre
        FOREIGN KEY (genre)
        REFERENCES GENRES(id),
    art INT,
        CONSTRAINT fk_art
        FOREIGN KEY (art)
        REFERENCES ART(id)
);
