CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);

INSERT INTO employees (emp_name, job_level, salary) VALUES
('Nguyễn Văn A', 1, 10000000),  
('Trần Thị B', 2, 15000000),   
('Lê Văn C', 3, 20000000), 
('Phạm Thị D', 1, 12000000),   
('Hoàng Văn E', 2, 18000000),   
('Vũ Thị F', 3, 25000000),   
('Đặng Văn G', 4, 30000000),   
('Bùi Thị H', 1, 9500000),   
('Đỗ Văn I', 2, 14000000),   
('Ngô Thị K', 3, 22000000);   


CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT, 
    OUT p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_job_level INT;
    v_current_salary NUMERIC;
BEGIN
    SELECT job_level, salary INTO v_job_level, v_current_salary
    FROM employees
    WHERE emp_id = p_emp_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Không tìm thấy nhân viên có ID: %', p_emp_id;
    END IF;

    IF v_job_level = 1 THEN
        p_new_salary := v_current_salary * 1.05;  -- Tăng 5%
    ELSIF v_job_level = 2 THEN
        p_new_salary := v_current_salary * 1.10;  -- Tăng 10%
    ELSIF v_job_level = 3 THEN
        p_new_salary := v_current_salary * 1.15;  -- Tăng 15%
    ELSE
        p_new_salary := v_current_salary;         -- Giữ nguyên lương
    END IF;

    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;
END;
$$;


DO $$
DECLARE
    v_luong_moi NUMERIC;
BEGIN
    CALL adjust_salary(3, v_luong_moi);

    RAISE NOTICE 'Cập nhật thành công! Mức lương mới của nhân viên là: %', v_luong_moi;
END;
$$;

