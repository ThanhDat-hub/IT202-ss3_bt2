CREATE TABLE SHIPPERS (
    ShipperName VARCHAR(100),
    Phone VARCHAR(20)
);
-- Lỗi 1 – Syntax Error
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh' '0901234567');
-- Thiếu dấu phẩy ( , ) giữa các giá trị
-- Lỗi 2 – Không báo lỗi nhưng dữ liệu sai
INSERT INTO SHIPPERS (ShipperName)
VALUES ('Viettel Post', '0987654321');
-- Có 2 vấn đề:
-- Chỉ khai báo 1 cột (ShipperName)
-- Nhưng lại truyền 2 giá trị
-- Kết quả:
-- Tùy hệ quản trị:
-- Có thể lỗi
-- Hoặc bỏ qua giá trị dư → Phone bị NULL
-- Code INSERT đúng
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES 
('Giao Hàng Nhanh', '0901234567'),
('Viettel Post', '0987654321');