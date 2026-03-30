CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    price NUMERIC,
    discount_percent INT
);

INSERT INTO products (name, price, discount_percent) VALUES
('Tai nghe Bluetooth', 1000000, 20),  
('Loa vi tính', 2000000, 60),       
('Balo chống sốc', 500000, 10),      
('Chuột Gaming', 800000, 75),        
('Màn hình 24 inch', 3000000, 0);    


CREATE OR REPLACE PROCEDURE calculate_discount(
    p_id INT, 
    OUT p_final_price NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_price NUMERIC;
    v_discount INT;
BEGIN
    SELECT price, 
           CASE 
               WHEN discount_percent > 50 THEN 50 
               ELSE discount_percent 
           END
    INTO v_price, v_discount
    FROM products
    WHERE id = p_id;
    p_final_price := v_price - (v_price * v_discount / 100.0);

    UPDATE products
    SET price = p_final_price
    WHERE id = p_id;
END;
$$;

DO $$
DECLARE
    v_gia_cuoi NUMERIC;
BEGIN
    CALL calculate_discount(2::INT, v_gia_cuoi);
    
    RAISE NOTICE 'Giá cuối cùng của sản phẩm sau khi giảm là: %', v_gia_cuoi;
END;
$$;
