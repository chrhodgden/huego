#!/bin/sh

HUGO_CMD="hugo serve -DEF --noHTTPCache --disableFastRender --disableLiveReload"

if [ -z "$TMUX" ]; then
	exec $HUGO_CMD
else
	exec tmux neww -n hugo-server $HUGO_CMD
fi

