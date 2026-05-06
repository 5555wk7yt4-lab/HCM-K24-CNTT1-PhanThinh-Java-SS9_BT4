<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>RikkeiMall - Đăng ký Gian hàng Bước 2: Thông tin Gian hàng</title>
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
            max-width: 800px;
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
        .step.active::before {
            background: #28a745;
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
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #333;
        }
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #e9ecef;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
        }
        .form-group .error {
            color: #dc3545;
            font-size: 12px;
            margin-top: 5px;
        }
        .form-row {
            display: flex;
            gap: 20px;
        }
        .form-row .form-group {
            flex: 1;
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
        .btn-primary {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .required {
            color: #dc3545;
        }
        .summary-box {
            background: #e8f5e8;
            border: 1px solid #28a745;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        }
        .summary-box h4 {
            margin: 0 0 10px 0;
            color: #155724;
        }
        .summary-item {
            margin: 5px 0;
            font-size: 14px;
            color: #155724;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏪 RikkeiMall - Đăng ký Mở Gian hàng</h1>
            <p>Bước 2: Thông tin Gian hàng</p>
        </div>
        
        <div class="progress-bar">
            <div class="step completed">
                <div class="step-number">✓</div>
                <div class="step-title">Thông tin cá nhân</div>
            </div>
            <div class="step active">
                <div class="step-number">2</div>
                <div class="step-title">Thông tin gian hàng</div>
            </div>
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-title">Xác nhận</div>
            </div>
        </div>
        
        <div class="form-container">
            <!-- Summary of Step 1 -->
            <div class="summary-box">
                <h4>📋 Thông tin cá nhân đã nhập:</h4>
                <div class="summary-item"><strong>Họ tên:</strong> ${registrationData.hoTen}</div>
                <div class="summary-item"><strong>Email:</strong> ${registrationData.email}</div>
                <div class="summary-item"><strong>SĐT:</strong> ${registrationData.soDienThoai}</div>
                <div class="summary-item"><strong>Địa chỉ:</strong> ${registrationData.diaChiThuongTru}, ${registrationData.phuongXa}, ${registrationData.quanHuyen}, ${registrationData.tinhThanhPho}</div>
            </div>
            
            <form:form modelAttribute="registrationData" method="post" action="/registration/step2">
                <h3>🏪 Thông tin cơ bản gian hàng</h3>
                
                <div class="form-group">
                    <label>Tên gian hàng <span class="required">*</span></label>
                    <form:input path="tenGianHang" placeholder="Nhập tên gian hàng của bạn" />
                    <form:errors path="tenGianHang" cssClass="error" />
                </div>
                
                <div class="form-group">
                    <label>Địa chỉ gian hàng <span class="required">*</span></label>
                    <form:input path="diaChiGianHang" placeholder="Địa chỉ cụ thể của gian hàng" />
                    <form:errors path="diaChiGianHang" cssClass="error" />
                </div>
                
                <div class="form-group">
                    <label>Mô tả gian hàng <span class="required">*</span></label>
                    <form:textarea path="moTaGianHang" rows="4" placeholder="Mô tả chi tiết về gian hàng, sản phẩm kinh doanh..." />
                    <form:errors path="moTaGianHang" cssClass="error" />
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Loại hình kinh doanh <span class="required">*</span></label>
                        <form:select path="loaiHinhKinhDoanh">
                            <form:option value="">-- Chọn loại hình --</form:option>
                            <form:option value="Thời trang">Thời trang</form:option>
                            <form:option value="Đồ điện tử">Đồ điện tử</form:option>
                            <form:option value="Mỹ phẩm">Mỹ phẩm</form:option>
                            <form:option value="Thực phẩm">Thực phẩm</form:option>
                            <form:option value="Sách">Sách</form:option>
                            <form:option value="Đồ gia dụng">Đồ gia dụng</form:option>
                            <form:option value="Khác">Khác</form:option>
                        </form:select>
                        <form:errors path="loaiHinhKinhDoanh" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Năm bắt đầu kinh doanh <span class="required">*</span></label>
                        <form:input path="namKinhDoanh" type="number" placeholder="2024" />
                        <form:errors path="namKinhDoanh" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Số lượng nhân viên <span class="required">*</span></label>
                        <form:input path="soLuongNhanVien" type="number" placeholder="Số nhân viên hiện tại" />
                        <form:errors path="soLuongNhanVien" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Giờ mở cửa</label>
                        <form:input path="gioMoCua" type="time" placeholder="08:00" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Giờ đóng cửa</label>
                        <form:input path="gioDongCua" type="time" placeholder="22:00" />
                    </div>
                    <div class="form-group">
                        <label>Số điện thoại gian hàng</label>
                        <form:input path="soDienThoaiGianHang" placeholder="SĐT liên hệ của gian hàng" />
                    </div>
                </div>
                
                <h3>💳 Thông tin tài chính</h3>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Mã số thuế <span class="required">*</span></label>
                        <form:input path="maSoThue" placeholder="Mã số thuế của doanh nghiệp" />
                        <form:errors path="maSoThue" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Số tài khoản ngân hàng <span class="required">*</span></label>
                        <form:input path="soTaiKhoanNganHang" placeholder="Số tài khoản nhận tiền" />
                        <form:errors path="soTaiKhoanNganHang" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Tên ngân hàng <span class="required">*</span></label>
                        <form:select path="tenNganHang">
                            <form:option value="">-- Chọn ngân hàng --</form:option>
                            <form:option value="Vietcombank">Vietcombank</form:option>
                            <form:option value="Techcombank">Techcombank</form:option>
                            <form:option value="Vietinbank">Vietinbank</form:option>
                            <form:option value="ACB">ACB</form:option>
                            <form:option value="MB Bank">MB Bank</form:option>
                            <form:option value="TPBank">TPBank</form:option>
                            <form:option value="Khác">Khác</form:option>
                        </form:select>
                        <form:errors path="tenNganHang" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Chủ tài khoản <span class="required">*</span></label>
                        <form:input path="chuTaiKhoan" placeholder="Tên chủ tài khoản" />
                        <form:errors path="chuTaiKhoan" cssClass="error" />
                    </div>
                </div>
                
                <h3>🌐 Mạng xã hội & Website</h3>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Website</label>
                        <form:input path="website" type="url" placeholder="https://example.com" />
                    </div>
                    <div class="form-group">
                        <label>Fanpage Facebook</label>
                        <form:input path="fanpageFacebook" placeholder="https://facebook.com/pagename" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Instagram</label>
                        <form:input path="instagram" placeholder="@instagram_username" />
                    </div>
                    <div class="form-group">
                        <label>Zalo</label>
                        <form:input path="zalo" placeholder="Số Zalo" />
                    </div>
                </div>
                
                <div class="btn-container">
                    <button type="submit" formaction="/registration/back-to-step1" class="btn btn-secondary">
                        ← Quay lại
                    </button>
                    <button type="submit" class="btn btn-primary">
                        Tiếp tục →
                    </button>
                </div>
            </form:form>
        </div>
    </div>
</body>
</html>
