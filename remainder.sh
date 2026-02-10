#!/bin/bash

remainder() {
  if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <TIME> [COMMENT]"
    return 1
  fi

  local    time=$1
  local comment=$@
  local default_comment='Time to do something!'

  echo "notify-send 'Remainder' '$comment'" | at $time
}

