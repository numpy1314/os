#!/usr/bin/env bash

SUMMARY_FILE=".cnb/result/summary.json"
mkdir -p "$(dirname $SUMMARY_FILE)"

score=0

if [ -f "latest.json" ]; then
    score=$(( $(jq 'keys | length' latest.json) * 100))

    cat > "$SUMMARY_FILE" << EOF
{
  "channel": "cnb",
  "courseId": $COURSE_ID,
  "ext": "aaa",
  "name": "$CNB_BUILD_USER",
  "score": $score,
  "totalScore": 500,
}
EOF
fi

cat "$SUMMARY_FILE"

# Setting cnb env
echo "##[set-output score=$score]"
