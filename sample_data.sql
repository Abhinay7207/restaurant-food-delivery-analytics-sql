USE restaurant_analytics;

INSERT INTO customers (customer_name, city, signup_date) VALUES
('Abhinay', 'Lucknow', '2024-03-10'),
('Priya', 'Delhi', '2024-04-15'),
('Rahul', 'Mumbai', '2024-02-20');

INSERT INTO restaurants (restaurant_name, city, avg_preparation_time_minutes) VALUES
('Spice Hub', 'Lucknow', 25),
('Burger Palace', 'Delhi', 15),
('Bombay Biryani House', 'Mumbai', 30);

INSERT INTO cuisines (cuisine_name) VALUES
('North Indian'),
('Chinese'),
('Fast Food'),
('Biryani');

INSERT INTO restaurant_cuisines (restaurant_id, cuisine_id) VALUES
(1, 1), -- Spice Hub - North Indian
(1, 2),
(2, 3), -- Burger Palace - Fast Food
(3, 4); -- Bombay Biryani - Biryani

INSERT INTO menu_items (restaurant_id, item_name, price, is_veg) VALUES
(1, 'Paneer Butter Masala', 220.00, TRUE),
(1, 'Chicken Handi', 260.00, FALSE),
(2, 'Veg Burger', 120.00, TRUE),
(2, 'Chicken Burger', 150.00, FALSE),
(3, 'Veg Biryani', 200.00, TRUE),
(3, 'Chicken Biryani', 230.00, FALSE);

INSERT INTO delivery_partners (partner_name, rating) VALUES
('Rohit D', 4.5),
('Saurabh K', 4.1);

INSERT INTO orders (customer_id, restaurant_id, order_datetime, status, delivery_fee, discount_amount)
VALUES
(1, 1, '2024-05-01 13:10:00', 'Delivered', 25.00, 20.00),
(1, 3, '2024-05-02 20:30:00', 'Delivered', 30.00, 0.00),
(2, 2, '2024-05-03 19:15:00', 'Delivered', 20.00, 10.00),
(3, 3, '2024-05-03 21:00:00', 'Cancelled', 0.00, 0.00);

INSERT INTO order_items (order_id, item_id, quantity, item_price_at_order) VALUES
(1, 1, 1, 220.00),
(1, 2, 1, 260.00),
(2, 6, 2, 230.00),
(3, 3, 1, 120.00),
(3, 4, 1, 150.00);

INSERT INTO delivery_assignments (order_id, partner_id, pickup_time, delivery_time) VALUES
(1, 1, '2024-05-01 13:25:00', '2024-05-01 13:50:00'),
(2, 2, '2024-05-02 20:45:00', '2024-05-02 21:10:00'),
(3, 1, '2024-05-03 19:30:00', NULL);

INSERT INTO ratings (order_id, customer_id, restaurant_id, rating, review_text, created_at) VALUES
(1, 1, 1, 5, 'Amazing food and fast delivery!', '2024-05-01 14:00:00'),
(2, 1, 3, 4, 'Good biryani, slightly late delivery.', '2024-05-02 21:30:00'),
(3, 2, 2, 5, 'Loved the burger!', '2024-05-03 20:00:00');
