# Rotary — заметки для Claude

## graphify — граф кода (Олег 2026-12-07: «везде»)

Ставится сам при старте облачной сессии (`.claude/hooks/session-start.sh`, пакет `graphifyy`,
две «y»; `graphifyyy` — подделка); граф `graphify-out/` строится в фоне, в git не идёт.
В Graphify Cloud не регистрироваться.

- На вопрос о коде — сначала граф, потом grep и файлы: `graphify def ИМЯ`, `graphify callers ИМЯ`,
  `graphify importers ФАЙЛ`, `graphify outline ФАЙЛ`; широкий вопрос — `graphify query "<вопрос>"`.
- После правки кода — `graphify update .` (без модели, бесплатно).
