-- Tạo bảng STUDENTS (Sinh viên)
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    major VARCHAR(50)
);

-- Tạo bảng BOOKS (Sách)
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(50),
    category VARCHAR(50)
);

-- Tạo bảng BORROWS (Mượn sách)
CREATE TABLE borrows (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    book_id INT REFERENCES books(id),
    borrow_date DATE,
    return_date DATE
);

-- Chèn dữ liệu vào bảng STUDENTS
INSERT INTO students (name, major) VALUES
    ('An', 'CNTT'),
    ('Bình', 'Toán'),
    ('Cường', 'CNTT'),
    ('Dương', 'Vật lý'),
    ('Em', 'CNTT');

-- Chèn dữ liệu vào bảng BOOKS
INSERT INTO books (title, author, category) VALUES
    ('Cấu trúc dữ liệu', 'Nguyễn Văn A', 'CNTT'),
    ('Toán cao cấp', 'Trần Thị B', 'Toán'),
    ('Vật lý đại cương', 'Lê Văn C', 'Vật lý'),
    ('Lập trình Python', 'Nguyễn Văn D', 'CNTT'),
    ('Cơ sở dữ liệu', 'Trần Thị E', 'CNTT');

-- Chèn dữ liệu vào bảng BORROWS
INSERT INTO borrows (student_id, book_id, borrow_date, return_date) VALUES
    (1, 1, '2025-10-01', '2025-10-10'),
    (2, 2, '2025-10-02', '2025-10-12'),
    (3, 4, '2025-10-03', NULL),
    (1, 5, '2025-10-04', NULL),
    (4, 3, '2025-10-05', '2025-10-15');

-- YC1
INSERT INTO borrows (student_id, book_id, borrow_date, return_date)
    VALUES (5,5, '2025-10-20', NULL);

-- YC2 - Cập nhật ngày trả sách cho sinh viên "Cường" đã mượn "Lập trình Python" là 2025-10-15
UPDATE borrows
SET borrow_date = '2025-10-15'
WHERE id = 3;
select * from borrows;

-- Xóa tất cả bản ghi mượn của sinh viên có tên bắt đầu bằng chữ "D" mà đã trả sách
DELETE FROM borrows b
    USING students s
WHERE b.student_id = s.id
    AND b.return_date IS NOT NULL
    AND s.name ILIKE 'D%';

-- Liệt kê tên sinh viên, tên sách, ngày mượn, ngày trả của tất cả
-- bản ghi mượn chưa trả (return_date IS NULL), sắp xếp theo ngày mượn tăng dần
SELECT s.name, b2.title, b.borrow_date, b.return_date
    FROM borrows b
JOIN books b2 on b.book_id = b2.id
JOIN students s on b.student_id = s.id
WHERE b.return_date IS NULL
ORDER BY b.borrow_date;

-- Liệt kê sinh viên nào đã mượn nhiều hơn 1 sách
SELECT s.name, count(b.student_id) as "SoLanMuon"
    FROM borrows b
JOIN students s on b.student_id = s.id
GROUP BY s.name
HAVING count(b.student_id) > 1;

-- Liệt kê các sách thuộc category "CNTT" đang được mượn (JOIN + WHERE)
SELECT b2.title, category
    FROM borrows b
JOIN books b2 on b.book_id = b2.id
WHERE b2.category = 'CNTT';

-- Hiển thị 3 sinh viên đầu tiên theo số lượng sách mượn giảm dần (LIMIT/OFFSET)
SELECT count(b.id) as "SoLanMuon", s.name
    FROM borrows b
    JOIN students s on b.student_id = s.id
GROUP BY s.name
ORDER BY "SoLanMuon" DESC
LIMIT 3;

select count(id) from borrows;
