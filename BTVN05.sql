CREATE DATABASE btvn5_session10;
USE btvn5_session10;

-- Chi nhánh miên Bắc
CREATE TABLE Records_North (
	Record_ID INT PRIMARY KEY,
	Patient_Name VARCHAR(100),
	Diagnosis TEXT,
	Record_Date DATE
);

-- Chi nhánh miên Nam
CREATE TABLE Records_South (
Record_ID INT PRIMARY KEY,
Patient_Name VARCHAR(100),
Diagnosis TEXT,
Record_Date DATE
);

-- Chèn dữ liệu mầu (Gồm cả trường hợp trùng ID đề kiểm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A' , 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

CREATE VIEW National_Record_View AS
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT 
    Record_ID,
    Patient_Name,
    Diagnosis,
    Record_Date,
    'South' AS Branch_Name
FROM Records_South;

-- Kiểm thử VIEW
SELECT * FROM National_Record_View;

/*Xử lý xung đột: Kiểm tra trường hợp một bệnh nhân trùng mã ID ở cả hai chi nhánh. 
Phân tích cách View hiển thị dữ liệu này (Liệu có mất dữ liệu không?).
Lời giải:
Có mất dữ liệu không? -> KHÔNG
Vì dùng:
UNION ALL thì -> Giữ nguyên tất cả bản ghi -> Không loại bỏ trùng
Nếu dùng UNION (khác gì?)
UNION -> sẽ: loại bỏ bản ghi trùng hoàn toàn giống nhau
Nhưng ở đây:
dữ liệu khác (tên khác) -> vẫn giữ cả 2
Vì:
Dữ liệu từ 2 chi nhánh là độc lập
Không được mất dữ liệu
*/



