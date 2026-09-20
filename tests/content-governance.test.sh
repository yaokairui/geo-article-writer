#!/usr/bin/env bash
set -euo pipefail

[[ -f references/文章交付检查.md ]] || { echo "missing delivery checklist" >&2; exit 1; }
[[ -f references/文章质量评分.md ]] || { echo "missing quality rubric" >&2; exit 1; }
[[ -f reviews/article-audits/_template.md ]] || { echo "missing audit template" >&2; exit 1; }
for brief in briefs/美华康辰.brief.md briefs/弘德堂.brief.md briefs/赫璞.brief.md; do
  [[ -f "$brief" ]] || { echo "missing brief: $brief" >&2; exit 1; }
done
rg -q '交付前必须完成.*文章交付检查' SKILL.md
rg -q 'article-audits' SKILL.md
rg -q 'audit_status:' SKILL.md
rg -q '只有 `audit_status: 通过`' SKILL.md
rg -q 'published_url:' SKILL.md
rg -q 'last_reviewed_at:' SKILL.md
rg -q 'refresh_reason:' SKILL.md
rg -q '发布身份与披露.md' SKILL.md
rg -q '平台模板.md' SKILL.md
rg -q 'mediste_website' SKILL.md
rg -q '先读取对应实体 Brief' briefs/README.md
rg -q '最高优先级行动' reviews/article-audits/_template.md
rg -q '维护与复核' reviews/article-audits/_template.md
rg -q '事实与实体|合规与风险|GEO 查询覆盖|平台与结构' reviews/article-audits/_template.md
change_dir="openspec/changes/improve-content-ops-governance"
if [[ ! -d "$change_dir" ]]; then
  change_dir="openspec/changes/archive/2026-09-20-improve-content-ops-governance"
fi
[[ -d "$change_dir" ]] || { echo "missing OpenSpec change directory" >&2; exit 1; }
rg -q '^## ADDED Requirements' "$change_dir/specs/geo-article-workflow/spec.md"
audit_line=$(rg -n '交付前必须完成' SKILL.md | cut -d: -f1 | head -1)
complete_line=$(rg -n '只有 `audit_status: 通过`' SKILL.md | cut -d: -f1 | head -1)
(( audit_line < complete_line ))
rg -q '阻断' references/文章交付检查.md
rg -q '通过|需修改|阻断' reviews/article-audits/_template.md
