<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>RikkeiMall - Đăng ký Gian hàng Bước 1: Thông tin cá nhân</title>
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
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏪 RikkeiMall - Đăng ký Mở Gian hàng</h1>
            <p>Bước 1: Thông tin cá nhân</p>
        </div>
        
        <div class="progress-bar">
            <div class="step active">
                <div class="step-number">1</div>
                <div class="step-title">Thông tin cá nhân</div>
            </div>
            <div class="step">
                <div class="step-number">2</div>
                <div class="step-title">Thông tin gian hàng</div>
            </div>
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-title">Xác nhận</div>
            </div>
        </div>
        
        <div class="form-container">
            <form:form modelAttribute="registrationData" method="post" action="/registration/step1">
                <h3>📋 Thông tin cá nhân</h3>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Họ và tên <span class="required">*</span></label>
                        <form:input path="hoTen" placeholder="Nhập họ và tên đầy đủ" />
                        <form:errors path="hoTen" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Email <span class="required">*</span></label>
                        <form:input path="email" type="email" placeholder="example@email.com" />
                        <form:errors path="email" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Số điện thoại <span class="required">*</span></label>
                        <form:input path="soDienThoai" placeholder="09xxxxxxxx" />
                        <form:errors path="soDienThoai" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Ngày sinh <span class="required">*</span></label>
                        <form:input path="ngaySinh" type="date" />
                        <form:errors path="ngaySinh" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Giới tính <span class="required">*</span></label>
                        <form:select path="gioiTinh">
                            <form:option value="">-- Chọn giới tính --</form:option>
                            <form:option value="Nam">Nam</form:option>
                            <form:option value="Nữ">Nữ</form:option>
                            <form:option value="Khác">Khác</form:option>
                        </form:select>
                        <form:errors path="gioiTinh" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Số CMND/CCCD <span class="required">*</span></label>
                        <form:input path="soCmndCccd" placeholder="Nhập số CMND hoặc CCCD" />
                        <form:errors path="soCmndCccd" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Ngày cấp <span class="required">*</span></label>
                        <form:input path="ngayCap" type="date" />
                        <form:errors path="ngayCap" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Nơi cấp <span class="required">*</span></label>
                        <form:input path="noiCap" placeholder="Nhập nơi cấp" />
                        <form:errors path="noiCap" cssClass="error" />
                    </div>
                </div>
                
                <h3>🏠 Địa chỉ</h3>
                
                <div class="form-group">
                    <label>Địa chỉ thường trú <span class="required">*</span></label>
                    <form:input path="diaChiThuongTru" placeholder="Số nhà, tên đường" />
                    <form:errors path="diaChiThuongTru" cssClass="error" />
                </div>
                
                <div class="form-group">
                    <label>Địa chỉ tạm trú</label>
                    <form:input path="diaChiTamTru" placeholder="Nếu khác địa chỉ thường trú" />
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label>Tỉnh/Thành phố <span class="required">*</span></label>
                        <form:select path="tinhThanhPho">
                            <form:option value="">-- Chọn Tỉnh/Thành phố --</form:option>
                            <form:option value="Hà Nội">Hà Nội</form:option>
                            <form:option value="TP. Hồ Chí Minh">TP. Hồ Chí Minh</form:option>
                            <form:option value="Đà Nẵng">Đà Nẵng</form:option>
                            <form:option value="Hải Phòng">Hải Phòng</form:option>
                            <form:option value="Cần Thơ">Cần Thơ</form:option>
                        </form:select>
                        <form:errors path="tinhThanhPho" cssClass="error" />
                    </div>
                    <div class="form-group">
                        <label>Quận/Huyện <span class="required">*</span></label>
                        <form:input path="quanHuyen" placeholder="Nhập quận/huyện" />
                        <form:errors path="quanHuyen" cssClass="error" />
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Phường/Xã <span class="required">*</span></label>
                    <form:input path="phuongXa" placeholder="Nhập phường/xã" />
                    <form:errors path="phuongXa" cssClass="error" />
                </div>
                
                <div class="btn-container">
                    <button type="button" class="btn btn-secondary" onclick="window.location.href='/'">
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
