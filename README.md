# LƯU Ý KHI CHẠY ĐỒ ÁN

## Cách chạy đồ án
Phải có xampp hoặc laragon
Đặt thư mục E-commerce vào htdocs của xampp hoặc www của laragon
Đường dẫn URL: http://localhost/E-commerce
Tìm trong thư mục config của dự án copy lệnh trong dulieu.sql để tạo bảng cần thiết.
Sau đó chạy ứng dụng.


## Vì đây là trang bán hàng của 1 cửa hàng nên tài khoản admin chỉ có 1 chứ người dùng không thể tự đăng ký admin
### TK Admin
TK: tuandat16112006@gmail.com
MK: 123456

### TK User
TK: user1@gmail.com
MK: user123


## Vì ứng dụng sử dụng các link cdn nên khi chạy ứng dụng yêu cầu phải có mạng để có thể chạy 


# ShopBikee - Website Thương mại điện tử Bán xe đạp

Đây là một dự án website thương mại điện tử được xây dựng bằng PHP thuần, tuân thủ theo mô hình kiến trúc MVC (Model-View-Controller). Dự án cung cấp một giao diện cho khách hàng để xem, tìm kiếm, và mua sản phẩm, cùng với một trang quản trị (admin panel) để quản lý toàn bộ hệ thống.

## Các chức năng chính

Dự án được chia thành hai phần chính: giao diện cho khách hàng và khu vực quản trị.

### 1. Chức năng cho Khách hàng (Client)

- **Trang chủ:** Hiển thị các sản phẩm nổi bật theo danh mục và các sản phẩm đang được khuyến mãi.
- **Sản phẩm:**
    - Xem danh sách tất cả sản phẩm.
    - Tìm kiếm, lọc sản phẩm theo từ khóa, danh mục, thương hiệu.
    - Xem chi tiết thông tin sản phẩm, hình ảnh, mô tả và giá.
- **Giỏ hàng:**
    - Thêm sản phẩm vào giỏ hàng.
    - Cập nhật số lượng, màu sắc sản phẩm trong giỏ.
    - Xóa sản phẩm khỏi giỏ.
- **Xác thực người dùng:**
    - Đăng ký tài khoản mới.
    - Đăng nhập, đăng xuất.
    - Chức năng "Quên mật khẩu" và đặt lại mật khẩu thông qua mã xác thực gửi về email (sử dụng PHPMailer).
- **Quản lý đơn hàng:**
    - Thực hiện thanh toán và đặt hàng.
    - Xem lại lịch sử các đơn hàng đã đặt.
    - Xem chi tiết từng đơn hàng.
    - Hủy đơn hàng khi ở trạng thái "chờ xử lý".
- **Quản lý tài khoản:** Xem và cập nhật thông tin cá nhân.

### 2. Chức năng cho Quản trị viên (Admin)

- **Bảng điều khiển (Dashboard):**
    - Thống kê tổng quan: tổng doanh thu, số đơn hàng mới, tổng sản phẩm, tổng khách hàng.
    - Biểu đồ trực quan hóa doanh thu theo ngày (7 ngày gần nhất).
- **Quản lý Sản phẩm:**
    - Thêm, sửa, xóa sản phẩm.
    - Tải lên hình ảnh cho sản phẩm.
    - Tìm kiếm và lọc sản phẩm.
- **Quản lý Đơn hàng:**
    - Xem danh sách tất cả đơn hàng từ người dùng.
    - Xem chi tiết từng đơn hàng.
    - Cập nhật trạng thái đơn hàng (ví dụ: từ "đang xử lý" sang "đã hoàn thành").
- **Quản lý Người dùng:**
    - Xem danh sách tất cả khách hàng.
    - Xóa tài khoản khách hàng.
- **Quản lý Danh mục & Thương hiệu:**
    - Thêm, sửa, xóa các danh mục sản phẩm.
    - Thêm, sửa, xóa các thương hiệu sản phẩm.

## Công nghệ sử dụng

- **Backend:** PHP (Lập trình hướng đối tượng - OOP)
- **Frontend:** HTML, CSS, JavaScript, Bootstrap 5
- **Cơ sở dữ liệu:** MySQL (Tương tác thông qua PDO)
- **Thư viện:** PHPMailer (để gửi email)

## Cấu trúc thư mục chi tiết

