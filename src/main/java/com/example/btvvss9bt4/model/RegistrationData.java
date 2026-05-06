package com.example.btvvss9bt4.model;

import jakarta.validation.constraints.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

/**
 * Model class to hold registration data across 3 steps
 * Step 1: Personal Information
 * Step 2: Shop Information  
 * Step 3: Confirmation & Final submission
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RegistrationData {
    
    // ========== STEP 1: PERSONAL INFORMATION ==========
    
    @NotBlank(message = "Họ và tên không được để trống")
    @Size(min = 2, max = 100, message = "Họ và tên phải từ 2-100 ký tự")
    private String hoTen;
    
    @NotBlank(message = "Email không được để trống")
    @Email(message = "Email không hợp lệ")
    private String email;
    
    @NotBlank(message = "Số điện thoại không được để trống")
    @Pattern(regexp = "^[0-9]{10,11}$", message = "Số điện thoại phải có 10-11 chữ số")
    private String soDienThoai;
    
    @NotBlank(message = "Ngày sinh không được để trống")
    private String ngaySinh;
    
    @NotBlank(message = "Giới tính không được để trống")
    private String gioiTinh;
    
    @NotBlank(message = "Số CMND/CCCD không được để trống")
    @Pattern(regexp = "^[0-9]{9,12}$", message = "Số CMND/CCCD phải có 9-12 chữ số")
    private String soCmndCccd;
    
    @NotBlank(message = "Ngày cấp không được để trống")
    private String ngayCap;
    
    @NotBlank(message = "Nơi cấp không được để trống")
    private String noiCap;
    
    @NotBlank(message = "Địa chỉ thường trú không được để trống")
    private String diaChiThuongTru;
    
    private String diaChiTamTru;
    
    @NotBlank(message = "Tỉnh/Thành phố không được để trống")
    private String tinhThanhPho;
    
    @NotBlank(message = "Quận/Huyện không được để trống")
    private String quanHuyen;
    
    @NotBlank(message = "Phường/Xã không được để trống")
    private String phuongXa;
    
    // ========== STEP 2: SHOP INFORMATION ==========
    
    @NotBlank(message = "Tên gian hàng không được để trống")
    @Size(min = 2, max = 100, message = "Tên gian hàng phải từ 2-100 ký tự")
    private String tenGianHang;
    
    @NotBlank(message = "Địa chỉ gian hàng không được để trống")
    private String diaChiGianHang;
    
    @NotBlank(message = "Mô tả gian hàng không được để trống")
    @Size(max = 1000, message = "Mô tả không quá 1000 ký tự")
    private String moTaGianHang;
    
    @NotBlank(message = "Loại hình kinh doanh không được để trống")
    private String loaiHinhKinhDoanh;
    
    @NotBlank(message = "Mã số thuế không được để trống")
    @Pattern(regexp = "^[0-9]{10}$", message = "Mã số thuế phải có 10 chữ số")
    private String maSoThue;
    
    @NotBlank(message = "Số tài khoản ngân hàng không được để trống")
    private String soTaiKhoanNganHang;
    
    @NotBlank(message = "Tên ngân hàng không được để trống")
    private String tenNganHang;
    
    @NotBlank(message = "Chủ tài khoản không được để trống")
    private String chuTaiKhoan;
    
    private String website;
    private String fanpageFacebook;
    private String instagram;
    private String zalo;
    
    @Min(value = 1, message = "Số lượng nhân viên phải lớn hơn 0")
    private Integer soLuongNhanVien;
    
    @NotNull(message = "Năm kinh doanh không được để trống")
    @Min(value = 1900, message = "Năm kinh doanh không hợp lệ")
    private Integer namKinhDoanh;
    
    // ========== ADDITIONAL FIELDS (to reach 50 fields) ==========
    
    private String logoGianHang;
    private String bannerGianHang;
    private String gioMoCua;
    private String gioDongCua;
    private String ngayBatDauKinhDoanh;
    private String chungNhanKinhDoanh;
    private String giayPhepKinhDoanh;
    private String soDienThoaiGianHang;
    private String emailGianHang;
    private String fax;
    private String maBuuChinh;
    private String kinhDo;
    private String viDo;
    private String khuVucGiaoHang;
    private String phuongThucVanChuyen;
    private String thoiGianGiaoHang;
    private String phiVanChuyen;
    private String chinhSachDoiTra;
    private String chinhSachBaoHanh;
    private String dieuKhoanSuDung;
    private String quyenRiengTu;
    private String thanhToanKhiNhanHang;
    private String thanhToanChuyenKhoan;
    private String thanhToanTheTinDung;
    private String viDienTu;
    private String khoangGiaSanPham;
    private String danhMucSanPham;
    private String thuongHieu;
    private String khuyenMai;
    private String danhGiaKhachHang;
    private String xacNhanThongTin;
    
    // ========== UTILITY METHODS ==========
    
    /**
     * Check if step 1 data is complete
     */
    public boolean isStep1Complete() {
        return hoTen != null && !hoTen.trim().isEmpty() &&
               email != null && !email.trim().isEmpty() &&
               soDienThoai != null && !soDienThoai.trim().isEmpty() &&
               ngaySinh != null && !ngaySinh.trim().isEmpty() &&
               gioiTinh != null && !gioiTinh.trim().isEmpty() &&
               soCmndCccd != null && !soCmndCccd.trim().isEmpty() &&
               ngayCap != null && !ngayCap.trim().isEmpty() &&
               noiCap != null && !noiCap.trim().isEmpty() &&
               diaChiThuongTru != null && !diaChiThuongTru.trim().isEmpty() &&
               tinhThanhPho != null && !tinhThanhPho.trim().isEmpty() &&
               quanHuyen != null && !quanHuyen.trim().isEmpty() &&
               phuongXa != null && !phuongXa.trim().isEmpty();
    }
    
    /**
     * Check if step 2 data is complete
     */
    public boolean isStep2Complete() {
        return tenGianHang != null && !tenGianHang.trim().isEmpty() &&
               diaChiGianHang != null && !diaChiGianHang.trim().isEmpty() &&
               moTaGianHang != null && !moTaGianHang.trim().isEmpty() &&
               loaiHinhKinhDoanh != null && !loaiHinhKinhDoanh.trim().isEmpty() &&
               maSoThue != null && !maSoThue.trim().isEmpty() &&
               soTaiKhoanNganHang != null && !soTaiKhoanNganHang.trim().isEmpty() &&
               tenNganHang != null && !tenNganHang.trim().isEmpty() &&
               chuTaiKhoan != null && !chuTaiKhoan.trim().isEmpty();
    }
    
    /**
     * Check if all data is complete for final submission
     */
    public boolean isComplete() {
        return isStep1Complete() && isStep2Complete();
    }
    
    /**
     * Get summary for confirmation page
     */
    public String getSummary() {
        return String.format(
            "Thông tin cá nhân: %s | %s | %s\n" +
            "Thông tin gian hàng: %s | %s | %s",
            hoTen, email, soDienThoai,
            tenGianHang, diaChiGianHang, loaiHinhKinhDoanh
        );
    }
}
