create database bt1_ss10_db;
use bt1_ss10_db;

-- tạo bảng patients
create table patients (
    patient_id int primary key,
    full_name varchar(100),
    age int,
    room_number int,
    hiv_status varchar(50),
    mental_health_history varchar(255)
);

-- chèn dữ liệu mẫu
insert into patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history)
values 
(1, 'minh thu', 30, 101, 'negative', 'none'),
(2, 'hồng vân', 40, 102, 'positive', 'anxiety'),
(3, 'cao cường', 25, 103, 'negative', 'none');
-- xóa view nếu đã tồn tại
drop view if exists reception_patient_view;

set sql_safe_updates = 0;

-- yêu cầu 1 & 2: tạo view bảo mật và cài đặt with check option
create view reception_patient_view as
select 
    patient_id, 
    full_name, 
    age, 
    room_number
from patients
where age > 0
with check option; 
-- dòng trên đảm bảo khi update/insert qua view, tuổi phải > 0 mới được chấp nhận


-- yêu cầu 3: kiểm thử dữ liệu

-- 3.1. kiểm tra xem các cột nhạy cảm đã bị ẩn chưa
-- kết quả: chỉ thấy 4 cột cơ bản, không thấy hiv_status và bệnh lý tâm thần
select * from reception_patient_view;

-- 3.2. thực hiện cập nhật tuổi hợp lệ (> 0)
-- kết quả: thành công
update reception_patient_view 
set age = 35 
where patient_id = 1;

-- 3.3. thực hiện cập nhật tuổi không hợp lệ (< 0)
-- kết quả: mysql sẽ báo lỗi (check option violation) và chặn hành động này
update reception_patient_view 
set age = -5 
where patient_id = 1;

-- 3.4. xác nhận lại dữ liệu trong bảng gốc sau khi test
select * from patients;