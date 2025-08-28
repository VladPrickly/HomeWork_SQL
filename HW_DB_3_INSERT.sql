INSERT INTO Musicians (Musician_name)
VALUES ('Madonna'),
('Louis Armstrong'), 
('Bon Jovi'),
('The Rolling Stones'),
('Helloween'),
('Scorpions');

INSERT INTO Genres (Genres_name)
VALUES ('Pop'),
('Jazz'), 
('Rock'),
('Metall');

INSERT INTO Albums (Albums_name, Albums_year)
VALUES ('Something to Remember', 1995),
('All Time Best', 1964), 
('Crush', 2000),
('Aftermath', 1966),
('Chameleon', 1993),
('Unbreakable', 2020);

INSERT INTO Songs (Songs_name, Songs_duration, Albums_id)
VALUES ('You’ll See', 289, 1),
('Hello, Dolly!', 147, 2), 
('It’s My Life', 226, 3),
('Paint It, Black', 197, 4),
('Windmill', 314, 5),
('Keeper of the Seven Keys', 780, 5),
('Maybe I Maybe You', 322, 6),
('Lorelei', 248, 6);

INSERT INTO Collections_of_songs (Collection_name, Collection_year)
VALUES 
('Freedom', 1995),
('Wind of change', 1999), 
('Happy holyday', 2004),
('New World', 2016);

INSERT INTO MusiciansGenres (Musician_id, Genres_id)
VALUES (1,1),
(2,2),
(3,3),
(4,3),
(5,4),
(6,3),
(6,4);

INSERT INTO MusiciansAlbums (Musician_id, Albums_id)
VALUES (1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6);

INSERT INTO CollectionSongs (Collection_id, Songs_id)
VALUES (1,2),
(1,7),
(2,4),
(2,5),
(3,3),
(3,6),
(4,1),
(4,6);

