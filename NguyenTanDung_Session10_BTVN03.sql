use homework_ss10;
set sql_safe_updates = 0;

-- 3. yeu cau
-- 1. thiet ke luong du lieu: ket noi thong tin tu 3 bang:
--    departments (khoa), patients (benh nhan) va invoices (hoa don).
-- 2. tao view bao cao: tao view ten department_revenue_view
--    hien thi: ten khoa, tong so benh nhan, tong doanh thu.
-- 3. kiem thu tinh toan ven:
--    * thuc hien truy van select de kiem tra ket qua tinh toan.
--    * gia lap hanh vi cua ke toan: lenh update de thay doi doanh thu
--      truc tiep tren view va xac nhan he thong tu choi thao tac.

-- 4. du lieu mau - khoi tao cau truc bang
-- bang khoa
create table departments (
    dept_id int primary key,
    dept_name varchar(100)
);

-- bang benh nhan (luu thong tin benh nhan va khoa)
create table patients_3 (
    patient_id int primary key,
    dept_id int,
    foreign key (dept_id) references departments(dept_id)
);

-- bang hoa don
create table invoices (
    invoice_id int primary key,
    patient_id int,
    dept_id int,
    amount decimal(10, 2),
    foreign key (patient_id) references patients_3(patient_id),
    foreign key (dept_id) references departments(dept_id)
);

-- chen du lieu (luu y lieu mau)
insert into departments values (1, 'noi'), (2, 'ngoai');
insert into patients_3 values (101, 1), (102, 1), (103, 2);
insert into invoices values
    (1, 101, 1, 500.00),
    (2, 102, 1, 300.00),
    (3, 103, 2, 1000.00);

-- tao view bao cao: department_revenue_view
create view department_revenue_view as
select
    d.dept_id,
    d.dept_name       				as ten_khoa,
    count(distinct p.patient_id) 	as tong_so_benh_nhan,
    sum(i.amount)     				as tong_doanh_thu
from departments d
left join patients_3 p on p.dept_id = d.dept_id
left join invoices i on i.dept_id = d.dept_id
group by d.dept_id, d.dept_name;

-- kiem thu tinh toan ven
-- buoc 1: truy van select kiem tra ket qua
select * from department_revenue_view;

-- buoc 2: gia lap hanh vi ke toan - thu update truc tiep tren view
-- he thong se tu choi thao tac nay (view khong cho phep update)
update department_revenue_view
set tong_doanh_thu = 9999.00
where dept_id = 1;
-- ket qua mong doi: loi - "target relation department_revenue_view
-- is not updatable" hoac tuong tu tuy tung he quan tri co so du lieu.