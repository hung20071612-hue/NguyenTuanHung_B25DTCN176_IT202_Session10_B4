CREATE DATABASE pharmacy_management;
USE pharmacy_management;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol 500mg', 'B001', '2026-06-15', 200),
('Paracetamol 500mg', 'B002', '2025-12-01', 150),
('Amoxicillin 250mg', 'B003', '2026-03-20', 300),
('Amoxicillin 500mg', 'B004', '2025-11-10', 180),
('Vitamin C 1000mg', 'B005', '2026-08-05', 250),
('Vitamin C 500mg', 'B006', '2025-09-30', 220),
('Ibuprofen 400mg', 'B007', '2026-01-25', 160),
('Ibuprofen 200mg', 'B008', '2025-10-15', 140),
('Aspirin 81mg', 'B009', '2026-02-28', 190),
('Aspirin 325mg', 'B010', '2025-08-20', 130);

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN 
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg'
AND Expiry_Date < '2026-01-01';

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN 
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg'
AND Expiry_Date < '2026-01-01';

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%500mg%';

/* 
GIẢI THÍCH: Index hoạt động như mục lục
=> VIẾT 'Paracetamol%' -> biết bắt đầu từ đâu -> dùng index
VIẾT '%500mg%' -> không biết bắt đầu từ đâu =-> phải scan toàn bộ

CÁCH ĐÚNG
- Tách thuốc và hàm lượng ra 2 cột khác nhau
- Cách 2
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Paracetamol%';

- Cách 3 
ALTER TABLE Pharmacy_Inventory
ADD FULLTEXT (Drug_Name);

SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name) AGAINST('500mg');

KHÁC BIỆT CĂN BẢN GIỮA FULL TEXT VÀ LIKE: 
	- FULL TEXT TÌM KIẾM TỪ
    - LIKE TÌM KIẾM THEO CHUỖI KÝ TỰ
*/