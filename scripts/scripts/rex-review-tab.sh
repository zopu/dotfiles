#!/bin/sh
# Usage: rex-review-tab.sh [rex run/new options] -- COMMAND...
#
# Opens COMMAND in a new tab of the Rex session $REX_REVIEW_SESSION
# (default "reviews"), creating the session with that tab as its first
# window when it doesn't exist, then shows that tab in the Rex app and
# brings the app to the front.
set -e
session=${REX_REVIEW_SESSION:-reviews}

if rex session inspect "$session" >/dev/null 2>&1; then
	window=$(rex run -s "$session" --json "$@" | jq -er .window_id)
else
	window=$(rex new "$session" --json "$@" | jq -er '.initial_windows[0].window_id')
fi
session_id=$(rex session inspect "$session" --json | jq -er .session_id)

rex do session.select session_id="$session_id" window_id="$window"
open -a Rex
