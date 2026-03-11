---
name: Emotion & Posing Control
description: Kỹ năng thiết lập biểu cảm, dáng điệu (pose) và cảm xúc cho nhân vật/models nhằm thúc đẩy tỷ lệ chuyển đổi (CRO) trong ảnh Marketing. Sử dụng khi có người, mặt người, ánh mắt xuất hiện trong nội dung tĩnh.
---

# Emotion & Posing Control

Hình ảnh marketing chỉ hoạt động hiệu quả khi nó chạm tới điểm chạm cảm xúc của khách hàng. Một nụ cười tự tin sẽ bán được gói bảo hiểm, còn khuôn mặt ngạc nhiên sẽ bán được hàng FMCG giảm giá. Kỹ năng này kiểm soát gắt gao ánh mắt, nét mặt và dáng hình thể để thúc đẩy tỷ lệ chuyển đổi.

## Hướng dẫn thực thi:

1. **Chỉ Định Cảm Xúc Khuôn Mặt (Facial Expressions):** Đừng bao giờ để mô hình tự đoán cảm xúc. Phải mô tả thật chi tiết tình trạng cơ mặt. 
   - Ngành B2B/Tài chính: Dùng `confident slight smile`, `professional gaze`, `trustworthy expression`.
   - Ngành Tiêu dùng/Giải trí: Dùng `excited laughing face`, `surprised and happy`, `vivid dynamic expression`.
2. **Kiểm Soát Ánh Mắt (Gaze Direction):** Ánh mắt có khả năng điều hướng hành vi. Sử dụng `looking directly at viewer` để tăng tương tác thấu cảm trực tiếp, hoặc `looking at the product` để làm phông nền điều hướng ánh nhìn khán giả vào item được bán.
3. **Ngôn Ngữ Hình Thể (Body Language):** Phá vỡ sự thô cứng bằng các lệnh pose mở. Sử dụng `dynamic pose`, `relaxed natural posture`, `pointing gesture` (chỉ tay vào chỗ sẽ chèn copywriting), hay `holding the item naturally`.
4. **Loại Trừ Lỗi Giải Phẫu Mức Độ Tối Đa (Anatomy Fix):** Yếu tố không thể thiếu trong quảng cáo thương mại. Dùng Negative prompt cắm chốt: `bad anatomy, extra fingers, mutated hands, deformed faces, distorted eyes, extra limbs`.

## Examples

**Example 1: Ánh mắt tương tác với chữ chèn thêm**
Input: Một anh chàng vui vẻ chỉ tay sang bên trái (để mình chèn dòng chữ "Giảm 50%").
Output (Prompt): "A young man with an excited, wide-smiling facial expression. Looking directly at viewer. Dynamic body language standing enthusiastically, pointing his hand naturally towards the empty left side. Bright confident pose." (Negative: "bad anatomy, mutated hands, extra fingers, unnatural pose")

**Example 2: Ánh mắt tôn vinh sản phẩm**
Input: Một người thợ thủ công đang say sưa ngắm nghía chiếc lọ gốm vừa làm xong.
Output (Prompt): "A focused artisan holding a newly crafted ceramic vase. Relaxed natural posture, looking admiringly at the product in his hands. Calm, trustworthy expression, capturing a moment of pride." (Negative: "bad anatomy, deformed face")
