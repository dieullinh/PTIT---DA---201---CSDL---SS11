CREATE DATABASE AlphaBooks;
USE AlphaBooks;

-- BAI 1 ----------------------------------------------------------------------

CREATE TABLE Sach (
id_sach INT PRIMARY KEY,
ten_sach NVARCHAR(255),
tac_gia NVARCHAR(100),
gia_ban DECIMAL(10, 2)
);

CREATE TABLE ChiTietDonHang (
id_chi_tiet INT PRIMARY KEY,
id_don_hang INT,
id_sach INT,
so_luong INT
);

INSERT INTO Sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES
(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),
(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),
(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),
(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);

 INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES
(1, 501, 102, 1),
(2, 501, 103, 2),
(3, 502, 101, 1),
(4, 503, 102, 3);

SELECT 
    ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban
FROM ChiTietDonHang ctdh
INNER JOIN Sach s 
    ON ctdh.id_sach = s.id_sach;

SELECT 
    ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban,
    (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s 
    ON ctdh.id_sach = s.id_sach;

SELECT 
    ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban,
    (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s 
    ON ctdh.id_sach = s.id_sach
ORDER BY doanh_thu_dong DESC;

-- BAI 2 -----------------------------------------------------------------------------

CREATE DATABASE TheCoffeeHouse;
USE TheCoffeeHouse;

CREATE TABLE KhachHang (
    id_khach_hang INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE GiaoDich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    ngay_giao_dich DATE,
    so_tien DECIMAL(10, 2),
    FOREIGN KEY (id_khach_hang) REFERENCES KhachHang(id_khach_hang)
);

INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES
(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),
(2, N'Trần Thị Bình', 'binh.tran@email.com'),
(3, N'Lê Minh Cường', 'cuong.le@email.com'),
(4, N'Phạm Thị Dung', 'dung.pham@email.com');

INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES
(1001, 1, '2023-10-25', 150000),
(1002, 3, '2023-10-26', 95000),
(1003, 1, '2023-10-28', 210000);

SELECT 
    kh.ho_ten,
    kh.email,
    gd.id_giao_dich,
    gd.so_tien
FROM KhachHang kh
LEFT JOIN GiaoDich gd
    ON kh.id_khach_hang = gd.id_khach_hang;

SELECT 
    kh.ho_ten,
    kh.email,
    gd.id_giao_dich,
    gd.so_tien
FROM KhachHang kh
LEFT JOIN GiaoDich gd
    ON kh.id_khach_hang = gd.id_khach_hang
WHERE gd.id_giao_dich IS NOT NULL
ORDER BY gd.so_tien DESC;

SELECT 
    kh.ho_ten,
    kh.email
FROM KhachHang kh
LEFT JOIN GiaoDich gd
    ON kh.id_khach_hang = gd.id_khach_hang
WHERE gd.id_giao_dich IS NULL;

-- BAI 3 -----------------------------------------------------------------------------

CREATE DATABASE FPTSoftware;
USE FPTSoftware;

CREATE TABLE NhanVien (
    id_nhan_vien INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    chuc_vu NVARCHAR(100),
    id_quan_ly INT
);

INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES
(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),
(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),
(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),
(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),
(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);

SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql
    ON nv.id_quan_ly = ql.id_nhan_vien;

SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql
    ON nv.id_quan_ly = ql.id_nhan_vien
WHERE ql.ho_ten = N'Trần Văn Hùng';

SELECT 
    nv.ho_ten AS TenNhanVien,
    nv.chuc_vu AS ChucVuNhanVien,
    ql.ho_ten AS TenQuanLy,
    ql.chuc_vu AS ChucVuQuanLy
FROM NhanVien nv
LEFT JOIN NhanVien ql
    ON nv.id_quan_ly = ql.id_nhan_vien;
    
    -- BAI 4 ------------------------------------------------------------------------
    
CREATE DATABASE TikiInventory;
USE TikiInventory;

CREATE TABLE SanPham (
    id_san_pham VARCHAR(10) PRIMARY KEY,
    ten_san_pham NVARCHAR(255),
    danh_muc NVARCHAR(100)
);

CREATE TABLE KhoHang (
    id_kho INT PRIMARY KEY,
    id_san_pham VARCHAR(10),
    so_luong_ton INT
);

INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES
('SP001', N'Điện thoại iPhone 15', N'Điện tử'),
('SP002', N'Laptop Dell XPS', N'Điện tử'),
('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');

INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES
(1, 'SP001', 50),
(2, 'SP003', 120),
(3, 'SP004', 30),
(4, 'SP005', 15);

SELECT 
    kh.id_kho,
    kh.id_san_pham,
    kh.so_luong_ton,
    sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh
    ON sp.id_san_pham = kh.id_san_pham;

SELECT 
    kh.id_kho,
    kh.id_san_pham,
    kh.so_luong_ton,
    sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh
    ON sp.id_san_pham = kh.id_san_pham
WHERE sp.ten_san_pham IS NOT NULL;

SELECT 
    kh.id_kho,
    kh.id_san_pham,
    kh.so_luong_ton,
    sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh
    ON sp.id_san_pham = kh.id_san_pham
WHERE sp.ten_san_pham IS NULL;

-- BAI 5 --------------------------------------------------------------------------

CREATE DATABASE WinMart;
USE WinMart;

CREATE TABLE NhaCungCap (
    id_ncc INT PRIMARY KEY,
    ten_ncc NVARCHAR(100)
);

CREATE TABLE SanPham (
    id_sp INT PRIMARY KEY,
    ten_sp NVARCHAR(100),
    id_ncc INT
);

CREATE TABLE ChiTietDonHang (
    id_don_hang INT,
    id_sp INT,
    so_luong INT,
    PRIMARY KEY (id_don_hang, id_sp)
);

INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES
(1, N'Vinamilk'),
(2, N'Orion'),
(3, N'Acecook');

INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES
(101, N'Sữa tươi tiệt trùng', 1),
(102, N'Sữa chua Probi', 1),
(201, N'Bánh Chocopie', 2),
(301, N'Mì Hảo Hảo', 3);

INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES
(1001, 101, 5),
(1001, 301, 10),
(1002, 201, 3),
(1003, 102, 12),
(1003, 101, 4);

SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp
    ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc
    ON sp.id_ncc = ncc.id_ncc;

SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp
    ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc
    ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk';

SELECT 
    ctdh.id_don_hang,
    sp.ten_sp,
    ncc.ten_ncc,
    ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp
    ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc
    ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk'
ORDER BY ctdh.so_luong DESC;

-- BAI 6 ---------------------------------------------------------------------------------

CREATE TABLE KhachHang (
    id_kh INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    kenh_dang_ky NVARCHAR(50),
    id_nguoi_gioi_thieu INT
);

INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES
(1, N'An', 'Facebook Ads', NULL),
(2, N'Bình', N'Chi nhánh', NULL),
(3, N'Cường', N'Bạn bè giới thiệu', 1),
(4, N'Dũng', 'Google Ads', NULL),
(5, N'Giang', N'Bạn bè giới thiệu', 2),
(6, N'Hương', N'Bạn bè giới thiệu', 1);

SELECT 
    kh.ho_ten AS NguoiDuocGioiThieu,
    gt.ho_ten AS NguoiGioiThieu,
    gt.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh
LEFT JOIN KhachHang gt
    ON kh.id_nguoi_gioi_thieu = gt.id_kh
WHERE kh.id_nguoi_gioi_thieu IS NOT NULL;

SELECT 
    kh.ho_ten AS NguoiDuocGioiThieu,
    gt.ho_ten AS NguoiGioiThieu,
    gt.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh
INNER JOIN KhachHang gt
    ON kh.id_nguoi_gioi_thieu = gt.id_kh
WHERE gt.kenh_dang_ky = 'Facebook Ads';

SELECT 
    kh.ho_ten AS NguoiDuocGioiThieu,
    gt.ho_ten AS NguoiGioiThieu,
    gt.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM KhachHang kh
INNER JOIN KhachHang gt
    ON kh.id_nguoi_gioi_thieu = gt.id_kh
WHERE gt.kenh_dang_ky = N'Chi nhánh';

-- BAI 7 ----------------------------------------------------------------------------

SELECT 
    c.name AS Ten_The_Loai,
    COUNT(r.rental_id) AS So_Luot_Thue
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
INNER JOIN film f ON fc.film_id = f.film_id
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY So_Luot_Thue DESC
LIMIT 5;

SELECT 
    f.title AS Ten_Phim_Chua_Nhap
FROM film f
LEFT JOIN inventory i 
       ON f.film_id = i.film_id
WHERE i.inventory_id IS NULL;

-- BAI 8 ------------------------------------------------------------------------------
SELECT 
    CONCAT(c1.first_name, ' ', c1.last_name) AS Ten_Khach_Hang_1,
    CONCAT(c2.first_name, ' ', c2.last_name) AS Ten_Khach_Hang_2,
    c1.email AS Email_Khach_Hang_1,
    city.city AS Ten_Thanh_Pho
FROM customer c1
JOIN customer c2 
    ON c1.address_id = c2.address_id      
    AND c1.customer_id < c2.customer_id   
JOIN address a1 
    ON c1.address_id = a1.address_id
JOIN city 
    ON a1.city_id = city.city_id
ORDER BY city.city, Ten_Khach_Hang_1;

-- BAI 9 ----------------------------------------------------------------------
WITH potential_matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM category c
    CROSS JOIN country co
)

WITH potential_matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM category c
    CROSS JOIN country co
)

WITH potential_matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM category c
    CROSS JOIN country co
),

actual_rentals AS (
    SELECT 
        fc.category_id,
        co.country_id,
        COUNT(*) AS tong_so_luot_thue
    FROM rental r
    JOIN inventory i ON r.inventory_id = i.inventory_id
    JOIN film f ON i.film_id = f.film_id
    JOIN film_category fc ON f.film_id = fc.film_id
    JOIN customer cu ON r.customer_id = cu.customer_id
    JOIN address a ON cu.address_id = a.address_id
    JOIN city ci ON a.city_id = ci.city_id
    JOIN country co ON ci.country_id = co.country_id
    GROUP BY fc.category_id, co.country_id
)

SELECT 
    pm.Ten_Quoc_Gia,
    pm.Ten_The_Loai,
    COALESCE(ar.tong_so_luot_thue, 0) AS Tong_So_Luot_Thue
FROM potential_matrix pm
LEFT JOIN actual_rentals ar
    ON pm.category_id = ar.category_id
    AND pm.country_id = ar.country_id
ORDER BY pm.Ten_Quoc_Gia, pm.Ten_The_Loai;