Dự án được tổ chức theo mô hình **MVC (Model-View-Controller)** để tách biệt giữa logic nghiệp vụ, xử lý dữ liệu và giao diện người dùng.

## 📂 Cấu trúc thư mục dự án (Project Structure)

project-root/
├── app/                            # Thư mục chính chứa logic ứng dụng (MVC)
│   ├── controllers/                # Điều hướng và xử lý yêu cầu (Request)
│   │   ├── admin/                  # Quản lý phía Quản trị viên
│   │   │   ├── DashboardController.php
│   │   │   ├── ProductsController.php
│   │   │   ├── OrdersController.php
│   │   │   ├── UserController.php
│   │   │   └── FeedbackController.php
│   │   ├── client/                 # Quản lý phía Người dùng (Khách hàng)
│   │   │   ├── AuthController.php      # Đăng nhập/đăng xuất
│   │   │   ├── RegisterController.php  # Đăng ký
│   │   │   ├── PasswordController.php  # Quên & Đặt lại mật khẩu (PHPMailer)
│   │   │   ├── HomeController.php      # Trang chủ & SP nổi bật
│   │   │   ├── ProductController.php   # Danh sách & Chi tiết SP
│   │   │   ├── CartController.php      # Giỏ hàng
│   │   │   ├── CheckoutController.php  # Thanh toán
│   │   │   ├── ProfileController.php   # Thông tin người dùng
│   │   │   ├── OrderController.php     # Đơn hàng & Lịch sử
│   │   │   ├── AddressController.php   # Sổ địa chỉ
│   │   │   └── FeedbackController.php  # Đánh giá sản phẩm
│   │   └── BaseController.php      # Controller gốc (chứa hàm render view)
│   │
│   ├── models/                     # Tương tác Cơ sở dữ liệu & Logic nghiệp vụ
│   │   ├── UserModel.php           # User, Auth, Reset Password
│   │   ├── ProductModel.php        # CRUD Sản phẩm, lọc, tìm kiếm
│   │   ├── CategoryModel.php       # Danh mục sản phẩm
│   │   ├── BrandModel.php          # Thương hiệu
│   │   ├── OrderModel.php          # Xử lý đơn hàng & chi tiết
│   │   ├── CartModel.php           # Quản lý giỏ hàng trong DB
│   │   ├── FeedbackModel.php       # Đánh giá & Phản hồi
│   │   ├── AddressModel.php        # Sổ địa chỉ người dùng
│   │   └── BaseModel.php           # Kết nối PDO dùng chung
│   │
│   └── views/                      # Giao diện người dùng (Template)
│       ├── admin/                  # Giao diện Quản trị
│       │   ├── layout/             # header, footer, sidebar admin
│       │   ├── dashboard/          # Thống kê, báo cáo
│       │   ├── products/           # Quản lý SP
│       │   ├── orders/             # Quản lý đơn hàng
│       │   ├── users/              # Quản lý khách hàng
│       │   └──feedback/           # Xem và phản hồi đánh giá người dùng
│       └── client/                 # Giao diện Khách hàng
│           ├── layout/             # Thành phần giao diện dùng chung
│           ├── home/               # Trang chủ (index.php)
│           ├── auth/               # Login, Register, Forgot/Reset Pass
│           ├── products/           # List & Detail sản phẩm
│           ├── cart/               # Giỏ hàng
│           ├── checkout/           # Thanh toán
│           ├── order/              # My orders, Order detail
│           ├── feedback/           # Create/Edit review
│           └── detail/             # Trang chi tiết sản phẩm
│
├── public/                         # Thư mục công khai (Web Root)
│   ├── index.php                   # Entry Point (Điểm vào duy nhất của App)
│   └── assets/                     # Tài nguyên tĩnh
│       ├── css/                    # Stylesheets
│       ├── js/                     # Scripts
│       └── images/                 # Hình ảnh sản phẩm & UI
│
├── vendor/                         # Thư viện bên thứ ba (Composer)
│   ├── phpmailer/                  # Thư viện gửi mail
│   └── autoload.php                # Tự động nạp class (PSR-4)
│
├── .env                            # Cấu hình môi trường (DB, Mail, Secret Key)
├── composer.json                   # Khai báo thư viện & cấu hình Autoload
└── README.md                       # Tài liệu hướng dẫn dự án
