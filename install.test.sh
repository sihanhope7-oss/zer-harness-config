#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
listing=$(bash install.sh --list)
[[ "$listing" == *'superpowers-dsh@0.4.0'* && "$listing" == *'dsh-closure-pet'* && "$listing" == *'20693c23cda9e2b8ed7cf489a38a54ea755cac71'* && "$listing" == *'dsh-closure-skin-0.1.1.tgz'* ]]
[[ "$listing" != *'dsh-whale-widget'* && "$listing" != *'ds-bot'* ]]
existing=$(mktemp -d)
trap 'rmdir "$existing"' EXIT
if output=$(ZER_DSH_HOME="$existing" bash install.sh 2>&1); then
  exit 1
fi
[[ "$output" == *'已存在'* ]]
[[ -z "$(/bin/ls -A "$existing")" ]]
printf '安装清单与覆盖保护测试通过\n'
