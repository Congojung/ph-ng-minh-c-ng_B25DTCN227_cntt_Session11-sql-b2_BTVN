-- PHAN A: PHAN TICH

-- goi thu tuc voi so luong am de tai hien loi
CALL AddInventory(10, -500);

-- giai thich:
-- do p_quantity la so am nen khi cong vao stock_quantity
-- se lam giam ton kho thay vi tang

-- PHAN B: SUA MA NGUON

-- xoa thu tuc cu
DROP PROCEDURE IF EXISTS AddInventory;


-- tao lai thu tuc da sua
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- kiem tra du lieu hop le
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;

-- KIEM TRA LAI

-- truong hop hop le
CALL AddInventory(10, 100);

-- truong hop khong hop le
CALL AddInventory(10, -500);

-- neu la so am thi se khong duoc cap nhat
