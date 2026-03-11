---
description: Thực thi luồng sinh ảnh quảng cáo với Nano Banana v2.0 thông qua hệ thống Multi-Agent
---

# Marketing Image Generation Pipeline

## Overview
Luồng này tiếp nối sự thành công của `content-production`, đảm nhận vai trò chuyển hóa các nội dung (bài viết) đã được phê duyệt thành các sản phẩm ảnh quảng cáo chất lượng cao thông qua 6 bước khép kín.

## Pre-requisites
- Hệ thống đã hoàn thành luồng `content-production` và có sẵn file bài viết tại `outputs/[campaign]/final-content-plan.md`.
- Các file trong `/context/`, `/data/`, và kinh nghiệm tại `/examples/lesson-learned/` đã được thu thập đầy đủ.

## Execution Steps

### 1. The Strategy Phase (`prompt_analyzer_agent.md`)
   - **Input:** Đọc nội dung bài viết từ `outputs/[campaign]/final-content-plan.md`.
   - **Action:** FIRST reads all files in `/context/`, `/data/`, and `/examples/lesson-learned/` to fully understand the brand and past mistakes. Sử dụng kỹ thuật Prompt Engineering nâng cao để biến ý tưởng bài viết thành một câu lệnh chi tiết mô tả bố cục, ánh sáng, thông số máy ảnh. Nhận diện Aspect Ratio.
   - **Output:** `[Enhanced Prompt]`, `[Aspect Ratio]`

### 2. The Compliance Phase (`brand_guardian_agent.md`)
   - **Input:** Báo cáo từ Prompt Analyzer.
   - **Action:** Đối chiếu luật lệ (Brand Constitution). Dọn dẹp từ khóa nhạy cảm, ép màu nhận diện thương hiệu, và tạo Negative Prompt chuẩn cho Nano Banana v2.0.
   - **Output:** `[Final Prompt]`, `[Negative Prompt]`, `[Aspect Ratio]`

### 3. The Generation Phase (`image_generator_agent.md`)
   - **Input:** `[Final Prompt]`, `[Negative Prompt]`, `[Aspect Ratio]`.
   - **Action:** Gửi payload tới hệ thống `Nano Banana v2.0` với cấu hình động (Ví dụ: Batch size: 4).
   - **Output:** Trả về 4 bức ảnh biến thể.

### 4. The Quality Assurance Phase (`quality_scorer_agent.md`)
   - **Input:** 4 bức ảnh từ bước 3.
   - **Action:** Trọng tài AI quét và chấm điểm gắt gao (đặc biệt về giải phẫu học/cấu trúc và typography).
   - **Output:** 
     - *Score < 80 (Reject):* Nếu cả 4 ảnh đều tệ hoặc dính lỗi ngón tay thảm họa. Ghi log lỗi vào `/examples/lesson-learned/[campaign].md` và ép Image Generator sinh lại mẻ ảnh (batch) mới.
     - *Score >= 80 (Pass):* Bức ảnh xuất sắc nhất được gán mác Ảnh Nháp và chuyển tới Stakeholder Review.

### 5. Stakeholder Review Phase
   - **Input:** Ảnh nháp từ QA Scorer.
   - **Action:** Sao lưu ảnh nháp vào thư mục chiến dịch `outputs/[campaign]/[draft-image].png` và trình bày cho bạn (Người dùng) duyệt.
   - **Output:** 
     - *Reject:* Bạn cung cấp lý do từ chối. Bức ảnh và lý do được nối (append) vào `/examples/lesson-learned/[campaign].md` để các Agent rút kinh nghiệm. Kích hoạt viết lại Prompt hoặc sinh ảnh lại.
     - *Pass:* Bức ảnh được phê duyệt chuyển sang Bước 6.

### 6. Final Assembly Phase
   - **Input:** Bức ảnh nháp đã Pass.
   - **Action:** Sao chép, đổi tên ảnh nháp thành ảnh phân giải cao chính thức (ví dụ: `giant_sushi_final.png`) vào đặt ngay cạnh file bài viết `final-content-plan.md` ở `outputs/[campaign]/`. Báo cáo hoàn thành chiến dịch.

---

## Sổ tay Luật lệ Phục vụ Marketing Hình Ảnh (Brand Constitution)

Tài liệu này là Hiến pháp tối cao của hệ thống sinh ảnh Marketing. Tất cả các Agent trong hệ thống bắt buộc phải đọc và tuân thủ nghiêm ngặt các quy định dưới đây trong suốt quá trình hoạt động.

### 1. Tuân thủ Tuyệt đối Luồng Multi-Agent 6 Bước
Bất kỳ yêu cầu tạo ảnh nào từ người dùng đều phải đi qua trình tự 6 bước không thể đảo ngược:
- **Bước 1:** `Prompt Analyzer` nhận đầu vào từ `outputs/[campaign]/final-content-plan.md` và mở rộng ý tưởng thành prompt.
- **Bước 2:** `Brand Guardian` kiểm duyệt an toàn, chèn màu thương hiệu, và tạo negative prompt.
- **Bước 3:** `Image Generator` gọi API tạo batch 1 ảnh.
- **Bước 4:** `Quality Scorer` chấm điểm gắt gao (đặc biệt về giải phẫu học và text) để chọn 1 ảnh đẹp nhất (ảnh nháp).
- **Bước 5:** `Stakeholder Review` đánh giá ảnh nháp. Nếu đồng ý mới đi tiếp.
- **Bước 6:** Trả kết quả (Final Image) về thư mục chiến dịch tương ứng cho người dùng.
*Lưu ý: Không một Agent nào được phép tự ý bỏ qua bước của mình hoặc nhảy cóc sang bước khác.*

### 2. Tiêu chuẩn Kỹ thuật Bắt Buộc (Nano Banana v2.0)
Hệ thống được thiết kế đặc biệt xoay quanh điểm mạnh của mô hình **Nano Banana v2.0**.
- Mọi thao tác kết nối và lên cấu hình API (thực hiện bởi Image Generator) **phải** nhắm trực tiếp vào engine Nano Banana v2.0.
- **Hiển thị Văn bản (Text Rendering):** Mô hình Nano Banana v2.0 là trái tim của hệ thống vì nó có khả năng kết xuất văn bản (typography) lên hình ảnh cực kỳ chuẩn xác và không bị lỗi vỡ phông. Bất cứ khi nào yêu cầu có chứa chữ (ví dụ: in chữ lên bảng hiệu, áo thun, ly cà phê), các Agent phải tận dụng khả năng này bằng cách đặt text trong dấu ngoặc kép `""` ở phần Prompt.

### 3. Quy trình Lưu trữ Bắt Buộc
- Bức ảnh có điểm số cao nhất sau khi được duyệt ở Bước 5 **bắt buộc** phải được lưu trữ vĩnh viễn (hoặc cho đến khi luân chuyển) tại thư mục vật lý chứa nội dung bài viết tương ứng (thư mục chiến dịch: `outputs/[campaign]/`).
- Định dạng bắt buộc: `.png` (khuyến khích) hoặc `.jpg` phân giải cao.

### 4. Yêu cầu An toàn Thương hiệu (Safety & Aesthetics)
- Cấm mọi yếu tố kích động thù địch, bạo lực (gore), hoặc 18+ (NSFW).
- Ảnh phải mang tiêu chuẩn thẩm mỹ thương mại cao (Commercial Grade): sắc nét 8k, ánh sáng điện ảnh, bố cục chặt chẽ. Đảm bảo mọi negative prompt đều phải né các lỗi `bad anatomy, extra fingers, blurry, noise`.