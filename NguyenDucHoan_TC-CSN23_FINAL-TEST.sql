-- TẠO CẤU TRÚC DỮ LIỆU VÀ NẠP DATA TỪ ĐỀ KIỂM TRA.

CREATE TABLE KHACH_HANG(
    MaKH INT PRIMARY KEY, 
    TenKH VARCHAR(30),
    DiaChi VARCHAR(50),
    SoDT CHAR(11)
);

CREATE TABLE PHONG(
    MaPhong INT PRIMARY KEY,
    LoaiPhong VARCHAR(20),
    SoKhachToiDa INT,
    GiaPhong DECIMAL(10,3),
    MoTa VARCHAR(255)
);

CREATE TABLE DAT_PHONG(
    MaDatPhong INT PRIMARY KEY,
    MaPhong INT,
    MaKH INT,
    NgayDat DATE,
    GioBatDau TIME,
    GioKetThuc TIME,
    TienDatCoc DECIMAL(10,3),
    GhiChu VARCHAR(255),
    TrangThaiDat VARCHAR(30),
    FOREIGN KEY (MaPhong) REFERENCES PHONG(MaPhong),
    FOREIGN KEY (MaKH) REFERENCES KHACH_HANG(MaKH)
);

CREATE TABLE DICH_VU_DI_KEM(
    MaDV INT PRIMARY KEY,
    TenDV VARCHAR(255),
    DonViTinh VARCHAR(30),
    DonGia DECIMAL(10,3)
);

CREATE TABLE CHI_TIET_SU_DUNG_DICH_VU(
    MaDatPhong INT,
    MaDV INT,
    SoLuong INT,
    PRIMARY KEY (MaDatPhong, MaDV),
    FOREIGN KEY (MaDatPhong) REFERENCES DAT_PHONG(MaDatPhong),
    FOREIGN KEY (MaDV) REFERENCES DICH_VU_DI_KEM(MaDV)
);

INSERT INTO PHONG (MaPhong, LoaiPhong, SoKhachToiDa, GiaPhong, MoTa) VALUES
(1, 'LOAI 1', 20, 60.000, ''),
(2, 'LOAI 1', 25, 80.000, ''),
(3, 'LOAI 2', 15, 50.000, ''),
(4, 'LOAI 3', 20, 50.000, '');
 
INSERT INTO KHACH_HANG (MaKH, TenKH, DiaChi, SoDT) VALUES
(1, 'MARIA OZAWA', 'HOA XUAN', '11111111111'),
(2, 'TOKUDA', 'HOA XUAN', '11111111112'),
(3, 'MIKAMI YUA', 'HOA XUAN', '11111111113'),
(4, 'NGUYEN VAN D', 'HOA XUAN', '11111111114');
 
INSERT INTO DICH_VU_DI_KEM (MaDV, TenDV, DonViTinh, DonGia) VALUES
(1, 'HOT GIRL', 'EM', 10.000),
(2, 'HOA HAU', 'EM', 20.000),
(3, 'BEER', 'lon', 10.000),
(4, 'TRAI CAY', 'DIA', 35.000);
 
INSERT INTO DAT_PHONG (MaDatPhong, MaPhong, MaKH, NgayDat, GioBatDau, GioKetThuc, TienDatCoc, GhiChu, TrangThaiDat) VALUES
(1, 1, 2, '2018-03-26', '11:00:00', '13:00:00', 100.000, '', 'DA DAT'),
(2, 1, 3, '2018-03-27', '17:15:00', '19:15:00', 50.000, '', 'DA HUY'),
(3, 2, 2, '2018-03-26', '20:30:00', '22:15:00', 100.000, '', 'DA DAT'),
(4, 3, 1, '2018-04-01', '19:30:00', '21:15:00', 200.000, '', 'DA DAT');
 
INSERT INTO CHI_TIET_SU_DUNG_DICH_VU (MaDatPhong, MaDV, SoLuong) VALUES
(1, 1, 20),
(1, 2, 10),
(1, 3, 3),
(2, 2, 10),
(2, 3, 1),
(3, 3, 2),
(3, 4, 10);

-- ---------------------------------------------------
-- BÀI TEST CUỐI KHÓA LỚP TC-CSN23

-- Câu 1: Liệt kê MaDatPhong, MaDV, SoLuong có số lượng từ 4 đến 9
SELECT MaDatPhong, MaDV, SoLuong
FROM CHI_TIET_SU_DUNG_DICH_VU
WHERE SoLuong BETWEEN 4 AND 9;


-- Câu 2: Cập nhật trường GiaPhong thuộc bảng PHONG tăng thêm 10,000 VND cho phòng có số khách tối đa > 10
UPDATE PHONG
SET GiaPhong = GiaPhong + 10000
WHERE SoKhachToiDa > 10;


-- Câu 3: Xóa các đơn đặt phòng có trạng thái "Da huy"
DELETE FROM DAT_PHONG
WHERE TrangThaiDat = 'Da huy';


