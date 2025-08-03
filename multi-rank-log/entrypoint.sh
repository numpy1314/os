#!/usr/bin/env sh

set -x

ARGS=""

# details -> PLUGIN_DETAILS -> --details (optional)
ARGS="$ARGS${PLUGIN_DETAILS:+ --details \"$PLUGIN_DETAILS\"}"

# points -> PLUGIN_POINTS -> --points (required)
: "${PLUGIN_POINTS:?Error: points is required}"
ARGS="$ARGS --points \"$PLUGIN_POINTS\""

# stop-if-fail -> PLUGIN_STOP_IF_FAIL -> --stop-if-fail (optional)
[ "$PLUGIN_STOP_IF_FAIL" = "true" ] && ARGS="$ARGS --stop-if-fail"

# public-dir -> PLUGIN_PUBLIC_DIR -> --public-dir (optional)
ARGS="$ARGS${PLUGIN_PUBLIC_DIR:+ --public-dir \"$PLUGIN_PUBLIC_DIR\"}"

# ref -> PLUGIN_REF -> --ref (required)
: "${PLUGIN_REF:?Error: ref is required}"
ARGS="$ARGS --ref \"$PLUGIN_REF\""

eval "python3 /bin/multi_rank_log.py $ARGS"

