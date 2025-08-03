#!/usr/bin/env bash

branch=$CNB_BRANCH

GREEN='\033[0;32m'
NC='\033[0m'

log_info() { printf "${GREEN}[INFO]${NC} %s\n" "$1"; }

# 运行测试
id="${branch#ch}"
cd ci-user || exit
make test CHAPTER="${id}" > ../output_ch"${id}".txt || true

# 打印测试结果
log_info "====== output_ch${id}.txt 文件内容 ======"
cat ../output_ch"${id}".txt

# 计算分数
points=$(awk '/Test passed/ {
    if (match($0, /[0-9]+\/[0-9]+/)) {
        split(substr($0, RSTART, RLENGTH), parts, "/")
        print "points="parts[1]"/"parts[2]
    }
}' ../output_ch"${id}".txt)

# 打印 points
log_info "========= points=$points =========="

# 设置 CNB 环境变量
echo "##[set-output points=$points]"
