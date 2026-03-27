CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE users (
                       user_id INT PRIMARY KEY AUTO_INCREMENT,
                       username VARCHAR(50) UNIQUE NOT NULL,
                       password VARCHAR(255) NOT NULL,
                       name VARCHAR(100) NOT NULL,
                       email VARCHAR(100) UNIQUE NOT NULL,
                       phone VARCHAR(15),
                       role ENUM('admin', 'user') DEFAULT 'user',
                       membership_id INT,
                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                       status ENUM('active', 'inactive') DEFAULT 'active'
);

CREATE TABLE memberships (
                             membership_id INT PRIMARY KEY AUTO_INCREMENT,
                             type VARCHAR(50) NOT NULL, -- Student, Faculty, Staff, etc.
                             max_books INT NOT NULL,
                             duration_days INT NOT NULL,
                             fine_per_day DECIMAL(10,2) NOT NULL
);

CREATE TABLE books (
                       book_id INT PRIMARY KEY AUTO_INCREMENT,
                       title VARCHAR(200) NOT NULL,
                       author VARCHAR(100) NOT NULL,
                       isbn VARCHAR(20) UNIQUE,
                       category VARCHAR(50),
                       publisher VARCHAR(100),
                       publication_year INT,
                       quantity INT DEFAULT 1,
                       available_count INT DEFAULT 1,
                       added_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                       status ENUM('available', 'issued', 'damaged', 'lost') DEFAULT 'available'
);

CREATE TABLE transactions (
                              transaction_id INT PRIMARY KEY AUTO_INCREMENT,
                              user_id INT,
                              book_id INT,
                              issue_date DATE NOT NULL,
                              due_date DATE NOT NULL,
                              return_date DATE,
                              status ENUM('issued', 'returned', 'overdue') DEFAULT 'issued',
                              FOREIGN KEY (user_id) REFERENCES users(user_id),
                              FOREIGN KEY (book_id) REFERENCES books(book_id)
);

CREATE TABLE fines (
                       fine_id INT PRIMARY KEY AUTO_INCREMENT,
                       transaction_id INT,
                       amount DECIMAL(10,2) NOT NULL,
                       paid_status BOOLEAN DEFAULT FALSE,
                       paid_date DATE,
                       FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);

CREATE TABLE issue_requests (
                                request_id INT PRIMARY KEY AUTO_INCREMENT,
                                user_id INT,
                                book_id INT,
                                request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                status ENUM('pending', 'approved', 'rejected') DEFAULT 'pending',
                                FOREIGN KEY (user_id) REFERENCES users(user_id),
                                FOREIGN KEY (book_id) REFERENCES books(book_id)
);

INSERT INTO memberships (type, max_books, duration_days, fine_per_day) VALUES
                                                                           ('Student', 3, 15, 5.00),
                                                                           ('Faculty', 5, 30, 2.00),
                                                                           ('Staff', 4, 20, 3.00);

INSERT INTO users (username, password, name, email, role, membership_id) VALUES
    ('admin', 'admin123', 'System Admin', 'admin@library.com', 'admin', 1);

INSERT INTO books (title, author, isbn, category, quantity, available_count) VALUES
                                                                                 ('The Great Gatsby', 'F. Scott Fitzgerald', '978-0-7432-7356-5', 'Fiction', 5, 5),
                                                                                 ('To Kill a Mockingbird', 'Harper Lee', '978-0-06-112008-4', 'Fiction', 3, 3),
                                                                                 ('1984', 'George Orwell', '978-0-452-28423-4', 'Dystopian', 4, 4),
                                                                                 ('Clean Code', 'Robert C. Martin', '978-0-13-235088-4', 'Programming', 2, 2),
                                                                                 ('The Hobbit', 'J.R.R. Tolkien', '978-0-547-92822-7', 'Fantasy', 6, 6);