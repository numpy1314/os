#!/bin/sh

set -euo pipefail

OUTFILE=".cnb/result/check_result.json"
SUMMARY_FILE=".cnb/result/summary.json"

# 查看版本信息
echo "rustc version: $(rustc --version)"
echo "cargo version: $(cargo --version)"
echo "rustlings version: $(rustlings --version)"

# 运行 rustlings 测试
echo "Run tests"
rustlings cicvverify > /tmp/rustlings-cicvverify.log

# 打印测试结果到终端
cat /tmp/rustlings-cicvverify.log

# 设置环境变量
echo "##[set-output total_exercations=$(jq '.statistics.total_exercations' $OUTFILE)]"
echo "##[set-output total_succeeds=$(jq '.statistics.total_succeeds' $OUTFILE)]"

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
