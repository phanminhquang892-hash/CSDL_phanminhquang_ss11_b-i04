CREATE DATABASE bai4;
USE bai4;

-- Tạo bảng bệnh nhân
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    phone VARCHAR(15),
    total_debt DECIMAL(10,2)
);

-- Dữ liệu mẫu
INSERT INTO Patients VALUES
(1, 'Nguyen Van A', '0901111111', 1500000),
(2, 'Tran Thi B', '0902222222', 500000),
(3, 'Le Van C', '0903333333', 0);

-- Xóa procedure cũ nếu tồn tại
DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER $$

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(10,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    -- Kiểm tra NULL cả 2
    IF p_patient_id IS NULL AND p_phone IS NULL THEN

        SET p_total_debt = 0;
        SET p_message = 'Loi: Vui long nhap ID hoac so dien thoai';

    ELSE

        -- Tìm công nợ
        SELECT total_debt
        INTO p_total_debt
        FROM Patients
        WHERE (p_patient_id IS NOT NULL AND patient_id = p_patient_id)
           OR (p_phone IS NOT NULL AND phone = p_phone)
        LIMIT 1;

        -- Nếu không tìm thấy
        IF p_total_debt IS NULL THEN

            SET p_total_debt = 0;
            SET p_message = 'Khong tim thay benh nhan';

        ELSE

            SET p_message = 'Tra cuu thanh cong';

        END IF;

    END IF;

END $$

DELIMITER ;