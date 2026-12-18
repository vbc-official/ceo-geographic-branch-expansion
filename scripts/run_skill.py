#!/usr/bin/env python3
"""Python runner and input validator for ceo-geographic-branch-expansion."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "495",
  "slug": "ceo-geographic-branch-expansion",
  "title": "Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới",
  "description": "Bộ tiêu chí và quy trình thẩm định trước khi mở rộng địa bàn (chi nhánh, cửa hàng, văn phòng đại diện mới): kiểm chứng độ chín của mô hình tại trụ sở chính, phân tích dung lượng thị trường địa phương, tính điểm hòa vốn và lập kế hoạch nhân bản.",
  "category": "Chiến lược CEO, Quản trị & Khởi nghiệp",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Kết quả vận hành tại thị trường gốc",
      "detail": "Thời gian có lãi liên tục, tỷ lệ giữ chân khách hàng, bộ SOP hoàn chỉnh và đội ngũ quản lý dự bị."
    },
    {
      "field": "Dữ liệu thị trường tỉnh/thành mục tiêu",
      "detail": "Quy mô dân số, thu nhập bình quân, mật độ đối thủ, chi phí thuê mặt bằng và nhân sự địa phương."
    },
    {
      "field": "Ngân sách đầu tư CAPEX & Vốn lưu động",
      "detail": "Chi phí thiết lập ban đầu và dự phòng lỗ vận hành (Working Capital Buffer) trong 6-12 tháng đầu."
    },
    {
      "field": "Phương án nhân sự điều hành tại chỗ",
      "detail": "Ai sẽ làm Giám đốc chi nhánh/Cửa hàng trưởng và cơ chế kiểm soát từ trụ sở chính."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra 'Cổng sẵn sàng' tại trụ sở chính (Readiness Gate)",
      "actions": [
        "Đảm bảo mô hình gốc đã có lãi ròng ổn định ít nhất 6-12 tháng liên tục, quy trình vận hành đã được viết thành SOP chuẩn hóa (không phụ thuộc vào sự có mặt hàng ngày của CEO).",
        "Kiểm tra xem công ty đã có sẵn nhân sự quản lý 'hạt giống' (được đào tạo tại trụ sở chính) để cử đi dẫn dắt chi nhánh mới hay chưa."
      ]
    },
    {
      "stepTitle": "Thẩm định dung lượng thị trường và Vị trí tại địa bàn mới",
      "actions": [
        "Đo lường nhu cầu thực tế tại tỉnh/thành mục tiêu (thử nghiệm chạy quảng cáo/bán hàng online giao từ xa hoặc khảo sát thực địa trước khi thuê mặt bằng lớn).",
        "Đánh giá mức độ cạnh tranh địa phương, khác biệt văn hóa tiêu dùng và chi phí logistics/cung ứng hàng hóa từ tổng kho."
      ]
    },
    {
      "stepTitle": "Lập Mô hình tài chính chi nhánh và Tính điểm hòa vốn (Break-even)",
      "actions": [
        "Tính tổng vốn đầu tư ban đầu (CAPEX) + vốn dự phòng lỗ tối thiểu 6 tháng vận hành.",
        "Tính sản lượng/doanh thu hòa vốn hàng tháng và thời gian hoàn vốn dự kiến (Payback Period); thiết lập ngưỡng cắt lỗ (Stop-loss Trigger) nếu sau 6-9 tháng không đạt mục tiêu."
      ]
    },
    {
      "stepTitle": "Lựa chọn hình thức pháp lý và Cơ chế quản trị từ xa",
      "actions": [
        "Chọn thành lập Chi nhánh (hạch toán phụ thuộc hay độc lập), Địa điểm kinh doanh hay Văn phòng đại diện phù hợp với nhu cầu xuất hóa đơn và tối ưu quản lý thuế.",
        "Thiết lập hệ thống báo cáo tuần (Scorecard), camera/POS kết nối trực tuyến và lịch kiểm tra chéo định kỳ từ trụ sở chính."
      ]
    },
    {
      "stepTitle": "Triển khai thí điểm (Soft Launch) và Đánh giá sau 90 ngày",
      "actions": [
        "Vận hành thử nghiệm để tinh chỉnh quy trình chuỗi cung ứng và dịch vụ địa phương trước khi chi lớn cho khai trương.",
        "Đánh giá toàn diện sau 90 ngày đầu để quyết định tiếp tục nhân rộng hay điều chỉnh mô hình."
      ]
    }
  ],
  "rules": [
    "Quy tắc 'Lãi trước khi nhân bản': Tuyệt đối không nhân bản một mô hình chưa có lãi ròng bền vững tại điểm gốc (nhân bản một mô hình lỗ chỉ làm tăng tốc độ phá sản).",
    "Ngân sách mở điểm mới an toàn = 100% CAPEX dự toán + 20% Dự phòng phát sinh CAPEX + Tối thiểu 6 tháng chi phí vận hành cố định.",
    "Thời gian hoàn vốn (Payback Period) mục tiêu cho chi nhánh bán lẻ/dịch vụ thường <= 18-24 tháng."
  ],
  "pitfalls": [
    "Mở chi nhánh theo cảm hứng hoặc để 'làm thương hiệu' khi trụ sở chính vẫn đang thiếu dòng tiền.",
    "Thuê người địa phương hoàn toàn mới làm Giám đốc chi nhánh mà không cử người hiểu văn hóa và quy trình từ tổng công ty sang thiết lập ban đầu.",
    "Quên tính chi phí quản lý gián tiếp, chi phí vận chuyển liên tỉnh và chênh lệch sức mua giữa các thành phố."
  ],
  "checklist": [
    "Bảng chấm điểm Mức độ sẵn sàng mở rộng (Expansion Readiness Scorecard).",
    "Báo cáo khảo sát thị trường địa bàn mới và phân tích đối thủ tại chỗ.",
    "Mô hình tài chính chi nhánh (CAPEX, Điểm hòa vốn, Thời gian hoàn vốn, Ngưỡng Stop-loss).",
    "Hồ sơ pháp lý lựa chọn mô hình (Chi nhánh / ĐĐKD / VPĐD) và Bộ quy chế quản trị từ xa."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
