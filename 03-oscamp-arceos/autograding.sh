#!/usr/bin/env bash

set -euo pipefail

SUMMARY_FILE=".cnb/result/summary.json"

# 查看版本信息
echo "rustc version: $(rustc --version)"
echo "cargo version: $(cargo --version)"
echo "qemu version: $(qemu-system-riscv64 --version)"
echo "OS: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d= -f2- | tr -d '"')"
echo "Kernel: $(uname -srmo)"

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { printf "${GREEN}[INFO]${NC} %s\n" "$1"; }
log_error() { printf "${RED}[ERROR]${NC} %s\n" "$1"; }

# 运行测试
log_info "Run tests"
chmod -R +x scripts/
./scripts/total-test.sh > /tmp/arceos.log

# 打印测试结果到终端
log_info "======== /tmp/arceos.log ========"
cat /tmp/arceos.log
if [ -f test.output ]; then
  log_info "======== test.output ========"
  cat test.output
fi

# 记录分数
score=$(tail -n1 /tmp/arceos.log)
log_info "======== SCORE: $score ========"

# 设置环境变量
echo "##[set-output score=$score]"

# 生成新的 JSON 内容
mkdir -p .cnb/result || true
cat > "$SUMMARY_FILE" <<EOF
{
  "channel": "cnb",
  "courseId": $COURSE_ID,
  "ext": "{}",
  "name": "$CNB_BUILD_USER",
  "score": $score,
  "totalScore": 600
}
EOF
