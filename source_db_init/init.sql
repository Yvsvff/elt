-- Drop tables if they exist
DROP TABLE IF EXISTS film_actors, film_category, film, actor, users;

-- Users table
CREATE TABLE users (
	id SERIAL PRIMARY KEY,
	username VARCHAR(100),
	email VARCHAR(255),
	signup_date DATE
);

INSERT INTO users (username, email, signup_date) VALUES
('alice', 'alice@example.com', '2022-01-01'),
('bob', 'bob@example.com', '2022-02-15'),
('charlie', NULL, '2022-03-10'),
('dave', 'dave[at]example.com', NULL),
('eve', 'eve@example.com', '2022-05-20');

-- Film table
CREATE TABLE film (
	id SERIAL PRIMARY KEY,
	title VARCHAR(255),
	release_year INT,
	rating FLOAT
);

INSERT INTO film (title, release_year, rating) VALUES
('The Matrix', 1999, 8.7),
('Inception', 2010, 8.8),
('Pulp Fiction', 1994, 8.9),
('The Room', 2003, 3.7),
('Parasite', 2019, 8.6),
('No Title', NULL, NULL);

-- Film Category table
CREATE TABLE film_category (
	id SERIAL PRIMARY KEY,
	film_id INT,
	category VARCHAR(100),
	FOREIGN KEY (film_id) REFERENCES film(id)
);

INSERT INTO film_category (film_id, category) VALUES
(1, 'Sci-Fi'),
(2, 'Action'),
(3, 'Crime'),
(4, 'Drama'),
(5, 'Thriller'),
(6, NULL);

-- Actor table
CREATE TABLE actor (
	id SERIAL PRIMARY KEY,
	name VARCHAR(255)
);

INSERT INTO actor (name) VALUES
('Keanu Reeves'),
('Leonardo DiCaprio'),
('John Travolta'),
('Tommy Wiseau'),
('Song Kang-ho'),
('Unknown');

-- Film_Actors table
CREATE TABLE film_actors (
	film_id INT,
	actor_id INT,
	PRIMARY KEY (film_id, actor_id),
	FOREIGN KEY (film_id) REFERENCES film(id),
	FOREIGN KEY (actor_id) REFERENCES actor(id)
);

INSERT INTO film_actors (film_id, actor_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(1, 2), -- multiple actors per film
(2, 1);

-- Create a movies table
CREATE TABLE movies (
	id SERIAL PRIMARY KEY,
	title VARCHAR(255),
	release_year INT,
	genre VARCHAR(100),
	director VARCHAR(255),
	rating FLOAT
);

-- Insert raw, messy movie data
INSERT INTO movies (title, release_year, genre, director, rating) VALUES
('The Matrix', 1999, 'Sci-Fi', 'Lana Wachowski', 8.7),
('Inception', 2010, 'Action', 'Christopher Nolan', 8.8),
('Pulp Fiction', 1994, 'Crime', 'Quentin Tarantino', 8.9),
('The Room', 2003, 'Drama', 'Tommy Wiseau', 3.7),
('Parasite', 2019, 'Thriller', 'Bong Joon-ho', 8.6),
('Amélie', 2001, 'Romantic Comedy', 'Jean-Pierre Jeunet', 8.3),
('Spirited Away', 2001, 'Animation', 'Hayao Miyazaki', 8.6),
('???', NULL, '', '', NULL),
('Star Wars: Episode IV - A New Hope', 1977, 'Sci-Fi', 'George Lucas', 8.6),
('The Godfather', 1972, 'Crime', 'Francis Ford Coppola', 9.2),
('Some Movie', 2025, NULL, NULL, 5.0),
('No Title', 2022, 'Unknown', 'Unknown', NULL),
('The Matrix', 1999, 'Sci-Fi', 'Lana Wachowski', 8.7), -- duplicate
('Inception', 2010, 'Action', 'Christopher Nolan', 8.8), -- duplicate
('Random', 0, '???', '', 0.0);
