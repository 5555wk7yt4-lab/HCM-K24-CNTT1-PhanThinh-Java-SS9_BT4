<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>RikkeiMall - Đăng ký Thành công</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            max-width: 600px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            text-align: center;
        }
        .success-header {
            background: linear-gradient(45deg, #28a745, #20c997);
            color: white;
            padding: 40px;
        }
        .success-icon {
            font-size: 80px;
            margin-bottom: 20px;
            animation: bounce 1s infinite;
        }
        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-20px);
            }
            60% {
                transform: translateY(-10px);
            }
        }
        .success-header h1 {
            margin: 0;
            font-size: 32px;
            font-weight: 700;
        }
        .success-header p {
            margin: 10px 0 0 0;
            font-size: 18px;
            opacity: 0.9;
        }
        .content {
            padding: 40px;
        }
        .info-box {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
            text-align: left;
            border-left: 4px solid #28a745;
        }
        .info-box h3 {
            color: #28a745;
            margin: 0 0 15px 0;
            font-size: 18px;
        }
        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #dee2e6;
        }
        .info-item:last-child {
            border-bottom: none;
        }
        .info-label {
            font-weight: 600;
            color: #495057;
        }
        .info-value {
            color: #212529;
            font-weight: 500;
        }
        .next-steps {
            background: #e8f5e8;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
        }
        .next-steps h3 {
            color: #155724;
            margin: 0 0 15px 0;
        }
        .step-item {
            display: flex;
            align-items: flex-start;
            margin: 10px 0;
            text-align: left;
        }
        .step-number {
            background: #28a745;
            color: white;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            margin-right: 15px;
            flex-shrink: 0;
        }
        .step-text {
            color: #155724;
            line-height: 1.5;
        }
        .btn-container {
            margin-top: 30px;
        }
        .btn {
            display: inline-block;
            padding: 15px 30px;
            margin: 0 10px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-primary {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background: #5a6268;
            transform: translateY(-2px);
        }
        .contact-info {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
        }
        .contact-info h3 {
            color: #856404;
            margin: 0 0 10px 0;
        }
        .contact-item {
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 8px 0;
            color: #856404;
        }
        .contact-item span {
            margin: 0 8px;
        }
        .timer {
            font-size: 14px;
            color: #6c757d;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-header">
            <div class="success-icon">✓</div>
            <h1>Đăng ký thành công!</h1>
            <p>Gian hàng của bạn đã được ghi nhận thành công</p>
        </div>
        
        <div class="content">
            <div class="info-box">
                <h3>📋 Thông tin đăng ký</h3>
                <div class="info-item">
                    <span class="info-label">Mã đăng ký:</span>
                    <span class="info-value">#${registrationId}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Tên gian hàng:</span>
                    <span class="info-value">${registrationData.tenGianHang}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Chủ gian hàng:</span>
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
                    <span class="info-label">Thời gian đăng ký:</span>
                    <span class="info-value">${registrationTime}</span>
                </div>
            </div>
            
            <div class="next-steps">
                <h3>🔄 Các bước tiếp theo</h3>
                <div class="step-item">
                    <div class="step-number">1</div>
                    <div class="step-text">
                        <strong>Kiểm tra email xác nhận</strong><br>
                        Chúng tôi đã gửi email xác nhận đến ${registrationData.email}. Vui lòng kiểm tra và xác nhận.
                    </div>
                </div>
                <div class="step-item">
                    <div class="step-number">2</div>
                    <div class="step-text">
                        <strong>Thẩm duyệt hồ sơ</strong><br>
                        Bộ phận thẩm duyệt sẽ xem xét hồ sơ của bạn trong vòng 3-5 ngày làm việc.
                    </div>
                </div>
                <div class="step-item">
                    <div class="step-number">3</div>
                    <div class="step-text">
                        <strong>Kích hoạt gian hàng</strong><br>
                        Sau khi được duyệt, bạn sẽ nhận được thông báo kích hoạt gian hàng qua email.
                    </div>
                </div>
                <div class="step-item">
                    <div class="step-number">4</div>
                    <div class="step-text">
                        <strong>Bắt đầu kinh doanh</strong><br>
                        Đăng nhập và bắt đầu đăng sản phẩm lên gian hàng của bạn!
                    </div>
                </div>
            </div>
            
            <div class="contact-info">
                <h3>📞 Cần hỗ trợ?</h3>
                <div class="contact-item">
                    <span>📧</span> Email: support@rikkeimall.com
                </div>
                <div class="contact-item">
                    <span>📱</span> Hotline: 1900-1234
                </div>
                <div class="contact-item">
                    <span>💬</span> Chat: 24/7
                </div>
            </div>
            
            <div class="btn-container">
                <a href="/" class="btn btn-primary">Về trang chủ</a>
                <a href="/registration/new" class="btn btn-secondary">Đăng ký gian hàng khác</a>
            </div>
            
            <div class="timer">
                Trang này sẽ tự động chuyển hướng sau <span id="countdown">30</span> giây...
            </div>
        </div>
    </div>
    
    <script>
        // Countdown timer for auto-redirect
        let seconds = 30;
        const countdownElement = document.getElementById('countdown');
        
        const timer = setInterval(() => {
            seconds--;
            countdownElement.textContent = seconds;
            
            if (seconds <= 0) {
                clearInterval(timer);
                window.location.href = '/';
            }
        }, 1000);
        
        // Stop timer if user interacts with page
        document.addEventListener('click', () => {
            clearInterval(timer);
            document.querySelector('.timer').style.display = 'none';
        });
        
        document.addEventListener('keypress', () => {
            clearInterval(timer);
            document.querySelector('.timer').style.display = 'none';
        });
    </script>
</body>
</html>
