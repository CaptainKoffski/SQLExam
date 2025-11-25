-- Drop tables if they already exist (for re-runs)
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

-- Users
CREATE TABLE users (
    id          INTEGER PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    country     VARCHAR(10)  NOT NULL,
    first_order_at TIMESTAMP NULL
);

INSERT INTO users (id, name, country) VALUES
(1, 'Alice',   'US'),
(2, 'Bob',     'DE'),
(3, 'Charlie', 'US');

-- Orders
CREATE TABLE orders (
    id          INTEGER PRIMARY KEY,
    user_id     INTEGER NOT NULL,
    amount      NUMERIC(10, 2) NOT NULL,
    created_at  TIMESTAMP      NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO orders (id, user_id, amount, created_at) VALUES
(1, 1, 120.00, '2024-01-01 12:10:00'),
(2, 1,  80.00, '2024-02-02 10:00:00'),
(3, 2, 500.00, '2024-01-03 14:20:00'),
(4, 3,  77.00, '2024-02-10 18:00:00');

-- Payments
CREATE TABLE payments (
    id       INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    method   VARCHAR(20) NOT NULL,
    status   VARCHAR(20) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id)
);

INSERT INTO payments (id, order_id, method, status) VALUES
(1, 1, 'card',   'success'),
(2, 2, 'paypal', 'failed'),
(3, 3, 'card',   'success'),
(4, 4, 'card',   'pending');
