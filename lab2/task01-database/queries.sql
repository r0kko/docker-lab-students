CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  price INT
);

INSERT INTO products (name, price) VALUES
  ('хлеб', 40),
  ('молоко', 80),
  ('сыр', 350),
  ('кефир', 95);

SELECT name, price
FROM products
WHERE price < 100
ORDER BY price, id;
