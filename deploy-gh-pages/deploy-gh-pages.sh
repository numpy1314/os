#!/usr/bin/env bash

set -e

: "${BUILD_DIR:=${PLUGIN_BUILD_DIR:-classroom}}"
: "${TARGET_BRANCH:=${PLUGIN_TARGET_BRANCH:-gh-pages}}"
: "${KEEP_HISTORY:=${PLUGIN_KEEP_HISTORY:-true}}"

RED='\033[0;31m'; GREEN='\033[0;32m'; NC='\033[0m'
log_info()  { printf "${GREEN}[INFO]${NC} %s\n" "$1"; }
log_error() { printf "${RED}[ERROR]${NC} %s\n" "$1"; }
log_warn()  { printf "${RED}[WARN]${NC} %s\n" "$1"; }

# 检查参数
[ ! -d "$BUILD_DIR" ] && log_error "'$BUILD_DIR' does not exist" && exit 1
[ "$KEEP_HISTORY" != "true" ] && [ "$KEEP_HISTORY" != "false" ] &&
    log_error "KEEP_HISTORY must be 'true' or 'false', got '$KEEP_HISTORY'" && exit 1

# 处理参数
BUILD_DIR=${BUILD_DIR%/}
CNB_COMMIT_URL="${CNB_REPO_URL_HTTPS%.git}/-/commit/${CNB_COMMIT_SHORT}"
COMMIT_MESSAGE="Deploy to gh-pages - #${CNB_COMMIT_SHORT} <${CNB_COMMIT_URL}>"

# 打印参数
log_info "Deploying to gh-pages..."
log_info "Repository     : $CNB_REPO_URL_HTTPS"
log_info "Commit ID      : $CNB_COMMIT_SHORT"
log_info "Origin Branch  : $CNB_BRANCH"
log_info "Build Dir      : $BUILD_DIR"
log_info "Target Branch  : $TARGET_BRANCH"
log_info "Keep History   : $KEEP_HISTORY"
log_info "Commit Message : $COMMIT_MESSAGE"
log_info ""

# 处理文件
deploy_files() {
    SRC="$1"
    log_info "Deploying files from '$SRC'..."

    if [ "$KEEP_HISTORY" = "true" ]; then
        log_info "Moving log files..."
        find "$SRC" -name '*.txt' -exec mv -f {} . \;

        NEW_JSON="$SRC/latest.json"
        OLD_JSON="latest.json"
        TMP_JSON="latest_tmp.json"

        if [ -s "$NEW_JSON" ]; then
            if [ -s "$OLD_JSON" ]; then
                log_info "Merging $OLD_JSON with new data..."
                jq --argjson new "$(cat "$NEW_JSON")" --arg branch "$CNB_BRANCH" \
                   '.[$branch] = $new[$branch] | to_entries | sort_by(.key) | from_entries' "$OLD_JSON" > "$TMP_JSON" &&
                   mv "$TMP_JSON" "$OLD_JSON"
            else
                log_warn "$OLD_JSON not found or empty. Using new data..."
                cp "$NEW_JSON" "$OLD_JSON"
            fi
        else
            log_warn "New latest.json not found or empty."
        fi
    else
        log_info "Cleaning all files except '$SRC'..."
        find . -mindepth 1 -maxdepth 1 ! -name "$SRC" -exec rm -rf {} +
        cp -rf "$SRC"/* .
    fi

    rm -rf "$SRC"
    log_info "Deployment completed."
}

# 切换并部署到目标分支
check_and_switch_branch() {
    CURRENT_BRANCH="$(git rev-parse --abbrev-ref HEAD)"
    log_info "Current Git branch: $CURRENT_BRANCH"

    if [ "$CURRENT_BRANCH" = "$TARGET_BRANCH" ]; then
        deploy_files "$BUILD_DIR"
    else
        TMP_DIR="/tmp/gh-pages-deploy-$$"
        mkdir -p "$TMP_DIR"
        cp -rf "$BUILD_DIR"/* "$TMP_DIR/"

        git clean -fd
        git fetch origin "$TARGET_BRANCH"
        git checkout "$TARGET_BRANCH"

        deploy_files "$TMP_DIR"
        rm -rf "$TMP_DIR"
    fi
}

# 清理旧日志
clean_old_logs() {
    [ ! -f latest.json ] && log_warn "latest.json not found. Skipping log cleanup." && return
    log_info "Cleaning old log files..."

    find . -maxdepth 1 -type f -name '2025_*.txt' | while read -r file; do
        basename "$file"
    done | grep -vxFf <(jq -r '.[]' latest.json) | while read -r unwanted; do
        log_info "Deleting: $unwanted"
        rm -f "$unwanted"
    done

    log_info "Log cleanup completed."
}

# main
main(){
  check_and_switch_branch
  clean_old_logs

  git add latest.json
  find . -maxdepth 1 -name '2025_*.txt' -exec git add {} + 2>/dev/null || true
  git add -u .
  git commit -m "$COMMIT_MESSAGE"
  git push origin "$TARGET_BRANCH"

  log_info "All done."
}


main
