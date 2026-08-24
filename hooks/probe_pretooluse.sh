#!/bin/sh
# Kimi Code PreToolUse payload 探针（临时诊断工具）
#
# 用途: 验证 Kimi Code 的 PreToolUse hook 实际传入的 stdin JSON 结构，
#       特别是确认是否存在 subagent 身份字段（对应 Claude Code 的 agent_type），
#       这决定 ars_write_scope_guard.py 能否按"Bucket A 子代理"做身份隔离。
#
# 启用: touch hooks/.probe-on   （仅当标记文件存在时才记录 payload）
# 停用: rm hooks/.probe-on
# 日志: $KIMI_CODE_HOME/logs/pretooluse_probe.jsonl（KIMI_CODE_HOME 未设时回退 ~/.kimi-code/logs/）
#
# 行为: 始终输出 pass-through JSON 并以 exit 0 退出，绝不拦截任何工具调用。
PASS_THROUGH='{"hookSpecificOutput":{}}'

SELF_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PAYLOAD=$(cat)

if [ -f "$SELF_DIR/.probe-on" ]; then
    LOG_DIR="${KIMI_CODE_HOME:-$HOME/.kimi-code}/logs"
    mkdir -p "$LOG_DIR" 2>/dev/null || true
    LOG="$LOG_DIR/pretooluse_probe.jsonl"
    printf '%s\n' "$PAYLOAD" >> "$LOG" 2>/dev/null || true
fi

printf '%s\n' "$PASS_THROUGH"
exit 0
