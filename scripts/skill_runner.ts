import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
