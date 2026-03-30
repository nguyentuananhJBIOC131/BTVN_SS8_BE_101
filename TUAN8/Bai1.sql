
CREATE TABLE order_detail (
    id SERIAL PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);

INSERT INTO order_detail (order_id, product_name, quantity, unit_price) VALUES
(1, 'Laptop', 1, 15000000),
(1, 'Chuột không dây', 2, 300000),
(2, 'Bàn phím cơ', 1, 1000000);

CREATE OR REPLACE PROCEDURE calculate_order_total(
    order_id_input INT, 
    OUT total NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
SELECT SUM(quantity * unit_price)
    INTO total
    FROM order_detail
    WHERE order_id = order_id_input;
END;
$$;

DO $$
DECLARE
    ket_qua_tong_tien NUMERIC;
BEGIN
    CALL calculate_order_total(1, ket_qua_tong_tien);
    RAISE NOTICE 'Tổng giá trị của đơn hàng là: %', ket_qua_tong_tien;
END;
$$;


