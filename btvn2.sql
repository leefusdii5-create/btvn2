CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    CONSTRAINT fk_author_id FOREIGN KEY (author_id) REFERENCES authors(id) ON DELETE SET NULL
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Hajime Isayama', 1986, 'Japan'),
('Tatsuya Endo', 1980, 'Japan'),
('Hiromu Arakawa', 1973, 'Japan');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Attack on Titan - Vol 1', 'Action', 1, 150000, 2009),
('Attack on Titan - Vol 2', 'Action', 1, 150000, 2010),
('Attack on Titan - Vol 3', 'Action', 1, 150000, 2010),
('Spy x Family - Vol 1', 'Comedy', 2, 120000, 2019),
('Spy x Family - Vol 2', 'Comedy', 2, 120000, 2019),
('Fullmetal Alchemist - Vol 1', 'Adventure', 3, 140000, 2002),
('Fullmetal Alchemist - Vol 2', 'Adventure', 3, 140000, 2002),
('Fullmetal Alchemist - Vol 3', 'Adventure', 3, 140000, 2003);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'tranvana@gmail.com', '0901234567'),
('Nguyen Thi B', 'nguyenthib@gmail.com', '0912345678'),
('Le Van C', 'levanc@gmail.com', '0923456789'),
('Pham Thi D', 'phamthid@gmail.com', '0934567890'),
('Hoang Van E', 'hoangvane@gmail.com', '0945678901');

INSERT INTO customers (full_name, email, phone) VALUES
('Vu Thi F', 'tranvana@gmail.com', '0999999999');