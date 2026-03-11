---
name: A/B Testing Variations
description: Kỹ năng tổ chức prompt để tạo ra các biến thể khác nhau về màu sắc, góc máy của cùng một concept nhằm phục vụ chạy Ads A/B Testing. Sử dụng khi người dùng yêu cầu tạo biến thể A/B testing, test các góc nhìn, hoặc cần test hình ảnh cho chiến dịch quảng cáo.
---

# A/B Testing Variations Generator

Đừng chỉ tạo rập khuôn một version khi chạy quảng cáo. Để tối ưu hóa chi phí quảng cáo (CPA), Marketer luôn cần chạy test (A/B Testing). Kỹ năng này giúp biến đổi một prompt gốc thành nhiều version khác nhau mà vẫn giữ nguyên sản phẩm lõi, cho phép tìm ra phong cách có tỷ lệ chuyển đổi cao nhất.

## Hướng dẫn thực thi:

1. **Sử dụng Lệnh Biến Thể Động (Dynamic Variants):** Khi nhận được yêu cầu "tạo các option A/B test", hãy vận dụng tham số Batch của công cụ tạo ảnh bằng cách kết hợp nhiều phong cách vào prompt.
2. **Sáng tạo Góc Máy Khác Nhau (Camera Angles):** Góc nhìn (angle) là yếu tố cực kỳ thiết yếu trong test A/B. Đừng dùng chung một góc cho mọi phương án. 
   - Thay đổi các góc như: `eye-level shot, front view` (Trực diện), `dutch angle, dynamic extreme low angle` (Góc thấp kịch tính), `top-down flatlay` (Góc từ trên xuống).
3. **Thay Đổi Tâm Trạng và Cảm Xúc (Mood/Vibe):** Test cảm xúc khách hàng bằng việc điều chỉnh tông màu và ánh sáng. 
   - Ví dụ: Thử nghiệm không gian `bright, energetic, sunny daylight` (Năng động) so với `moody, dark, premium luxury studio` (Cao cấp, bí ẩn).
4. **Chia Tỷ Lệ Theo Nền Tảng (Aspect Ratios):** Gợi ý thay đổi parameter `--ar` để phù hợp với nền tảng (Ví dụ: Facebook dùng `--ar 16:9`, Tiktok/Reels dùng `--ar 9:16`).

## Examples

**Example 1: Test A/B góc chụp sản phẩm**
Input: Tạo 2 lựa chọn ảnh chụp chai nước hoa nam để chạy test, một cái nhìn thẳng, một cái góc thấp.
Output (Hướng xử lý):
- Option A: "A premium men's perfume bottle, eye-level shot, front view, clear background, bright and elegant lighting."
- Option B: "A premium men's perfume bottle, dynamic extreme low angle, moody luxury studio, dark backdrop."

**Example 2: Test tâm trạng màu sắc**
Input: Test hình ảnh người dùng xài app tài chính, một cái tươi trẻ, một cái chuyên nghiệp.
Output (Hướng xử lý): 
- Option A (Tươi trẻ): "A young person using a finance app on mobile, energetic sunny daylight, bright pastel colors."
- Option B (Chuyên nghiệp): "A young person using a finance app on mobile, moody corporate vibe, dark luxury office setting."
