-- Add more seed data to all tables
-- Version: 4.0
-- Description: Adds 2 more rows to each table for additional testing data

-- Insert 2 more authors
INSERT INTO author (name, country) VALUES
('Peshala Liyanage', 'Sri Lanka');

-- Insert 2 more books
INSERT INTO book (title, publication_year, author_id, publisher_id, genre_id) VALUES
('Story of me', 2025, 10, 8, 8);
