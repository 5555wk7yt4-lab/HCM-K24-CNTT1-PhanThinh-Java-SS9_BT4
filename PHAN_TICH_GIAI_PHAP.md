# Phân tích & Đề xuất giải pháp cho Form đăng ký 3 bước RikkeiMall

## Vấn đề cần giải quyết
- Form có 50 trường dữ liệu cần được chia thành 3 màn hình
- Dữ liệu cần được giữ sống sót qua 3 bước để lưu vào Database 1 lần duy nhất
- Cần giải quyết vấn đề rác dữ liệu khi người dùng bỏ giữa chừng

## Giải pháp 1: Dùng thẻ <input type="hidden"> của HTML trong Thymeleaf

### Cách hoạt động
- Bước 1: User nhập thông tin cá nhân → Submit → Server nhận dữ liệu
- Bước 2: Server render trang 2 với dữ liệu bước 1 trong các thẻ `<input type="hidden">`
- Bước 3: Server render trang 3 với dữ liệu bước 1+2 trong các thẻ `<input type="hidden">`
- Hoàn tất: Submit tất cả dữ liệu để lưu vào DB

### Ưu điểm
- Dữ liệu được lưu ở Client, không tốn bộ nhớ Server
- Đơn giản, không cần quản lý Session
- Tương thích với mọi trình duyệt

### Nhược điểm
- **Bảo mật thấp**: User có thể F12 sửa đổi dữ liệu trong hidden fields
- Dữ liệu bị gửi qua lại nhiều lần giữa Client-Server
- Kích thước form lớn khi đến bước cuối
- Không phù hợp với dữ liệu nhạy cảm

### Code ví dụ (Thymeleaf)
```html
<!-- Bước 2: Giữ dữ liệu bước 1 -->
<form action="/buoc-3" method="post">
    <input type="hidden" name="hoTen" th:value="${user.hoTen}" />
    <input type="hidden" name="email" th:value="${user.email}" />
    <input type="hidden" name="soDienThoai" th:value="${user.soDienThoai}" />
    
    <!-- Fields cho bước 2 -->
    <input type="text" name="tenGianHang" />
    <input type="text" name="diaChiGianHang" />
    
    <button type="submit">Tiếp</button>
</form>
```

## Giải pháp 2: Dùng Annotation @SessionAttributes của Spring

### Cách hoạt động
- Controller được đánh dấu `@SessionAttributes({"registrationData"})`
- Dữ liệu được lưu trong HTTP Session trên Server
- Mỗi bước chỉ submit dữ liệu của bước đó
- Bước 3: Gom tất cả dữ liệu từ Session và lưu vào DB
- Sau khi lưu thành công: Xóa dữ liệu khỏi Session

### Ưu điểm
- **Bảo mật cao**: Dữ liệu nằm ở Server, user không thể can thiệp
- Dữ liệu không bị gửi qua lại nhiều lần
- Form gọn nhẹ ở mỗi bước
- Dễ dàng validate và quản lý dữ liệu
- Hỗ trợ xử lý dữ liệu phức tạp

### Nhược điểm
- Tốn bộ nhớ Server cho mỗi user
- Cần cơ chế dọn dẹp để tránh rác
- Phức tạp hơn trong implement

### Code ví dụ (Spring Controller)
```java
@Controller
@SessionAttributes("registrationData")
public class RegistrationController {
    
    @ModelAttribute("registrationData")
    public RegistrationData createRegistrationData() {
        return new RegistrationData();
    }
    
    @PostMapping("/buoc-1")
    public String processStep1(@ModelAttribute RegistrationData data, 
                               BindingResult result) {
        // Xử lý dữ liệu bước 1
        return "redirect:/buoc-2";
    }
    
    @PostMapping("/buoc-3")
    public String processStep3(@ModelAttribute RegistrationData data,
                               SessionStatus status) {
        // Lưu vào DB
        shopService.save(data);
        
        // Dọn dẹp session
        status.setComplete();
        return "success";
    }
}
```

## Giải pháp vấn đề rác dữ liệu (Memory Leak)

### Session Timeout
- Cấu hình session-timeout trong web.xml
- Auto cleanup sau 30 phút không hoạt động

### Manual Cleanup
- Gọi `sessionStatus.setComplete()` sau khi lưu thành công
- Implement session listener để dọn dẹp

### Session Invalidation
- Invalidate session khi user cancel/exit
- Cleanup khi có exception xảy ra
