


CREATE DATABASE final;
USE final;

-- Phần 1 : DDL – THIẾT KẾ CSDL


CREATE TABLE courses (
	course_id INT PRIMARY KEY,
    course_name VARCHAR(255) NOT NULL,
    course_code VARCHAR(10) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    creation_date DATE NOT NULL
);


CREATE TABLE students (
	student_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL ,
    major VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    gpa DECIMAL(2, 1 ) DEFAULT 4.0 CHECK ( gpa BETWEEN 0.0 AND 4.0)
);



CREATE TABLE enrollments (
	enrollment_id VARCHAR(10) PRIMARY KEY,
    course_id INT NOT NULL,
    student_id INT NOT NULL,
    enroll_time DATETIME NOT NULL,
    credits INT CHECK ( credits > 0 ),
    status ENUM('Pending' , 'Completed' , 'Dropped') NOT NULL,
    
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


CREATE TABLE enrollment_details (
	detail_id VARCHAR(10) PRIMARY KEY,
    enrollment_id VARCHAR(10) NOT NULL,
    attendance_check VARCHAR(100) NOT NULL,
    detail_date DATETIME DEFAULT(current_date()),
    
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);




CREATE TABLE academic_logs (
	log_id INT PRIMARY KEY,
    detail_id VARCHAR(10) NOT NULL,
    student_id INT NOT NULL,
    log_time DATETIME NOT NULL,
    note TEXT,
    
    FOREIGN KEY (detail_id) REFERENCES enrollment_details(detail_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);


-- PHẦN 2: DML – INSERT, UPDATE, DELETE
-- Câu 1 : INSERT 


INSERT INTO courses ( course_id , course_name , course_code , department , creation_date )
VALUES ( 1 , 'Lập tình Java' , 'JAVA01' , 'CNTT' , '2023-12-03'),
	   ( 2 , 'Cấu trúc dữ liệu' , 'DSA02' , 'Khoa học máy tính' , '1996-11-25'),
       ( 3 , 'Cơ sở dữ liệu' , 'SQL03' , 'CNTT' , '2001-07-08'),
       ( 4 , 'Mạng máy tính' , 'NET04' , 'Truyền thông' , '1998-01-19'),
       ( 5 , 'Trí tuệ nhân tạo' , 'AI05' , 'Khoa học máy tính' , '2000-09-30');



INSERT INTO students ( student_id , full_name , major , phone_number , gpa ) 
VALUES ( 1 , 'Nguyễn Văn Hải' , 'Hệ thống TT' , '0931112223' , 3.8 ),
	   ( 2 , 'Trần Thu Hà' , 'Kỹ thuật PM' , '0932223334' , 4.0 ),
	   ( 3 , 'Lê Quốc Tuấn' , 'An toàn TT' , '0933334445' , 3.6 ),
       ( 4 , 'Phạm Minh Châu' , 'Dữ liệu lớn' , '0934445556' , 3.9 ),
       ( 5 , 'Hoàng Gia Bảo' , 'Kỹ thuật PM' , '0935556667' , 3.7 );



INSERT INTO enrollments ( enrollment_id , course_id , student_id , enroll_time , credits , status )
VALUES ( '7001' , 1 , 1 , '2024-05-20 08:00' , 3 , 'Pending' ),
	   ( '7002' , 2 , 2 , '2024-05-20 09:30' , 4 , 'Completed' ),
       ( '7003' , 3 , 3 , '2024-05-20 10:15' , 3 , 'Pending' ),
       ( '7004' , 4 , 5 , '2024-05-21 07:00' , 3 , 'Completed' ),
       ( '7005' , 5 , 4 , '2024-05-21 08:45' , 4 , 'Dropped' );




INSERT INTO enrollment_details ( detail_id , enrollment_id , attendance_check , detail_date )
VALUES ( '8001' , '7002' , 'Đủ điều kiện thi' , '2024-05-20 10:00'),
	   ( '8002' , '7004' , 'Vắng 1 buổi' , '2024-05-21 08:00'),
       ( '8003' , '7001' , 'Đang học' , '2024-05-20 09:00'),
       ( '8004' , '7003' , 'Nghỉ phép' , '2024-05-20 11:00'),
       ( '8005' , '7005' , 'Không đi học' , '2024-05-21 09:00');




INSERT INTO academic_logs ( log_id , detail_id , student_id , log_time , note )
VALUES ( 1 , '8003' , 1 , '2024-05-20 09:05' , 'Bắt đầu lớp học' ),
	   ( 2 , '8001' , 2 , '2024-05-20 10:05' , 'Hoàn tất môn học'),
	   ( 3 , '8004' , 3 , '2024-05-20 11:10' , 'Đang sắp xếp lịch bù'),
       ( 4 , '8002' , 5 , '2024-05-21 08:10' , 'Chờ phê duyệt điểm'),
       ( 5 , '8005' , 4 , '2024-05-21 09:05' , 'Hủy do vắng quá số buổi');






-- Câu 2.2 : 
-- Câu 1.2.2: 
-- Viết câu lệnh tăng thêm 1 tín chỉ (credits) cho các bản ghi đăng ký học thỏa mãn đồng thời:
-- Có trạng thái “Completed”.
-- Thuộc môn học có năm tạo (creation_date) < 2000.

SET SQL_SAFE_UPDATES = 0;

UPDATE enrollments e 
INNER JOIN courses c ON c.course_id = e.course_id
SET e.credits = e.credits + 1
WHERE e.status = 'Completed' AND YEAR(c.creation_date) < 2000; 



-- Câu 2.2.2: 
-- Viết câu lệnh xóa các bản ghi trong academic_logs thỏa mãn:
-- Có log_time trước ngày 20/05/2024.

DELETE FROM academic_logs
WHERE log_time < '2024-05-20';




-- Phần 3: Truy vấn cơ bản 


-- Câu 1.3: 
-- Liệt kê các thông tin sinh viên gồm 
-- full_name, 
-- major 
-- và gpa 
-- của những sinh viên có điểm GPA lớn hơn 3.8
--  hoặc thuộc chuyên ngành “Kỹ thuật PM”.



SELECT full_name,
	   major,
       gpa
FROM students
WHERE gpa > 3.8 OR major = 'Kỹ thuật PM';




-- Câu 2.3: 
-- Liệt kê các thông tin môn học gồm 
-- course_name 
-- và course_code 
-- của những môn học có ngày tạo trong khoảng từ 1998-01-01 đến 2001-12-31 
-- và mã học phần bắt đầu bằng “A”.


SELECT course_name,
	   course_code
FROM courses 
WHERE (creation_date BETWEEN 1998-01-01 AND 2001-12-31 ) 
AND course_code LIKE 'A%';




-- Câu 3.3 :
-- Liệt kê các bản ghi đăng ký học gồm 
-- enrollment_id, 
-- enroll_time 
-- và credits, 
-- trong đó danh sách được sắp xếp theo số tín chỉ (credits) giảm dần 
-- và chỉ hiển thị 2 bản ghi ở trang thứ hai.


SELECT enrollment_id,
	   enroll_time,
       credits
FROM enrollments 
ORDER BY credits DESC 
LIMIT 2 OFFSET 2;





-- Phần 4 : Truy vấn nâng cao

-- Câu 1.4:
-- Liệt kê các thông tin xử lý học vụ gồm 
-- tên môn học, 
-- họ tên sinh viên, 
-- chuyên ngành, 
-- số tín chỉ 
-- và thời gian đăng ký, 
-- với dữ liệu được lấy từ các bảng liên quan trong hệ thống.


SELECT c.course_name,
	   s.full_name,
       s.major,
       e.credits,
       e.enroll_time
FROM courses c
INNER JOIN enrollments e ON e.course_id = c.course_id
INNER JOIN students s ON s.student_id = e.student_id;




-- câu 2.4:
-- Liệt kê các thông tin sinh viên gồm 
-- họ tên sinh viên 
-- và tổng số tín chỉ mà sinh viên đó đã tích lũy (chỉ tính các đăng ký trạng thái Completed), 
-- chỉ hiển thị những sinh viên có tổng số tín chỉ lớn hơn 120.


SELECT s.full_name,
	   SUM(e.credits) AS total_credits
FROM students s 
INNER JOIN enrollments e ON e.student_id = s.student_id
WHERE e.status = 'Completed'
GROUP BY s.student_id,
		 s.full_name
HAVING SUM(e.credits) > 120;



-- Câu 3.4:
--  Liệt kê các thông tin sinh viên gồm 
--  student_id, 
--  full_name 
--  và gpa 
--  của những sinh viên có điểm trung bình (GPA) cao nhất.



SELECT student_id,
	   full_name,
       gpa
FROM students
WHERE gpa = ( SELECT MAX(gpa)
			  FROM students);




-- Phần 5: INDEX & VIEW

-- Câu 1.5:
-- Tạo một chỉ mục (index) trên bảng enrollments 
-- dựa trên hai thông tin là trạng thái học 
-- và số tín chỉ nhằm phục vụ việc tối ưu truy vấn.


CREATE INDEX idx_enrollments
ON enrollments ( status , credits);



-- Câu 2.5
-- Tạo một khung nhìn (view) dữ liệu hiển thị 
-- họ tên sinh viên, 
-- tổng số môn học đã đăng ký 
-- và tổng số tín chỉ mà sinh viên đó đã tích lũy, 
-- trong đó không tính các môn bị hủy (Dropped).



CREATE VIEW vw_students_information AS 
SELECT s.full_name,
	   COUNT(c.course_id) AS total_course,
       SUM(e.credits) AS total_credits
FROM students s
INNER JOIN enrollments e ON e.student_id = s.student_id
INNER JOIN courses c ON c.course_id = e.course_id
WHERE e.status IN ('Pending' , 'Completed')
GROUP BY s.student_id,
		 s.full_name;

-- TEST
-- SELECT * FROM vw_students_information;




-- Phần 6: TRIGGER

-- câu 1.6:
-- Viết một trigger sao cho khi trạng thái của một bản ghi đăng ký trong bảng enrollments được cập nhật sang giá trị Completed 
-- thì hệ thống tự động thêm một bản ghi mới vào bảng academic_logs với các thông tin sau:
-- detail_id: chi tiết đánh giá tương ứng của bản ghi vừa cập nhật.
-- student_id: sinh viên phụ trách bản ghi.
-- note: 'Course completed'.
-- log_time: thời gian hiện tại của hệ thống.


DELIMITER //

CREATE TRIGGER trg_after_update_status

AFTER UPDATE ON enrollments 

FOR EACH ROW 

BEGIN 

	IF NEW.status AND OLD.status <> 'Completed' THEN
		
		INSERT INTO academic_logs ( detail_id , student_id , note , log_time )
        VALUES ( (SELECT IFNULL(MAX(detail_id),0) + 1 FROM academic_logs),
				 OLD.student_id,
                 'Course completed',
                 NOW()
			   );
        
	END IF;


END //


DELIMITER ;




-- Câu 2.6:
--  Viết một trigger sao cho khi thêm mới một bản ghi vào bảng enrollments có trạng thái Completed 
--  thì hệ thống tự động tăng điểm trung bình GPA của sinh viên tương ứng trong bảng students thêm 0.1, 
--  nhưng đảm bảo điểm GPA không vượt quá 4.0.

DELIMITER //

CREATE TRIGGER trg_after_insert

AFTER INSERT ON enrollments

FOR EACH ROW

BEGIN 

	IF NEW.status = 'Completed' THEN
		
        UPDATE students
        SET gpa = gpa + 0.1 
        WHERE student_id = NEW.students_id;
        
	END IF;
    
END //


DELIMITER ;




-- Phần 7: STORED PROCEDURE 

-- Câu 1.7: 
-- Viết một stored procedure nhận vào mã sinh viên và trả về một thông báo kết quả, trong đó:
-- Nếu tổng số tín chỉ Completed của sinh viên > 100 thì trả về 'Excellent progress'.
-- Nếu bằng 100 thì trả về 'Target met'.
-- Nếu nhỏ hơn 100 thì trả về 'Normal progress'.


DELIMITER //

CREATE PROCEDURE pr_student(
		IN t_student_id INT,
        OUT t_message VARCHAR(255)
)

BEGIN

	DECLARE t_total_credits INT;
    
    SELECT SUM(credits) INTO t_total_credits
    FROM enrollments
    WHERE student_id = t_student_id AND status = 'Completed';
    
    IF t_total_credits > 100 THEN
		SET t_message = 'Excellent progress';
	ELSEIF t_total_credits = 100 THEN 
		SET t_message = 'Target met';
	ELSEIF t_total_credits < 100 THEN 
		SET t_message = 'Normal progress';
	END IF;
    
    
END //

DELIMITER ;




-- Câu 2: 
-- Viết một stored procedure để thực hiện việc chuyển nhượng quyền tham gia lớp học (đổi sinh viên) cho một mã đăng ký, gồm các bước sau:
-- Bước 1: Bắt đầu quá trình xử lý (Transaction).
-- Bước 2: Cập nhật mã sinh viên mới cho bản ghi đăng ký trong bảng enrollments.
-- Bước 3: Ghi một bản ghi mới vào bảng academic_logs với ghi chú 'Student reassigned'.
-- Bước 4: Nếu toàn bộ quá trình thành công thì hoàn tất (Commit), nếu xảy ra lỗi ở bất kỳ bước nào thì hủy toàn bộ thao tác (Rollback).


DELIMITER //

CREATE PROCEDURE pr_change_room (
	IN t_enrollment_id VARCHAR(10),
    IN t_student_id INT,
    IN t_log_id INT,
    IN t_detail_id INT
)


BEGIN

	DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;
    
    START TRANSACTION;
    
    UPDATE enrollments
    SET student_id = t_student_id
    WHERE enrollment_id = t_enrollment_id;
    
    
    INSERT INTO t_enrollment_id  ( log_id , detail_id ,  log_time , note )
    VALUES ( t_log_id , t_detail_id , NOW() , 'Student reassigned' );
    
    
    COMMIT;
    

END //


DELIMITER ;





