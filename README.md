# Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-geographic-branch-expansion` | **Giấy phép:** MIT

Bộ tiêu chí và quy trình thẩm định trước khi mở rộng địa bàn (chi nhánh, cửa hàng, văn phòng đại diện mới): kiểm chứng độ chín của mô hình tại trụ sở chính, phân tích dung lượng thị trường địa phương, tính điểm hòa vốn và lập kế hoạch nhân bản.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Mô hình kinh doanh tại thành phố đầu tiên đã thành công và ban giám đốc muốn mở chi nhánh sang tỉnh/thành phố khác.
- Có lời mời hợp tác nhượng quyền hoặc mở điểm bán mới từ đối tác địa phương.
- Từng mở chi nhánh trước đây nhưng thất bại hoặc lỗ kéo dài do thiếu chuẩn bị vận hành từ xa.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-geographic-branch-expansion` để thực hiện: Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp 2020 (phân biệt Chi nhánh, Văn phòng đại diện, Địa điểm kinh doanh về hạch toán thuế, con dấu và thẩm quyền ký kết).
- Luật Quản lý thuế 2019 (khai thuế GTGT, TNDN, lệ phí môn bài cho chi nhánh hạch toán phụ thuộc vs độc lập).
- Mô hình đánh giá mức độ sẵn sàng nhân bản (Replicability & Unit Economics Scorecard).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Kết quả vận hành tại thị trường gốc** | Thời gian có lãi liên tục, tỷ lệ giữ chân khách hàng, bộ SOP hoàn chỉnh và đội ngũ quản lý dự bị. |
| **Dữ liệu thị trường tỉnh/thành mục tiêu** | Quy mô dân số, thu nhập bình quân, mật độ đối thủ, chi phí thuê mặt bằng và nhân sự địa phương. |
| **Ngân sách đầu tư CAPEX & Vốn lưu động** | Chi phí thiết lập ban đầu và dự phòng lỗ vận hành (Working Capital Buffer) trong 6-12 tháng đầu. |
| **Phương án nhân sự điều hành tại chỗ** | Ai sẽ làm Giám đốc chi nhánh/Cửa hàng trưởng và cơ chế kiểm soát từ trụ sở chính. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Kết quả vận hành tại thị trường gốc": "<Thời gian có lãi liên tục, tỷ lệ giữ chân khách >",
  "Dữ liệu thị trường tỉnh/thành mục tiêu": "<Quy mô dân số, thu nhập bình quân, mật độ đối th>",
  "Ngân sách đầu tư CAPEX & Vốn lưu động": "<Chi phí thiết lập ban đầu và dự phòng lỗ vận hàn>",
  "Phương án nhân sự điều hành tại chỗ": "<Ai sẽ làm Giám đốc chi nhánh/Cửa hàng trưởng và >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra 'Cổng sẵn sàng' tại trụ sở chính (Readiness Gate)
  - Đảm bảo mô hình gốc đã có lãi ròng ổn định ít nhất 6-12 tháng liên tục, quy trình vận hành đã được viết thành SOP chuẩn hóa (không phụ thuộc vào sự có mặt hàng ngày của CEO).
  - Kiểm tra xem công ty đã có sẵn nhân sự quản lý 'hạt giống' (được đào tạo tại trụ sở chính) để cử đi dẫn dắt chi nhánh mới hay chưa.

### Bước 2: Thẩm định dung lượng thị trường và Vị trí tại địa bàn mới
  - Đo lường nhu cầu thực tế tại tỉnh/thành mục tiêu (thử nghiệm chạy quảng cáo/bán hàng online giao từ xa hoặc khảo sát thực địa trước khi thuê mặt bằng lớn).
  - Đánh giá mức độ cạnh tranh địa phương, khác biệt văn hóa tiêu dùng và chi phí logistics/cung ứng hàng hóa từ tổng kho.

### Bước 3: Lập Mô hình tài chính chi nhánh và Tính điểm hòa vốn (Break-even)
  - Tính tổng vốn đầu tư ban đầu (CAPEX) + vốn dự phòng lỗ tối thiểu 6 tháng vận hành.
  - Tính sản lượng/doanh thu hòa vốn hàng tháng và thời gian hoàn vốn dự kiến (Payback Period); thiết lập ngưỡng cắt lỗ (Stop-loss Trigger) nếu sau 6-9 tháng không đạt mục tiêu.

### Bước 4: Lựa chọn hình thức pháp lý và Cơ chế quản trị từ xa
  - Chọn thành lập Chi nhánh (hạch toán phụ thuộc hay độc lập), Địa điểm kinh doanh hay Văn phòng đại diện phù hợp với nhu cầu xuất hóa đơn và tối ưu quản lý thuế.
  - Thiết lập hệ thống báo cáo tuần (Scorecard), camera/POS kết nối trực tuyến và lịch kiểm tra chéo định kỳ từ trụ sở chính.

### Bước 5: Triển khai thí điểm (Soft Launch) và Đánh giá sau 90 ngày
  - Vận hành thử nghiệm để tinh chỉnh quy trình chuỗi cung ứng và dịch vụ địa phương trước khi chi lớn cho khai trương.
  - Đánh giá toàn diện sau 90 ngày đầu để quyết định tiếp tục nhân rộng hay điều chỉnh mô hình.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc 'Lãi trước khi nhân bản': Tuyệt đối không nhân bản một mô hình chưa có lãi ròng bền vững tại điểm gốc (nhân bản một mô hình lỗ chỉ làm tăng tốc độ phá sản).
- Ngân sách mở điểm mới an toàn = 100% CAPEX dự toán + 20% Dự phòng phát sinh CAPEX + Tối thiểu 6 tháng chi phí vận hành cố định.
- Thời gian hoàn vốn (Payback Period) mục tiêu cho chi nhánh bán lẻ/dịch vụ thường <= 18-24 tháng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Mở chi nhánh theo cảm hứng hoặc để 'làm thương hiệu' khi trụ sở chính vẫn đang thiếu dòng tiền.
- [!] Thuê người địa phương hoàn toàn mới làm Giám đốc chi nhánh mà không cử người hiểu văn hóa và quy trình từ tổng công ty sang thiết lập ban đầu.
- [!] Quên tính chi phí quản lý gián tiếp, chi phí vận chuyển liên tỉnh và chênh lệch sức mua giữa các thành phố.

### Checklist đầu ra bắt buộc
- [ ] Bảng chấm điểm Mức độ sẵn sàng mở rộng (Expansion Readiness Scorecard).
- [ ] Báo cáo khảo sát thị trường địa bàn mới và phân tích đối thủ tại chỗ.
- [ ] Mô hình tài chính chi nhánh (CAPEX, Điểm hòa vốn, Thời gian hoàn vốn, Ngưỡng Stop-loss).
- [ ] Hồ sơ pháp lý lựa chọn mô hình (Chi nhánh / ĐĐKD / VPĐD) và Bộ quy chế quản trị từ xa.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-geographic-branch-expansion.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-geographic-branch-expansion` (Windows) hoặc `~/.gemini/config/plugins/ceo-geographic-branch-expansion` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-geographic-branch-expansion/` vào `.agents/skills/ceo-geographic-branch-expansion` hoặc `.claude/skills/ceo-geographic-branch-expansion`.

### Cấu trúc tệp trong Repository
```text
ceo-geographic-branch-expansion/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-geographic-branch-expansion/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
