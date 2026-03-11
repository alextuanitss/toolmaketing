---
name: Brand Color Integration
description: Kỹ năng định tuyến màu sắc bức ảnh (color grading & accents) để khớp 100% với hệ thống nhận diện thương hiệu (Brand Guideline). Dùng khi có yêu cầu màu sắc chủ đạo cụ thể hoặc cần né tránh màu của đối thủ.
---

# Brand Color Integration

Để khả năng nhận diện thương hiệu (Brand Awareness) khắc sâu vào não khách hàng, mọi hình ảnh sinh ra đều phải tuân thủ đúng bảng màu (Brand Guideline). Nhiệm vụ của bạn là định hướng màu sắc cho hình chụp thật tự nhiên mà không tạo cảm giác khiên cưỡng, áp đặt.

## Hướng dẫn thực thi:

1. **Sử dụng Từ Khóa Màu Chính Xác:** Thu thập màu sắc thương hiệu (ví dụ: Xanh dương nhạt `#00A36C`, Đỏ boóc-đô) và gắn trực tiếp vào các vật thể, phông nền hoặc ánh sáng.
2. **Hòa Trộn Tinh Tế (Subtle Accents):** KHÔNG nhuộm nguyên bức ảnh thành một màu cẩu thả. Hãy áp dụng màu sắc dưới dạng accent (điểm xuyết). Dùng các lệnh như `subtle emerald green lighting accents`, `neon green highlights`, `clothing with brand color touches`.
3. **Thiết kế Nền Tương Phản (Contrasting Backdrop):** Bắt buộc làm rõ sản phẩm. Nếu màu thương hiệu là tối, background cần ánh sáng bù (light tones). Yêu cầu mô hình tạo tỷ lệ tương phản chuẩn (Contrast Ratio).
4. **Triệt Tiêu Màu Đối Thủ:** Đây là yếu tố sống còn. Đưa các màu đặc trưng của đối thủ trực tiếp vào Negative Prompt. Ví dụ thương hiệu của bạn màu Xanh Dương, bạn phải chặn màu Đỏ của đối thủ bằng Negative Keyword.

## Examples

**Example 1: Thương hiệu công nghệ dùng màu Cam và Đen**
Input: Một cô gái đang ngồi gõ laptop, tông màu công ty tôi là Cam và Đen.
Output (Prompt): "A professional woman typing on a dark laptop in a modern office setup. Subtle orange lighting accents and black furniture to reflect brand colors. High contrast ratio, warm glowing highlights." (Và Negative: "red, green, blue tones, distracting colors")

**Example 2: Loại bỏ màu đối thủ cạnh tranh**
Input: Tạo ảnh lon nước giải khát màu xanh lá. Chú ý đừng cho bất cứ màu đỏ hay xanh dương tột độ nào vào vì đó là màu của hãng khác.
Output (Prompt): "A crisp, refreshing green soda can sitting on a cracked ice bed. Vibrant emerald green coloring with subtle highlights. Bright contrasting backdrop." (Negative: "red hues, blue tones, competitive brand colors, muddy colors")
