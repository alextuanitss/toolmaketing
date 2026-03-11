---
name: Image Upscaler (8K Resolution)
description: Kỹ năng nâng cấp độ phân giải và chi tiết của ảnh lên chuẩn thương mại (Commercial Grade 8K).
---

# Image Upscaler

Một bức ảnh ý tưởng dù tốt đến đâu nhưng nếu bị mờ nhòe (low-res) thì không thể dùng chạy Ads hay in ấn. Kỹ năng này đảm bảo ảnh sinh ra được nâng cấp độ phân giải, độ sắc nét và chi tiết bề mặt lên chuẩn thương mại cao cấp (Commercial Grade 8K).

## Hướng dẫn thực thi:

1. **Kiểm Soát Tùy Chọn Upscale:** Chủ động lựa chọn quy trình upscale tương ứng sau khi chốt ảnh. Nếu cần thêm chi tiết bề mặt (vết xước vi mô, lỗ chân lông), ưu tiên chế độ `upscale_max` hoặc `creative`. Nếu chỉ muốn tăng size giữ nguyên nét vẽ, dùng `upscale_subtle`.
2. **Ép Buộc Chất Lượng (Quality Prompting):** Luôn bổ sung các cụm từ khóa chuẩn mực vào cuối prompt để buộc AI render cực nét ngay từ lần đầu: `8k resolution`, `ultra-detailed`, `hyperrealistic`, `sharp focus`, `octane render`, `studio quality`.
3. **Triệt Tiêu Rủi Ro (Negative Prompting):** Đảm bảo Negative prompt luôn chặn đứng các lỗi đồ họa cơ bản. Phải có: `blurry, out of focus, noise, low resolution, jpeg artifacts, pixelated, washed out`.

## Examples

**Example 1: Tối ưu ảnh chân dung**
Input: Cho tôi ảnh một người mẫu nữ da nâu.
Output (Prompt): "A stunning portrait of a dark-skinned female model. 8k resolution, ultra-detailed skin textures, sharp focus, hyperrealistic photography." (Negative: "blurry, out of focus, jpeg artifacts, low resolution")

**Example 2: Tối ưu ảnh render 3D**
Input: Ảnh 3D một chiếc xe hơi thể thao đỏ.
Output (Prompt): "A sleek red sports car zooming down a neon city street. Octane render, studio quality reflections, 8k, hyper-detailed." (Negative: "noise, pixelated, low resolution, blurry")
