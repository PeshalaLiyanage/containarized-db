-- Add Genre table and update Book table
-- Version: 3.0
-- Description: Adds genre functionality to the publishing domain

-- Create Genre table
CREATE TABLE IF NOT EXISTS genre (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add genre_id column to Book table
ALTER TABLE book ADD COLUMN IF NOT EXISTS genre_id INTEGER;

-- Add foreign key constraint for genre
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'fk_book_genre' 
        AND table_name = 'book'
    ) THEN
        ALTER TABLE book ADD CONSTRAINT fk_book_genre 
            FOREIGN KEY (genre_id) REFERENCES genre(id) ON DELETE SET NULL;
    END IF;
END $$;

-- Create index for genre_id
CREATE INDEX IF NOT EXISTS idx_book_genre_id ON book(genre_id);

-- Insert sample genres
INSERT INTO genre (name, description) VALUES
('Fantasy', 'Fiction with magical elements and imaginary worlds'),
('Science Fiction', 'Fiction based on imagined future scientific or technological advances'),
('Literary Fiction', 'Fiction that emphasizes literary merit and artistic quality'),
('Historical Fiction', 'Fiction set in the past with historical elements'),
('Mystery', 'Fiction involving a crime or puzzle to be solved'),
('Romance', 'Fiction focusing on romantic relationships'),
('Thriller', 'Fiction designed to keep the reader in suspense'),
('Magical Realism', 'Fiction that combines realistic narrative with magical elements');

-- Update existing books with genres
UPDATE book SET genre_id = 1 WHERE title LIKE '%Harry Potter%' OR title LIKE '%Game of Thrones%';
UPDATE book SET genre_id = 3 WHERE title IN ('Norwegian Wood', 'Kafka on the Shore', 'Americanah', 'Beloved', 'The Bluest Eye');
UPDATE book SET genre_id = 4 WHERE title IN ('Half of a Yellow Sun', 'One Hundred Years of Solitude', 'Love in the Time of Cholera');
UPDATE book SET genre_id = 8 WHERE title IN ('The House of the Spirits', 'Eva Luna');
UPDATE book SET genre_id = 3 WHERE title = 'The Unbearable Lightness of Being';

-- Add comment for documentation
COMMENT ON TABLE genre IS 'Stores book genre categories';
COMMENT ON COLUMN book.genre_id IS 'Foreign key reference to genre table';
