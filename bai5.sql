-- =========================================
-- PHÂN TÍCH & ĐỀ XUẤT
-- =========================================

-- Giải pháp 1: XÓA CỨNG (DELETE)
-- Xóa hoàn toàn các đơn hàng có Status = 'Canceled'

-- Giải pháp 2: XÓA MỀM (SOFT DELETE)
-- Không xóa dữ liệu, chỉ đánh dấu trạng thái hoặc cờ để ẩn đi
-- LỰA CHỌN GIẢI PHÁP:
-- Chọn: SOFT DELETE
-- Lý do: Vẫn giữ dữ liệu phục vụ kiểm toán nhưng không ảnh hưởng truy vấn thường

-- =========================================
-- TRIỂN KHAI
-- =========================================

-- Bước 1: Thêm cột đánh dấu đã xóa (nếu chưa có)
ALTER TABLE ORDERS
ADD IsDeleted TINYINT DEFAULT 0;

-- Bước 2: Đánh dấu các đơn bị hủy
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- =========================================
-- SỬ DỤNG
-- =========================================

-- Truy vấn thông thường (không thấy đơn bị hủy)
SELECT *
FROM ORDERS
WHERE IsDeleted = 0;

-- Khi cần kiểm toán (xem tất cả, kể cả đã hủy)
SELECT *
FROM ORDERS;