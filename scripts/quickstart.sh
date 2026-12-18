#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="495"
SKILL_SLUG="ceo-geographic-branch-expansion"
REPO_URL="https://github.com/vbc-official/ceo-geographic-branch-expansion.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Kết quả vận hành tại thị trường gốc" "Thời gian có lãi liên tục, tỷ lệ giữ chân khách hàng, bộ SOP hoàn chỉnh và đội ngũ quản lý dự bị."
  printf '  - %s: %s\n' "Dữ liệu thị trường tỉnh/thành mục tiêu" "Quy mô dân số, thu nhập bình quân, mật độ đối thủ, chi phí thuê mặt bằng và nhân sự địa phương."
  printf '  - %s: %s\n' "Ngân sách đầu tư CAPEX & Vốn lưu động" "Chi phí thiết lập ban đầu và dự phòng lỗ vận hành (Working Capital Buffer) trong 6-12 tháng đầu."
  printf '  - %s: %s\n' "Phương án nhân sự điều hành tại chỗ" "Ai sẽ làm Giám đốc chi nhánh/Cửa hàng trưởng và cơ chế kiểm soát từ trụ sở chính."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng chấm điểm Mức độ sẵn sàng mở rộng (Expansion Readiness Scorecard)."
  printf '%s\n' "2. [ ] Báo cáo khảo sát thị trường địa bàn mới và phân tích đối thủ tại chỗ."
  printf '%s\n' "3. [ ] Mô hình tài chính chi nhánh (CAPEX, Điểm hòa vốn, Thời gian hoàn vốn, Ngưỡng Stop-loss)."
  printf '%s\n' "4. [ ] Hồ sơ pháp lý lựa chọn mô hình (Chi nhánh / ĐĐKD / VPĐD) và Bộ quy chế quản trị từ xa."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
