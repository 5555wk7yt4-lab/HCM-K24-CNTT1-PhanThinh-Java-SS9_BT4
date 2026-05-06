<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>RikkeiMall - Đăng ký Gian hàng Bước 3: Xác nhận thông tin</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .header h1 {
            margin: 0;
            font-size: 28px;
        }
        .progress-bar {
            display: flex;
            justify-content: space-between;
            padding: 20px 40px;
            background: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
        }
        .step {
            flex: 1;
            text-align: center;
            position: relative;
        }
        .step::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 50%;
            width: 100%;
            height: 2px;
            background: #dee2e6;
            z-index: -1;
        }
        .step:last-child::before {
            display: none;
        }
        .step.completed::before {
            background: #6c757d;
        }
        .step-number {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #dee2e6;
            color: white;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            margin-bottom: 5px;
        }
        .step.active .step-number {
            background: #28a745;
        }
        .step.completed .step-number {
            background: #6c757d;
        }
        .step-title {
            font-size: 12px;
            color: #6c757d;
        }
        .step.active .step-title {
            color: #28a745;
            font-weight: bold;
        }
        .step.completed .step-title {
            color: #6c757d;
        }
        .form-container {
            padding: 40px;
        }
        .confirmation-section {
            margin-bottom: 30px;
        }
        .confirmation-section h3 {
            color: #333;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }
        .info-item {
            display: flex;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 5px;
            border-left: 4px solid #667eea;
        }
        .info-label {
            font-weight: 600;
            color: #495057;
            min-width: 120px;
            flex-shrink: 0;
        }
        .info-value {
            color: #212529;
            word-break: break-word;
        }
        .warning-box {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 5px;
            padding: 15px;
            margin: 20px 0;
        }
        .warning-box h4 {
            color: #856404;
            margin: 0 0 10px 0;
        }
        .warning-box p {
            color: #856404;
            margin: 5px 0;
        }
        .checkbox-group {
            margin: 20px 0;
            padding: 20px;
            background: #e8f5e8;
            border-radius: 5px;
            border: 1px solid #28a745;
        }
        .checkbox-group label {
            display: flex;
            align-items: center;
            cursor: pointer;
            font-weight: 600;
            color: #155724;
        }
        .checkbox-group input[type="checkbox"] {
            margin-right: 10px;
            transform: scale(1.2);
        }
        .btn-container {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #dee2e6;
        }
        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-success {
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
        }
        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        .btn-success:disabled {
            background: #6c757d;
            cursor: not-allowed;
            transform: none;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn-warning {
            background: #ffc107;
            color: #212529;
        }
        .empty-field {
            color: #dc3545;
            font-style: italic;
        }
        .edit-link {
            color: #667eea;
            text-decoration: none;
            font-size: 12px;
            margin-left: 10px;
        }
        .edit-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏪 RikkeiMall - Đăng ký Mở Gian hàng</h1>
            <p>Bước 3: Xác nhận thông tin và Hoàn tất</p>
        </div>
        
        <div class="progress-bar">
            <div class="step completed">
                <div class="step-number">✓</div>
                <div class="step-title">Thông tin cá nhân</div>
            </div>
            <div class="step completed">
                <div class="step-number">✓</div>
                <div class="step-title">Thông tin gian hàng</div>
            </div>
            <div class="step active">
                <div class="step-number">3</div>
                <div class="step-title">Xác nhận</div>
            </div>
        </div>
        
        <div class="form-container">
            <form:form modelAttribute="registrationData" method="post" action="/registration/step3">
                
                <!-- Thông tin cá nhân -->
                <div class="confirmation-section">
                    <h3>👤 Thông tin cá nhân 
                        <a href="/registration/edit-step1" class="edit-link">[Chỉnh sửa]</a>
                    </h3>
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">Họ và tên:</span>
                            <span class="info-value">${registrationData.hoTen}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Email:</span>
                            <span class="info-value">${registrationData.email}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Số điện thoại:</span>
                            <span class="info-value">${registrationData.soDienThoai}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngày sinh:</span>
                            <span class="info-value">${registrationData.ngaySinh}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Giới tính:</span>
                            <span class="info-value">${registrationData.gioiTinh}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Số CMND/CCCD:</span>
                            <span class="info-value">${registrationData.soCmndCccd}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngày cấp:</span>
                            <span class="info-value">${registrationData.ngayCap}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Nơi cấp:</span>
                            <span class="info-value">${registrationData.noiCap}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Địa chỉ thường trú:</span>
                            <span class="info-value">${registrationData.diaChiThuongTru}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Địa chỉ tạm trú:</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${empty registrationData.diaChiTamTru}">
                                        <span class="empty-field">Không có</span>
                                    </c:when>
                                    <c:otherwise>${registrationData.diaChiTamTru}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Tỉnh/Thành phố:</span>
                            <span class="info-value">${registrationData.tinhThanhPho}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Quận/Huyện:</span>
                            <span class="info-value">${registrationData.quanHuyen}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Phường/Xã:</span>
                            <span class="info-value">${registrationData.phuongXa}</span>
                        </div>
                    </div>
                </div>
                
                <!-- Thông tin gian hàng -->
                <div class="confirmation-section">
                    <h3>🏪 Thông tin gian hàng 
                        <a href="/registration/edit-step2" class="edit-link">[Chỉnh sửa]</a>
                    </h3>
                    <div class="info-grid">
                        <div class="info-item">
                            <span class="info-label">Tên gian hàng:</span>
                            <span class="info-value">${registrationData.tenGianHang}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Địa chỉ gian hàng:</span>
                            <span class="info-value">${registrationData.diaChiGianHang}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Loại hình KD:</span>
                            <span class="info-value">${registrationData.loaiHinhKinhDoanh}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Mã số thuế:</span>
                            <span class="info-value">${registrationData.maSoThue}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Số tài khoản:</span>
                            <span class="info-value">${registrationData.soTaiKhoanNganHang}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Ngân hàng:</span>
                            <span class="info-value">${registrationData.tenNganHang}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Chủ tài khoản:</span>
                            <span class="info-value">${registrationData.chuTaiKhoan}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Số nhân viên:</span>
                            <span class="info-value">${registrationData.soLuongNhanVien}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Năm kinh doanh:</span>
                            <span class="info-value">${registrationData.namKinhDoanh}</span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Giờ mở cửa:</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${empty registrationData.gioMoCua}">
                                        <span class="empty-field">Không có</span>
                                    </c:when>
                                    <c:otherwise>${registrationData.gioMoCua}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Giờ đóng cửa:</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${empty registrationData.gioDongCua}">
                                        <span class="empty-field">Không có</span>
                                    </c:when>
                                    <c:otherwise>${registrationData.gioDongCua}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Website:</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${empty registrationData.website}">
                                        <span class="empty-field">Không có</span>
                                    </c:when>
                                    <c:otherwise>${registrationData.website}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                    </div>
                    
                    <!-- Mô tả gian hàng -->
                    <div class="info-item" style="margin-top: 15px;">
                        <span class="info-label">Mô tả gian hàng:</span>
                        <span class="info-value">${registrationData.moTaGianHang}</span>
                    </div>
                </div>
                
                <!-- Cảnh báo xác nhận -->
                <div class="warning-box">
                    <h4>⚠️ Lưu ý quan trọng</h4>
                    <p>• Vui lòng kiểm tra kỹ tất cả thông tin trước khi xác nhận</p>
                    <p>• Sau khi xác nhận, thông tin sẽ được lưu vào hệ thống và không thể thay đổi</p>
                    <p>• Mọi thông tin sai lệch có thể dẫn đến từ chối đăng ký gian hàng</p>
                    <p>• RikkeiMall có quyền từ chối các đơn đăng ký không hợp lệ</p>
                </div>
                
                <!-- Checkbox xác nhận -->
                <div class="checkbox-group">
                    <label>
                        <form:checkbox path="xacNhanThongTin" value="true" />
                        Tôi đã kiểm tra kỹ thông tin và cam kết các thông tin trên là đúng sự thật
                    </label>
                    <p style="margin-top: 10px; font-size: 12px; color: #155724;">
                        Bằng cách tick vào ô này, bạn đồng ý với các điều khoản và điều kiện của RikkeiMall
                    </p>
                </div>
                
                <div class="btn-container">
                    <div>
                        <button type="submit" formaction="/registration/back-to-step2" class="btn btn-secondary">
                            ← Quay lại
                        </button>
                        <button type="submit" formaction="/registration/cancel" class="btn btn-warning" style="margin-left: 10px;">
                            ✕ Hủy đăng ký
                        </button>
                    </div>
                    <button type="submit" class="btn btn-success" id="submitBtn" disabled>
                        ✓ Hoàn tất đăng ký
                    </button>
                </div>
            </form:form>
        </div>
    </div>
    
    <script>
        // Enable/disable submit button based on checkbox
        document.querySelector('input[type="checkbox"]').addEventListener('change', function() {
            document.getElementById('submitBtn').disabled = !this.checked;
        });
        
        // Confirmation before final submission
        document.getElementById('submitBtn').addEventListener('click', function(e) {
            if (!confirm('Bạn có chắc chắn muốn hoàn tất đăng ký? Thông tin sẽ được lưu vào hệ thống.')) {
                e.preventDefault();
            }
        });
    </script>
</body>
</html>
