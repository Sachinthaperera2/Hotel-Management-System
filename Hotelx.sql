Create database hotelx_db

use hotelx_db

CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  email VARCHAR(120),
  phone VARCHAR(30),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE staff (
  staff_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(80) UNIQUE,
  password_hash VARCHAR(255),
  role ENUM('RECEPTION','SERVER','KITCHEN','MANAGER') DEFAULT 'SERVER',
  last_login TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reservations (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  place VARCHAR(100), -- room/table
  reservation_datetime DATETIME,
  guests INT,
  status ENUM('CONFIRMED','CHECKED_IN','CANCELLED') DEFAULT 'CONFIRMED',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE menu_items (
  menu_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150),
  description TEXT,
  price DECIMAL(10,2),
  category VARCHAR(80),
  image_path VARCHAR(255),
  available BOOLEAN DEFAULT TRUE
);

CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NULL,
  staff_id INT,
  order_type ENUM('DINE_IN','TAKEAWAY'),
  status ENUM('PENDING','SERVED','PAID','CANCELLED'),
  total DECIMAL(10,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  menu_id INT,
  qty INT,
  price DECIMAL(10,2),
  notes TEXT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (menu_id) REFERENCES menu_items(menu_id)
);

INSERT INTO customers (name, email, phone) 
VALUES ('Samayanthi', 'samayanthi@example.com', '+1234567890');

INSERT INTO customers (name, email, phone) 
VALUES ('Ishara', 'ishara@example.com', '+1987654321');

INSERT INTO customers (name, email, phone) 
VALUES ('Gayantha', 'gayantha@example.com', '+1122334455');

INSERT INTO staff (username, password_hash, role) 
VALUES ('sasa', 'sasa123', 'RECEPTION');

INSERT INTO staff (username, password_hash, role) 
VALUES ('chef_nimal', 'nimal456', 'KITCHEN');


INSERT INTO reservations (customer_id, place, reservation_datetime, guests, status, notes) 
VALUES (1, 'Room 1', '2025-10-05 14:00:00', 2, 'CONFIRMED', 'Honeymoon suite booking');

INSERT INTO reservations (customer_id, place, reservation_datetime, guests, status, notes) 
VALUES (2, 'Restaurant', '2025-10-02 19:30:00', 4, 'CONFIRMED', 'Birthday dinner reservation');

INSERT INTO reservations (customer_id, place, reservation_datetime, guests, status, notes) 
VALUES (3, 'Room 2', '2025-10-07 16:00:00', 1, 'CANCELLED', 'Customer postponed stay');

INSERT INTO menu_items (name, description, price, category, image_path) 
VALUES ('Margherita Pizza', 'Classic pizza with tomato sauce, mozzarella, and basil.', 1250, 'Pizza', '/images/menu/margherita.jpg');

INSERT INTO menu_items (name, description, price, category, image_path) 
VALUES ('Caesar Salad', 'Fresh romaine lettuce with Caesar dressing and croutons.', 890, 'Salad', '/images/menu/caesar.jpg');

INSERT INTO menu_items (name, description, price, category, image_path) 
VALUES ('Grilled Salmon', 'Salmon fillet served with lemon butter sauce.', 1875, 'Main Course', '/images/menu/salmon.jpg');


INSERT INTO orders (customer_id, staff_id, order_type, status, total) 
VALUES (1, 1, 'DINE_IN', 'PENDING', 2140);

INSERT INTO orders (customer_id, staff_id, order_type, status, total) 
VALUES (2, 2, 'TAKEAWAY', 'PAID', 1250);

INSERT INTO orders (customer_id, staff_id, order_type, status, total) 
VALUES (3, 3, 'DINE_IN', 'SERVED', 2765);



INSERT INTO order_items (order_id, menu_id, qty, price, notes) 
VALUES (1, 1, 1, 1250, 'Extra cheese');

INSERT INTO order_items (order_id, menu_id, qty, price, notes) 
VALUES (1, 2, 1, 890, 'No croutons');

INSERT INTO order_items (order_id, menu_id, qty, price, notes) 
VALUES (3, 3, 1, 1875, 'Well done grilled');

