---
name: Product Placement
description: Kỹ năng lồng ghép sản phẩm vào các bối cảnh giả lập một cách chân thực (photorealistic).
---

# Product Placement

Product Placement (Sắp đặt sản phẩm) là xương sống của ảnh thương mại vật lý. Kỹ năng này mô tả và định vị chính xác vị trí của sản phẩm, giúp sản phẩm không bị lơ lửng vô lý mà bám chặt vào bề mặt không gian 3D, lấy trọn niềm tin của người xem.

## Hướng dẫn thực thi:

1. **Đặc Tả Không Gian Đặt Để (Specific Surface):** Phải định nghĩa cụ thể bề mặt tương tác vật lý. Tránh dùng từ "in the background". Hãy dùng: `placed on a raw oak block` (Đặt trên thớt gỗ sồi), `resting on a marble countertop` (Tựa trên bàn đá cẩm thạch), `floating in mid-air with water splashes` (Lơ lửng trong nước).
2. **Tương Tác Ánh Sáng và Bóng Đổ (Lighting & Shadow Integration):** Chìa khóa của sự chân thực là bóng đổ và phản xạ. Bổ sung từ khóa: `hyper-realistic reflections` (Cho kính, kim loại), `global illumination`, `contact shadow` (Bóng tiếp xúc sát viền sản phẩm).
3. **Giữ Tỷ Lệ Thực (Scale Ratio):** Tránh việc chai nước to bằng cái cây. Yêu cầu mô hình giữ tỷ lệ bằng các từ khóa `true scale`, `natural proportions`, `accurate physical sizing`.
4. **Hòa Trộn Bối Cảnh Hợp Lý:** Phông nền phải liên kết mạnh mẽ với tính chất sản phẩm. Chai nước suối thì nền phải có tuyết/nước/đá lạnh mát mẻ; còn ly cafe nóng thì bối cảnh phải ấm áp có khói mờ.

## Examples

**Example 1: Nước hoa thiên nhiên**
Input: Đặt chai nước hoa hương gỗ vào rừng rậm.
Output (Prompt): "A glass perfume bottle placed on a raw mossy oak block deep in a forest. True scale, natural proportions. Contact shadow on the wood, hyper-realistic reflections on the glass. Sunbeams filtering through the leaves."

**Example 2: Nước giải khát mát lạnh**
Input: Lon soda trên bàn đá lạnh.
Output (Prompt): "A sleek soda can resting on a frozen marble countertop. Water droplets and condensation rendering. Global illumination, accurate physical sizing, freezing cold atmosphere."
