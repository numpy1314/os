#!/bin/sh

set -euo pipefail

SUMMARY_FILE=".cnb/result/summary.json"

PLUGIN_CHANNEL=${PLUGIN_CHANNEL:-cnb}
PLUGIN_USER=${PLUGIN_USER:-$CNB_BUILD_USER}

[ -z "$PLUGIN_COURSE_ID" ] && echo "Error: COURSE_ID is not set" && exit 1
[ -z "$PLUGIN_POST_API" ] && echo "Error: POST_API is not set" && exit 1
[ -z "$PLUGIN_TOKEN" ] && echo "Error: TOKEN is not set" && exit 1

echo "准备发送分数到 API..."
echo "课程 ID: $PLUGIN_COURSE_ID"
echo "渠道: $PLUGIN_CHANNEL"
echo "提交者: $PLUGIN_USER"
echo "计算得到的分数: $PLUGIN_SCORE"
echo "总题数: $PLUGIN_TOTALSCORE"
echo

JSON_TEMPLATE='{
  "channel": "%s",
  "courseId": %d,
  "ext": "aaa",
  "name": "%s",
  "score": %s,
  "totalScore": %s
}'

JSON_PAYLOAD=$(printf "$JSON_TEMPLATE" \
  "$PLUGIN_CHANNEL" \
  "$PLUGIN_COURSE_ID" \
  "$PLUGIN_USER" \
  "$PLUGIN_SCORE" \
  "$PLUGIN_TOTALSCORE")

curl -X POST $PLUGIN_POST_API \
    -H "accept: application/json;charset=utf-8" \
    -H "Content-Type: application/json" \
    -H "token: $PLUGIN_TOKEN" \
    -d "$JSON_PAYLOAD" \
    --fail \
    --show-error \
    -v

echo
echo "API 调用尝试完成"
