# TASC Travel – Dart Programming Exam

Bài làm gồm Flutter mobile app và Spring Boot API.

## Chạy backend

```bash
cd backend
mvn spring-boot:run
```

API: `GET http://localhost:8080/api/place/getAllPlace`

## Chạy Flutter

```bash
cd frontend
flutter pub get
flutter run
```

Android emulator dùng `10.0.2.2`; nếu chạy iOS simulator/web, đổi `_endpoint` trong `frontend/lib/services/place_api.dart` thành `http://localhost:8080/api/place/getAllPlace`.

## Đối chiếu đề

- `PlaceController#getAllPlace`: API trả danh sách địa điểm.
- `HomePage`: giao diện Home theo ảnh mẫu.
- `CustomScrollView` + `SliverGrid`: vùng Popular Destinations có thể cuộn.
- `FutureBuilder` gọi `PlaceApi.getAllPlace()` để nạp dữ liệu động, có trạng thái loading/error/retry.
