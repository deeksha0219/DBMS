CREATE DATABASE librarymanagement;
USE librarymanagement;
CREATE TABLE articles
( ID int,
  author char(15),
  name char(20)
);
desc librarymanagement;

CREATE TABLE books
( id varchar(20),
  name char(14),
  yearpublished int);
  desc books;
  
  CREATE TABLE achedamics
  (subjects char(13),
  department varchar(10),
  semester int);
  desc achedamics;
  
  CREATE TABLE magazines
  ( id varchar(27),
    title char(18),
    publisher char(16)
);
desc magazines;

ALTER TABLE achedamics
ADD subjectcode varchar(6);
desc achedamics;

DROP TABLE articles
  