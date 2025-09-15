-- Seed data for publishing domain
-- Version: 2.0
-- Description: Populates sample data for testing and development

-- Insert sample authors
INSERT INTO author (name, country) VALUES
('J.K. Rowling', 'United Kingdom'),
('George R.R. Martin', 'United States'),
('Haruki Murakami', 'Japan'),
('Chimamanda Ngozi Adichie', 'Nigeria'),
('Gabriel García Márquez', 'Colombia'),
('Toni Morrison', 'United States'),
('Milan Kundera', 'Czech Republic'),
('Isabel Allende', 'Chile');

-- Insert sample publishers
INSERT INTO publisher (name, city) VALUES
('Penguin Random House', 'New York'),
('HarperCollins', 'New York'),
('Simon & Schuster', 'New York'),
('Macmillan Publishers', 'London'),
('Hachette Book Group', 'Paris'),
('Scholastic Corporation', 'New York'),
('Faber and Faber', 'London'),
('Seix Barral', 'Barcelona');

-- Insert sample books
INSERT INTO book (title, publication_year, author_id, publisher_id) VALUES
('Harry Potter and the Philosopher''s Stone', 1997, 1, 4),
('Harry Potter and the Chamber of Secrets', 1998, 1, 4),
('A Game of Thrones', 1996, 2, 1),
('A Clash of Kings', 1998, 2, 1),
('Norwegian Wood', 1987, 3, 2),
('Kafka on the Shore', 2002, 3, 2),
('Half of a Yellow Sun', 2006, 4, 1),
('Americanah', 2013, 4, 1),
('One Hundred Years of Solitude', 1967, 5, 8),
('Love in the Time of Cholera', 1985, 5, 8),
('Beloved', 1987, 6, 1),
('The Bluest Eye', 1970, 6, 1),
('The Unbearable Lightness of Being', 1984, 7, 3),
('The House of the Spirits', 1982, 8, 1),
('Eva Luna', 1987, 8, 1);
