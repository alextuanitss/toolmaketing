---
name: Typography Renderer
description: Kỹ năng chuyên biệt để render text lên hình ảnh sử dụng khả năng text-rendering mạnh mẽ của Nano Banana v2.0. Sử dụng khi người dùng yêu cầu in chữ, viết chữ lên các biển báo, áo thun, ly nước, vật thể trong ảnh.
---

# Typography Renderer

Render chữ (Text) lên ảnh luôn là điểm yếu của các thế hệ AI cũ, nhưng lại là điểm mạnh tuyệt đối của hệ thống này (ví dụ: mô hình Nano Banana v2.0). Kỹ năng này đảm bảo văn bản xuất hiện trên ảnh sắc nét, đúng chính tả, không lỗi phông và quan trọng nhất là hòa hợp tự nhiên với bối cảnh vật lý.

## Hướng dẫn thực thi:

1. **Tuân Thủ Dấu Ngoặc Kép:** Đây là lệnh bắt buộc. Khi có yêu cầu in chữ/viết chữ (trên áo, bảng hiệu, ly nước...), bạn phải đặt CHÍNH XÁC toàn bộ cụm từ đó trong dấu ngoặc kép `""` ở phần `prompt`.
2. **Khẳng Định Vị Trí Vật Lý (Physical Placement):** Không chỉ nói in chữ gì, mà phải chỉ rõ in ở đâu. Mô tả khu vực đặt chữ: `clearly printed on the center of the t-shirt`, `bright glowing neon sign on the window`, `etched into the wooden table`.
3. **Phụ Trợ Không Gian Chữ:** Tránh việc AI vẽ chữ bị sát lề ảnh, hãy chừa một khoảng không an toàn cho chữ bằng cụm từ `clear legible text with ample negative space around it`.
4. **Kiểm Soát Độ Sáng Tạo (Stylize - `--s`):** Để text không bị biến thành các dải ký tự kỳ dị do AI cố tình "nghệ thuật hóa", hãy giới hạn tham số `--s` ở mức trung bình (khoảng `--s 200` đến `--s 500`) khi độ chính tả văn bản là ưu tiên hàng đầu.
5. **Định Hình Font Chữ (Typography Style):** Yêu cầu cụ thể phong cách chữ để ăn nhập với thương hiệu. Ví dụ: `bold sans-serif clear typography` (Cho dân Tech rành mạch), `elegant cursive font`, hoặc `vintage serif 70s style`.

## Examples

**Example 1: In bảng hiệu quán**
Input: Tạo ảnh chụp một quán ăn ban đêm có biển quảng cáo đèn neon ghi "Phở 24h".
Output (Prompt): "A cinematic night photography shot of a bustling street food stall. A bright glowing neon sign hanging above clearly reading 'Phở 24h' in bold modern typography. Minimalist clear background to let the text shine. --s 200"

**Example 2: In trên áo thun**
Input: Một anh nhân viên mặc áo thun trắng, trước ngực in chữ "Super Team".
Output (Prompt): "A portrait of a male employee wearing a plain white t-shirt. The words 'Super Team' are clearly printed on the center chest of the t-shirt in bold block letters. Clear legible text with ample negative space around it. --s 400"
