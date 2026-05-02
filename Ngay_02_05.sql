-- 1. Thống kê số lượng khóa học mỗi giảng viên phụ trách
SELECT 
    t.full_name AS 'Tên Giảng Viên', 
    COUNT(c.id) AS 'Số lượng khóa học'
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

-- 2. Tính tổng doanh thu của mỗi khóa học (Học phí * Số lượng SV đăng ký)
SELECT 
    c.course_name AS 'Tên Khóa Học', 
    COUNT(e.student_id) AS 'Số lượng sinh viên',
    (COUNT(e.student_id) * c.tuition_fee) AS 'Tổng doanh thu'
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

-- 3. Tìm sinh viên đăng ký từ 3 khóa học trở lên
SELECT 
    s.full_name AS 'Tên Sinh Viên', 
    COUNT(e.course_id) AS 'Số lượng môn học'
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name
HAVING COUNT(e.course_id) >= 3;

-- 4. Liệt kê các khóa học có điểm trung bình < 5.0
SELECT 
    c.course_name AS 'Tên Khóa Học', 
    AVG(e.score) AS 'Điểm trung bình'
FROM courses c
JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;