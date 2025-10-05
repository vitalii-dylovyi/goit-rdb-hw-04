INSERT INTO authors (author_name) VALUES
('George Orwell'),
('Harper Lee');

INSERT INTO genres (genre_name) VALUES
('Dystopian'),
('Novel');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('1984', 1949, 1, 1),
('To Kill a Mockingbird', 1960, 2, 2);

INSERT INTO users (username, email) VALUES
('alex', 'alex@example.com'),
('maria', 'maria@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2025-10-01', NULL),
(2, 2, '2025-09-20', '2025-10-02');