CREATE TABLE inventory (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT
);

INSERT INTO inventory (product_name, quantity) VALUES
('Laptop Dell', 50),     
('Bàn phím cơ', 10);     


CREATE OR REPLACE PROCEDURE check_stock(p_id INT, p_qty INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_current_qty INT;
BEGIN
    SELECT quantity INTO v_current_qty
    FROM inventory
    WHERE product_id = p_id;

    IF v_current_qty < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    ELSE
        RAISE NOTICE 'Sản phẩm có đủ hàng (Tồn kho: %, Yêu cầu: %)', v_current_qty, p_qty;
    END IF;
END;
$$;

CALL check_stock(1, 30);

CALL check_stock(2, 15);

