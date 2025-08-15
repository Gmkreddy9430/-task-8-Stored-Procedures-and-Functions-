-- Create tables
CREATE TABLE cafe_menu_items_final (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(8,2)
);

CREATE TABLE cafe_staff_final (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    staff_name VARCHAR(100),
    role VARCHAR(50)
);

-- Insert sample data
INSERT INTO cafe_menu_items_final (item_name, category, price) VALUES
('Cold Coffee', 'Beverage', 130.00),
('Paneer Sandwich', 'Snacks', 160.00),
('Brownie', 'Dessert', 110.00),
('White Sauce Pasta', 'Main Course', 290.00);

INSERT INTO cafe_staff_final (staff_name, role) VALUES
('Kiran Das', 'Chef'),
('Ritu Sharma', 'Waiter'),
('Vikas Menon', 'Manager');

-- Stored Procedure: Get menu items below a given price
DELIMITER $$
CREATE PROCEDURE GetCafeItemsUnderPrice_final(IN max_price DECIMAL(8,2))
BEGIN
    SELECT item_id, item_name, category, price
    FROM cafe_menu_items_final
    WHERE price <= max_price;
END $$
DELIMITER ;

-- Function: Apply discount to a menu item
DELIMITER $$
CREATE FUNCTION CafeItemDiscount_final(original_price DECIMAL(8,2), discount_percent DECIMAL(5,2))
RETURNS DECIMAL(8,2)
DETERMINISTIC
BEGIN
    RETURN original_price - (original_price * discount_percent / 100);
END $$
DELIMITER ;

-- Example usage
CALL GetCafeItemsUnderPrice_final(150.00);

SELECT item_name, price, CafeItemDiscount_final(price, 10) AS discounted_price
FROM cafe_menu_items_final;
