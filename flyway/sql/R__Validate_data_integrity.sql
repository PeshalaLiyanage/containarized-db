-- Data validation script (Repeatable migration)
-- Description: Validates data integrity and relationships

-- Check for orphaned books (books without valid authors)
SELECT 'Orphaned books check:' as validation_type, COUNT(*) as count
FROM book b 
LEFT JOIN author a ON b.author_id = a.id 
WHERE a.id IS NULL;

-- Check for orphaned books (books without valid publishers)
SELECT 'Orphaned books (publisher) check:' as validation_type, COUNT(*) as count
FROM book b 
LEFT JOIN publisher p ON b.publisher_id = p.id 
WHERE p.id IS NULL;

-- Check for books with invalid publication years
SELECT 'Invalid publication year check:' as validation_type, COUNT(*) as count
FROM book 
WHERE publication_year < 1000 OR publication_year > EXTRACT(YEAR FROM CURRENT_DATE);

-- Check for duplicate book titles by same author
SELECT 'Duplicate titles by author check:' as validation_type, COUNT(*) as count
FROM (
    SELECT author_id, title, COUNT(*) 
    FROM book 
    GROUP BY author_id, title 
    HAVING COUNT(*) > 1
) duplicates;

-- Summary of data counts
SELECT 'Total authors:' as summary, COUNT(*) as count FROM author
UNION ALL
SELECT 'Total publishers:' as summary, COUNT(*) as count FROM publisher
UNION ALL
SELECT 'Total books:' as summary, COUNT(*) as count FROM book
UNION ALL
SELECT 'Total genres:' as summary, COUNT(*) as count FROM genre;
