-- Hello World - SQL
SELECT 'Hello, Coulibaly Sié Allassane!' AS message;

-- Example table
CREATE TABLE users (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);
