# Personal Profile App 👤

Ứng dụng Flutter hiển thị hồ sơ cá nhân với giao diện responsive và hỗ trợ Dark Mode.

## ✨ Tính năng

- 📱 **Responsive Layout** - Tự động điều chỉnh giao diện cho màn hình nhỏ (mobile) và lớn (tablet/desktop)
- 🌓 **Dark Mode Toggle** - Chuyển đổi giữa Light/Dark theme
- 👤 **Thông tin cá nhân** - Hiển thị avatar, tên, vai trò, bio, địa chỉ và email
- 🎯 **Kỹ năng** - Danh sách kỹ năng với thanh tiến trình thể hiện độ thành thạo
- 🔗 **Liên kết mạng xã hội** - GitHub, LinkedIn, Website với khả năng mở link

## 🛠️ Công nghệ sử dụng

- Flutter SDK (>=3.2.0)
- Material Design 3
- Package: `url_launcher` (mở liên kết ngoài)

## 📂 Cấu trúc dự án

```
lib/
├── main.dart                 # Entry point và ProfileScreen
├── models/
│   └── profile.dart          # Data models (UserProfile, Skill, SocialLink)
├── data/
│   └── profile_data.dart     # Dữ liệu mẫu
├── theme/
│   └── app_theme.dart        # Light/Dark theme definitions
└── widgets/
    ├── profile_header.dart   # Header với avatar và thông tin cơ bản
    ├── skill_section.dart    # Section hiển thị kỹ năng
    └── social_links_section.dart  # Section liên kết mạng xã hội
```

## 🚀 Cài đặt và chạy

### Yêu cầu hệ thống

- Flutter SDK đã được cài đặt ([Hướng dẫn cài đặt](https://docs.flutter.dev/get-started/install))
- Dart SDK (đi kèm Flutter)

### Các bước chạy

1. **Clone repository**
   ```bash
   git clone https://github.com/Originnnn/PersonalProfileApp.git
   cd PersonalProfileApp
   ```

2. **Cài đặt dependencies**
   ```bash
   flutter pub get
   ```

3. **Chạy ứng dụng**

   - **Trên Web (Chrome/Edge):**
     ```bash
     flutter run -d chrome
     # hoặc
     flutter run -d edge
     ```

   - **Trên Web Server (mở bằng bất kỳ browser nào):**
     ```bash
     flutter run -d web-server --web-port=8080
     ```
     Sau đó mở browser và truy cập `http://localhost:8080`

   - **Trên Windows Desktop:**
     ```bash
     flutter run -d windows
     ```
     *(Yêu cầu Visual Studio với C++ desktop development workload)*

   - **Trên Android/iOS:**
     ```bash
     flutter run
     ```
     *(Cần Android Emulator hoặc thiết bị thật được kết nối)*

## 📝 Tùy chỉnh thông tin cá nhân

Chỉnh sửa file `lib/data/profile_data.dart` để cập nhật thông tin của bạn:

```dart
final UserProfile demoProfile = UserProfile(
  fullName: 'Tên của bạn',
  role: 'Vai trò của bạn',
  bio: 'Giới thiệu ngắn về bản thân...',
  avatarUrl: 'URL ảnh đại diện',
  location: 'Địa chỉ',
  email: 'email@example.com',
  skills: const [
    Skill(name: 'Flutter', proficiency: 0.95),
    // Thêm kỹ năng khác...
  ],
  socialLinks: [
    SocialLink(
      label: 'GitHub',
      icon: Icons.code,
      url: Uri.https('github.com', '/username'),
    ),
    // Thêm liên kết khác...
  ],
);
```

## 🎨 Responsive Design

- **Mobile (< 900px)**: Layout dạng cột (Column), các section xếp chồng lên nhau
- **Desktop (≥ 900px)**: Layout dạng hàng (Row), profile bên trái và skills/links bên phải
- **Tự động điều chỉnh**: Sử dụng `LayoutBuilder` để phát hiện kích thước màn hình

## 📸 Screenshots

*Thêm screenshots của ứng dụng ở đây sau khi chạy*

## 🤝 Đóng góp

Mọi đóng góp đều được chào đón! Hãy tạo Pull Request hoặc Issue nếu bạn có ý tưởng cải thiện.

## 📄 License

Dự án này được phát hành dưới MIT License.

## 👨‍💻 Tác giả

**Võ Văn Hưng**
- GitHub: [@Originnnn](https://github.com/Originnnn)
- Email: hungvv.22it@vku.udn.vn

---

⭐ Nếu thấy dự án hữu ích, hãy cho một star nhé!
