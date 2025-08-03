#!/usr/bin/env bash

set -euo pipefail

OUTFILE=".cnb/result/check_result.json"
SUMMARY_FILE=".cnb/result/summary.json"

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { printf "${GREEN}[INFO]${NC} %s\n" "$1"; }
log_error() { printf "${RED}[ERROR]${NC} %s\n" "$1"; }
log_debug() { printf "${BLUE}[DEBUG]${NC} %s\n" "$1"; }

# 查看版本信息
log_info "rustc version: $(rustc --version)"
log_info "cargo version: $(cargo --version)"
log_info "rustlings version: $(rustlings --version)"

# 运行 rustlings 测试
log_debug "Run tests"
rustlings cicvverify > /tmp/rustlings-cicvverify.log

# 打印测试结果到终端
log_info "======== /tmp/rustlings-cicvverify.log ========"
cat /tmp/rustlings-cicvverify.log

# 设置环境变量
total_exercations=$(jq '.statistics.total_exercations' $OUTFILE)
total_succeeds=$(jq '.statistics.total_succeeds' $OUTFILE)
echo "##[set-output total_exercations=$total_exercations]"
echo "##[set-output total_succeeds=$total_succeeds]"

# 生成新的 JSON 内容
cat > "$SUMMARY_FILE" <<EOF
{
  "channel": "cnb",
  "courseId": $COURSE_ID,
  "ext": "aaa",
  "name": "$CNB_BUILD_USER",
  "score": $total_succeeds,
  "totalScore": $total_exercations
}
EOF
