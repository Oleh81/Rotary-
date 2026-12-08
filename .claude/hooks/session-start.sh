#!/bin/bash
# graphify — граф кода для Claude (Олег 07.12: «везде», и в облаке).
# Облако каждый раз чистое: ставим пакет graphifyy (ДВЕ «y»; graphifyyy — подделка).
# В Graphify Cloud не регистрироваться: туда уходит код. Граф строится на месте
# в graphify-out/ (в git не идёт), в фоне — старт не держит. Сбой старт не ломает.
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
if ! command -v graphify >/dev/null 2>&1; then
  timeout 120 pip install -q --disable-pip-version-check graphifyy >/dev/null 2>&1 \
    || { echo "session-start: graphify не поставился — pip install graphifyy" >&2; exit 0; }
fi
[ -f "$HOME/.claude/skills/graphify/SKILL.md" ] \
  || timeout 30 graphify install --platform claude >/dev/null 2>&1 || true
mkdir -p "$HOME/.cache"
nohup timeout 600 graphify update . >"$HOME/.cache/graphify-update.log" 2>&1 </dev/null &
echo "session-start: graphify есть; граф кода graphify-out/ строится в фоне — graphify query/def/callers/importers"
exit 0
