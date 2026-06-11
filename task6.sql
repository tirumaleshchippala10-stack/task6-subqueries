-- Scalar Subquery

SELECT author_name
FROM Authors
WHERE author_id = (
SELECT MAX(author_id)
FROM Authors
);

-- Subquery with IN

SELECT *
FROM Books
WHERE author_id IN (
SELECT author_id
FROM Authors
);

-- Subquery with EXISTS

SELECT *
FROM Authors A
WHERE EXISTS (
SELECT 1
FROM Books B
WHERE A.author_id = B.author_id
);

-- Correlated Subquery

SELECT author_name
FROM Authors A
WHERE author_id = (
SELECT MAX(author_id)
FROM Authors
WHERE author_id = A.author_id
);

-- Subquery in FROM Clause (Derived Table)

SELECT *
FROM (
SELECT author_id, COUNT(*) AS total_books
FROM Books
GROUP BY author_id
) AS BookSummary;

-- Subquery using =

SELECT *
FROM Authors
WHERE author_id = (
SELECT MIN(author_id)
FROM Authors
);
