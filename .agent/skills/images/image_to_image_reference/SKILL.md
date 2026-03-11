---
name: Image-to-Image Reference (Blend & Remix)
description: Kỹ năng sử dụng một hoặc nhiều "ảnh gốc" (reference images) kết hợp với tệp ý tưởng (text prompt) để tạo ra hình ảnh mới mang hơi hướng hoặc giữ nguyên bố cục/phong cách của ảnh gốc.
---

# Image-to-Image Reference (Blend & Remix)

Thay vì sinh ảnh hoàn toàn từ trí tưởng tượng (Text-to-Image), kỹ năng này cho phép Agent "nhập hồn" vào một bức ảnh có sẵn (ví dụ: ảnh chụp thật của sản phẩm, ảnh chân dung người thật) và "biến hóa" nó dựa trên ý tưởng mới. Mục đích là giữ vững cấu trúc vật thể hoặc sản phẩm lõi, nhưng đổi mới hoàn toàn bối cảnh, trang phục, hoặc phong cách nghệ thuật.

## Hướng dẫn thực thi:

1. **Truyền Tham Số Ảnh Gốc (Image Prompting):** Khi người dùng cung cấp một bức ảnh, bạn BẮT BUỘC phải đặt URL hoặc tham chiếu của ảnh đó ở ngay đầu câu lệnh prompt. 
   - Ví dụ: `[Image_URL] a cybernetic futuristic background...`
2. **Kiểm Soát Trọng Số Tham Chiếu (Image Weight - `--iw`):** Sử dụng parameter `--iw` để chốt tỷ lệ "thống trị" của ảnh gốc so với text prompt:
   - `--iw 0.5` (Mặc định): Tôn trọng ảnh gốc và chữ ngang nhau.
   - `--iw 2.0`: Cực kỳ bám sát cấu trúc của ảnh gốc (Rất quan trọng khi cần giữ nguyên hình dáng sản phẩm lõi của thương hiệu).
   - `--iw 0.1`: Chỉ lấy cảm hứng nhẹ về mặt không gian hoặc vibe.
3. **Mô Tả Sự Thay Đổi (Remixing):** Prompt Text của bạn chỉ nên tập trung mô tả những gì CẦN THAY ĐỔI hoặc THÊM VÀO. Đừng lặp lại những gì đã quá rõ ràng trong ảnh gốc.
4. **Chuyển Hóa Phong Cách (Style Reference - `--sref`):** Nếu khách hàng chỉ muốn "mượn mầu/máy" của ảnh gốc để vẽ một chủ thể hoàn toàn khác, hãy sử dụng thông số chuyển phong cách: `--sref [URL_ảnh_phong_cách]`.

## Examples

**Example 1: Đổi bối cảnh cho sản phẩm thật**
Input: Đây là ảnh chụp cái chảo chống dính của tôi [URL_Chảo]. Hãy gắn nó lên một cái bếp lửa đang cháy rừng rực.
Output (Prompt): "[URL_Chảo] placed on a burning stove, cinematic fire sparks flying around, ultra detailed dark moody lighting --iw 1.5"

**Example 2: Mượn phong cách hình ảnh (Style Transfer)**
Input: Tôi rất thích nét vẽ màu nước của bức ảnh này [URL_Style]. Hãy vẽ cho tôi một con mèo theo đúng nét đó.
Output (Prompt): "A cute fluffy cat sitting on a windowsill, looking outside. --sref [URL_Style] --sw 1000"
