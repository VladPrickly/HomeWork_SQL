CREATE TABLE IF NOT EXISTS Genres (
	Genres_id SERIAL PRIMARY KEY,
	Genres_name VARCHAR(40) NOT NULL
);

CREATE TABLE IF NOT EXISTS Musicians (
	Musician_id SERIAL PRIMARY KEY,
	Musician_name VARCHAR(80) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS MusiciansGenres (
	Musician_id INTEGER REFERENCES Musicians(Musician_id),
	Genres_id INTEGER REFERENCES Genres(Genres_id),
	CONSTRAINT pk PRIMARY KEY (Musician_id, Genres_id)
);

CREATE TABLE IF NOT EXISTS Albums (
	Albums_id SERIAL PRIMARY KEY,
	Albums_name VARCHAR(80) UNIQUE NOT NULL,
	Albums_year INTEGER
);

CREATE TABLE IF NOT EXISTS MusiciansAlbums (
	Musician_id INTEGER REFERENCES Musicians(Musician_id),
	Albums_id INTEGER REFERENCES Albums(Albums_id),
	CONSTRAINT pk2 PRIMARY KEY (Musician_id, Albums_id)
);

CREATE TABLE IF NOT EXISTS Songs (
	Songs_id SERIAL PRIMARY KEY,
	Songs_name VARCHAR(80) UNIQUE NOT NULL,
	Songs_duration INTEGER,
	Albums_id INTEGER REFERENCES Albums(Albums_id),
	CHECK(Songs_duration BETWEEN 1 AND 900)
);

CREATE TABLE IF NOT EXISTS Collections_of_songs (
	Collection_id SERIAL PRIMARY KEY,
	Collection_name VARCHAR(80) UNIQUE NOT NULL,
	Collection_year INTEGER
);

CREATE TABLE IF NOT EXISTS CollectionSongs (
	Collection_id INTEGER REFERENCES Collections_of_songs(Collection_id),
	Songs_id INTEGER REFERENCES Songs(Songs_id),
	CONSTRAINT pk3 PRIMARY KEY (Collection_id, Songs_id)
);

