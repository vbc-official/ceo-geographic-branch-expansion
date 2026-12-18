<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-geographic-branch-expansion.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-geographic-branch-expansion'
)

$ErrorActionPreference = 'Stop'
$SkillId = '495'
$SkillSlug = 'ceo-geographic-branch-expansion'
$RepoUrl = 'https://github.com/vbc-official/ceo-geographic-branch-expansion.git'

$RequiredInputs = @(
    @{ Field = 'Kết quả vận hành tại thị trường gốc'; Detail = 'Thời gian có lãi liên tục, tỷ lệ giữ chân khách hàng, bộ SOP hoàn chỉnh và đội ngũ quản lý dự bị.' },
    @{ Field = 'Dữ liệu thị trường tỉnh/thành mục tiêu'; Detail = 'Quy mô dân số, thu nhập bình quân, mật độ đối thủ, chi phí thuê mặt bằng và nhân sự địa phương.' },
    @{ Field = 'Ngân sách đầu tư CAPEX & Vốn lưu động'; Detail = 'Chi phí thiết lập ban đầu và dự phòng lỗ vận hành (Working Capital Buffer) trong 6-12 tháng đầu.' },
    @{ Field = 'Phương án nhân sự điều hành tại chỗ'; Detail = 'Ai sẽ làm Giám đốc chi nhánh/Cửa hàng trưởng và cơ chế kiểm soát từ trụ sở chính.' }
)
$Checklist = @(
    'Bảng chấm điểm Mức độ sẵn sàng mở rộng (Expansion Readiness Scorecard).',
    'Báo cáo khảo sát thị trường địa bàn mới và phân tích đối thủ tại chỗ.',
    'Mô hình tài chính chi nhánh (CAPEX, Điểm hòa vốn, Thời gian hoàn vốn, Ngưỡng Stop-loss).',
    'Hồ sơ pháp lý lựa chọn mô hình (Chi nhánh / ĐĐKD / VPĐD) và Bộ quy chế quản trị từ xa.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra ''Cổng sẵn sàng'' tại trụ sở chính (Readiness Gate)'; Actions = @('Đảm bảo mô hình gốc đã có lãi ròng ổn định ít nhất 6-12 tháng liên tục, quy trình vận hành đã được viết thành SOP chuẩn hóa (không phụ thuộc vào sự có mặt hàng ngày của CEO).', 'Kiểm tra xem công ty đã có sẵn nhân sự quản lý ''hạt giống'' (được đào tạo tại trụ sở chính) để cử đi dẫn dắt chi nhánh mới hay chưa.') },
    @{ Step = 'Thẩm định dung lượng thị trường và Vị trí tại địa bàn mới'; Actions = @('Đo lường nhu cầu thực tế tại tỉnh/thành mục tiêu (thử nghiệm chạy quảng cáo/bán hàng online giao từ xa hoặc khảo sát thực địa trước khi thuê mặt bằng lớn).', 'Đánh giá mức độ cạnh tranh địa phương, khác biệt văn hóa tiêu dùng và chi phí logistics/cung ứng hàng hóa từ tổng kho.') },
    @{ Step = 'Lập Mô hình tài chính chi nhánh và Tính điểm hòa vốn (Break-even)'; Actions = @('Tính tổng vốn đầu tư ban đầu (CAPEX) + vốn dự phòng lỗ tối thiểu 6 tháng vận hành.', 'Tính sản lượng/doanh thu hòa vốn hàng tháng và thời gian hoàn vốn dự kiến (Payback Period); thiết lập ngưỡng cắt lỗ (Stop-loss Trigger) nếu sau 6-9 tháng không đạt mục tiêu.') },
    @{ Step = 'Lựa chọn hình thức pháp lý và Cơ chế quản trị từ xa'; Actions = @('Chọn thành lập Chi nhánh (hạch toán phụ thuộc hay độc lập), Địa điểm kinh doanh hay Văn phòng đại diện phù hợp với nhu cầu xuất hóa đơn và tối ưu quản lý thuế.', 'Thiết lập hệ thống báo cáo tuần (Scorecard), camera/POS kết nối trực tuyến và lịch kiểm tra chéo định kỳ từ trụ sở chính.') },
    @{ Step = 'Triển khai thí điểm (Soft Launch) và Đánh giá sau 90 ngày'; Actions = @('Vận hành thử nghiệm để tinh chỉnh quy trình chuỗi cung ứng và dịch vụ địa phương trước khi chi lớn cho khai trương.', 'Đánh giá toàn diện sau 90 ngày đầu để quyết định tiếp tục nhân rộng hay điều chỉnh mô hình.') }
)
$Rules = @(
    'Quy tắc ''Lãi trước khi nhân bản'': Tuyệt đối không nhân bản một mô hình chưa có lãi ròng bền vững tại điểm gốc (nhân bản một mô hình lỗ chỉ làm tăng tốc độ phá sản).',
    'Ngân sách mở điểm mới an toàn = 100% CAPEX dự toán + 20% Dự phòng phát sinh CAPEX + Tối thiểu 6 tháng chi phí vận hành cố định.',
    'Thời gian hoàn vốn (Payback Period) mục tiêu cho chi nhánh bán lẻ/dịch vụ thường <= 18-24 tháng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đánh giá điều kiện mở rộng chi nhánh sang tỉnh/thành phố mới'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
