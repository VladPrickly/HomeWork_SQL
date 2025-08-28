-- Название и продолжительность самого длительного трека.

SELECT Songs_duration, Songs_name
FROM Songs
WHERE Songs_duration = (SELECT MAX(Songs_duration) FROM Songs);


-- Название треков, продолжительность которых не менее 3,5 минут (= 210 секунд).

SELECT Songs_duration, Songs_name
FROM Songs
WHERE Songs_duration >= 210;


-- Названия сборников, вышедших в период с 2018 по 2020 год включительно.

SELECT Collection_name, Collection_year
FROM Collections_of_songs
WHERE Collection_year BETWEEN 2018 AND 2020;


-- Исполнители, чьё имя состоит из одного слова.

SELECT Musician_name
FROM Musicians
WHERE Musician_name NOT LIKE '% %';


-- Название треков, которые содержат слово «мой» или «my».

SELECT Songs_name
FROM Songs
WHERE Songs_name LIKE '%my%';


--Количество исполнителей в каждом жанре.

SELECT g.Genres_name, COUNT(m.Musician_name)
FROM Genres g
LEFT JOIN MusiciansGenres mg ON mg.Genres_id = g.Genres_id
LEFT JOIN Musicians m ON m.Musician_id = mg.Musician_id
GROUP BY g.Genres_name
HAVING COUNT(DISTINCT m.Musician_name)  >= 1
ORDER BY g.Genres_name;


--Количество треков, вошедших в альбомы 2019–2020 годов.

SELECT COUNT(Songs_name) 
FROM Songs s
LEFT JOIN Albums a ON a.Albums_id = s.Albums_id
WHERE Albums_year >= 2019 AND Albums_year <= 2020;


--Средняя продолжительность треков по каждому альбому.

SELECT a.Albums_name, AVG(Songs_duration)
FROM Songs s 
LEFT JOIN Albums a ON a.Albums_id = s.Albums_id
GROUP BY a.Albums_name
ORDER BY AVG(Songs_duration)


--Все исполнители, которые не выпустили альбомы в 2020 году.

SELECT m.Musician_name
FROM Musicians m
LEFT JOIN MusiciansAlbums ma ON ma.Musician_id = m.Musician_id
LEFT JOIN Albums a ON a.Albums_id = ma.Albums_id
WHERE Albums_year != 2020;


--Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами  - выбрал 'Helloween').

SELECT Collection_name
FROM Collections_of_songs cs
LEFT JOIN CollectionSongs c ON cs.Collection_id = c.Collection_id
LEFT JOIN Songs s ON s.Songs_id = c.Songs_id
LEFT JOIN Albums a ON a.Albums_id = s.Albums_id
LEFT JOIN MusiciansAlbums ma ON ma.Albums_id = a.Albums_id
LEFT JOIN Musicians m ON m.Musician_id = ma.Musician_id
WHERE m.Musician_name LIKE 'Hel%';