-- Câu 4: Tìm khách hàng có tên bắt đầu bằng "H" hoặc "NM" và dài không quá 20 ký tự
SELECT TenKH
FROM KHACH_HANG
WHERE (TenKH LIKE 'H%' OR TenKH LIKE 'NM%')
  AND LEN(TenKH) <= 20;


-- Câu 5: Hiển thị danh sách tên khách hàng không trùng lặp (Bằng 2 cách)
SELECT DISTINCT TenKH 
FROM KHACH_HANG;

-- Câu 6: Tìm các dịch vụ đi kèm thỏa mãn điều kiện về đơn vị tính và đơn giá
SELECT MaDV, TenDV, DonViTinh, DonGia
FROM DICH_VU_DI_KEM
WHERE (DonViTinh = 'lon' AND DonGia > 10000)
   OR (DonViTinh = 'cai' AND DonGia < 5000);


-- Câu 7: Hiển thị chi tiết các đơn đặt phòng trong năm 2016, 2017 có giá phòng > 50,000 VNĐ
SELECT 
    DAT_PHONG.MaDatPhong, 
    DAT_PHONG.MaPhong, 
    PHONG.LoaiPhong, 
    PHONG.SoKhachToiDa, 
    PHONG.GiaPhong, 
    DAT_PHONG.MaKH, 
    KHACH_HANG.TenKH, 
    KHACH_HANG.SoDT, 
    DAT_PHONG.NgayDat, 
    DAT_PHONG.GioBatDau, 
    DAT_PHONG.GioKetThuc, 
    CHI_TIET_SU_DUNG_DICH_VU.MaDV, 
    CHI_TIET_SU_DUNG_DICH_VU.SoLuong, 
    DICH_VU_DI_KEM.DonGia
FROM DAT_PHONG
JOIN PHONG ON DAT_PHONG.MaPhong = PHONG.MaPhong
JOIN KHACH_HANG ON DAT_PHONG.MaKH = KHACH_HANG.MaKH
JOIN CHI_TIET_SU_DUNG_DICH_VU ON DAT_PHONG.MaDatPhong = CHI_TIET_SU_DUNG_DICH_VU.MaDatPhong
JOIN DICH_VU_DI_KEM ON CHI_TIET_SU_DUNG_DICH_VU.MaDV = DICH_VU_DI_KEM.MaDV
WHERE (YEAR(DAT_PHONG.NgayDat) = 2016 OR YEAR(DAT_PHONG.NgayDat) = 2017)
  AND PHONG.GiaPhong > 50000;


-- ---------------------------------------------------
-- PHẦN III: TÍNH TOÁN VÀ THỐNG KÊ DỮ LIỆU
-- ---------------------------------------------------

-- Câu 8: Tính tổng tiền hát, tiền dịch vụ và tổng thanh toán của từng đơn đặt phòng
SELECT 
    DAT_PHONG.MaDatPhong,
    PHONG.MaPhong,
    PHONG.LoaiPhong,
    PHONG.GiaPhong,
    KHACH_HANG.TenKH,
    DAT_PHONG.NgayDat,
    
    -- 1. Tiền hát = Giá phòng * (Giờ kết thúc - Giờ bắt đầu)
    PHONG.GiaPhong * (DAT_PHONG.GioKetThuc - DAT_PHONG.GioBatDau) AS TongTienHat,
    
    -- 2. Tiền dịch vụ = Tổng của (Số lượng * Đơn giá)
    SUM(CHI_TIET_SU_DUNG_DICH_VU.SoLuong * DICH_VU_DI_KEM.DonGia) AS TongTienSuDungDichVu,
    
    -- 3. Tổng thanh toán = Tiền hát + Tiền dịch vụ
    (PHONG.GiaPhong * (DAT_PHONG.GioKetThuc - DAT_PHONG.GioBatDau)) 
    + SUM(CHI_TIET_SU_DUNG_DICH_VU.SoLuong * DICH_VU_DI_KEM.DonGia) AS ThongTinThanhToan

FROM DAT_PHONG
JOIN PHONG ON DAT_PHONG.MaPhong = PHONG.MaPhong
JOIN KHACH_HANG ON DAT_PHONG.MaKH = KHACH_HANG.MaKH
LEFT JOIN CHI_TIET_SU_DUNG_DICH_VU ON DAT_PHONG.MaDatPhong = CHI_TIET_SU_DUNG_DICH_VU.MaDatPhong
LEFT JOIN DICH_VU_DI_KEM ON CHI_TIET_SU_DUNG_DICH_VU.MaDV = DICH_VU_DI_KEM.MaDV
GROUP BY 
    DAT_PHONG.MaDatPhong,
    PHONG.MaPhong,
    PHONG.LoaiPhong,
    PHONG.GiaPhong,
    KHACH_HANG.TenKH,
    DAT_PHONG.NgayDat,
    DAT_PHONG.GioBatDau,
    DAT_PHONG.GioKetThuc;