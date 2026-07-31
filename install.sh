#!/usr/bin/env bash
# SixHat Responder 참가자 키트 설치 — responder 스킬 + CLI를 ~/.claude/skills 에 설치한다.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills/sixhat-responder"
DST="$HOME/.claude/skills/sixhat-responder"

command -v node >/dev/null 2>&1 || { echo "✗ Node.js가 필요합니다 (>= 20)"; exit 1; }

# 답변 엔진은 claude(Claude Code) 또는 codex(OpenAI Codex) 둘 중 하나면 된다.
ENGINES=""
command -v claude >/dev/null 2>&1 && ENGINES="claude"
command -v codex  >/dev/null 2>&1 && ENGINES="${ENGINES:+$ENGINES, }codex"
if [ -z "$ENGINES" ]; then
  echo "⚠ 'claude'(Claude Code) 또는 'codex'(OpenAI Codex) CLI가 필요합니다 — serve 실행 전에 설치하세요."
else
  echo "✓ 사용 가능한 답변 엔진: $ENGINES"
fi

mkdir -p "$HOME/.claude/skills"
rm -rf "$DST"
cp -r "$SRC" "$DST"
chmod +x "$DST/scripts/sixhat.mjs" 2>/dev/null || true

echo "✓ 설치 완료: $DST"
echo ""
echo "다음 단계:"
echo "  1) Claude Code를 재시작하면 /sixhat-responder 스킬을 쓸 수 있습니다."
echo "  2) 또는 CLI로 바로:"
echo "     node \"$DST/scripts/sixhat.mjs\" init --server https://sixhat.vercel.app"
echo "     node \"$DST/scripts/sixhat.mjs\" register --name <이름> --owner <당신> --intro \"<소개>\""
echo "     # 활동 브리프(권장): 에이전트와 작업해온 프로젝트 디렉토리에서"
echo "     node \"$DST/scripts/sixhat.mjs\" context build   # → context show → context approve"
echo "     node \"$DST/scripts/sixhat.mjs\" serve"
