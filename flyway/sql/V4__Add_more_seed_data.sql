-- Add more seed data to all tables
-- Version: 4.0
-- Description: Adds 2 more rows to each table for additional testing data

-- Insert 2 more authors
INSERT INTO author (name, country) VALUES
('Margaret Atwood', 'Canada'),
('Kazuo Ishiguro', 'Japan');

-- Insert 2 more publishers
INSERT INTO publisher (name, city) VALUES
('Doubleday', 'New York'),
('Knopf', 'New York');

-- Insert 2 more genres
INSERT INTO genre (name, description) VALUES
('Dystopian Fiction', 'Fiction set in a dystopian society with oppressive social control'),
('Speculative Fiction', 'Fiction that explores alternative realities and possibilities');

-- Insert 2 more books
INSERT INTO book (title, publication_year, author_id, publisher_id, genre_id) VALUES
('The Handmaid''s Tale', 1985, 9, 9, 9),
('Never Let Me Go', 2005, 10, 10, 10);
