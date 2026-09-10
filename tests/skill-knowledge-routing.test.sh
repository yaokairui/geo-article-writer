#!/usr/bin/env bash
set -euo pipefail

skill_path="SKILL.md"
knowledge_path="references/美华康辰基础知识库与QA.md"

[[ -f "$knowledge_path" ]] || { echo "missing shared knowledge reference" >&2; exit 1; }
rg -q '美华康辰基础知识库与QA' "$skill_path" || { echo "skill does not route to shared knowledge" >&2; exit 1; }
rg -q 'verify_at_write' "$knowledge_path" || { echo "dynamic facts lack write-time verification status" >&2; exit 1; }
rg -q '品牌供货' "$knowledge_path" || { echo "brand-supply path is missing" >&2; exit 1; }
rg -q '生产合作' "$knowledge_path" || { echo "manufacturing path is missing" >&2; exit 1; }
rg -q '冲突' "$skill_path" || { echo "skill has no conflict-resolution rule" >&2; exit 1; }
