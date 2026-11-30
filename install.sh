#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ ${1:-} == --list ]]; then
  /usr/bin/awk '/^  "dependencies"/{show=1;next} show && /^  }/{exit} show {gsub(/^[[:space:]]+|[",]/, ""); sub(/: /, "@"); print}' profile.json
  exit 0
fi
if [[ $# != 0 && ( $# != 1 || $1 != --launch ) ]]; then
  printf '用法：bash install.sh [--list | --launch]\n' >&2
  exit 1
fi

target=${ZER_DSH_HOME:-$HOME/.dsh-zer}
[[ "$target" == /* ]] || { printf 'ZER_DSH_HOME 必须是绝对路径。\n' >&2; exit 1; }
if [[ ${1:-} != --launch && ( -e "$target" || -L "$target" ) ]]; then
  printf '目标已存在，不会覆盖：%s\n' "$target" >&2
  exit 1
fi

app=${ZER_DSH_APP:-/Applications/DeepSeek Harness.app}
exe="$app/Contents/MacOS/DeepSeek Harness"
resources="$app/Contents/Resources"
if [[ ! -x "$exe" ]]; then
  printf '请先安装官方 DeepSeek Harness Desktop；不在 /Applications 时请设置 ZER_DSH_APP。\n' >&2
  exit 1
fi
version=$(ELECTRON_RUN_AS_NODE=1 "$exe" -e 'const fs=require("node:fs"); console.log(JSON.parse(fs.readFileSync(process.argv[1], "utf8")).version)' "$resources/app.asar/package.json")
if [[ "$version" != 0.2.2-rc.3 ]]; then
  printf '此配置只验证了 Desktop 0.2.2-rc.3；本机是 %s。请用 README 的手动方式，不会覆盖现有配置。\n' "$version" >&2
  exit 1
fi

if [[ ${1:-} == --launch ]]; then
  [[ -f "$target/.zer-installed" ]] || { printf '请先安装配置：%s\n' "$target" >&2; exit 1; }
  if /bin/ps -axo comm= | /usr/bin/awk '/\/Contents\/MacOS\/DeepSeek Harness$/ { running=1 } END { exit !running }'; then
    printf '请先从菜单完全退出正在运行的 DeepSeek Harness，再运行启动命令。\n' >&2
    exit 1
  fi
  exec env -u ELECTRON_RUN_AS_NODE -u DSH_PROFILE -u DSH_PROFILE_DIR DSH_HOME="$target" "$exe"
fi

runtime="$resources/runtime/primary-runtime/dependencies"
node="$runtime/node/bin/node"
pnpm="$runtime/pnpm/bin/pnpm.cjs"
[[ -x "$node" && -f "$pnpm" ]] || { printf '未找到 Desktop 自带的 Node 和 pnpm。\n' >&2; exit 1; }
umask 077
mkdir "$target"
trap 'printf "安装中断，原配置未被覆盖。未完成的目录：%s\n" "$target" >&2' ERR
profile="$target/profiles/desktop"
mkdir -p "$profile"
cp profile.json "$profile/package.json"
printf 'packages:\n  - .\n\nnodeLinker: hoisted\nautoInstallPeers: false\n' > "$profile/pnpm-workspace.yaml"
printf '[]\n' > "$profile/cordis.patch.yml"
env -u ELECTRON_RUN_AS_NODE -u DSH_PROFILE -u DSH_PROFILE_DIR DSH_HOME="$target" NPM_CONFIG_USERCONFIG=/dev/null NPM_CONFIG_GLOBALCONFIG=/dev/null "$node" "$pnpm" --dir "$profile" install --registry=https://registry.npmjs.org/ --ignore-scripts --no-frozen-lockfile
cp pet-settings.json "$target/.dshcl.json"
printf '%s\n' "$version" > "$target/.zer-installed"
printf '配置已安装到 %s。请退出已打开的 DSH，运行 bash install.sh --launch。\n' "$target"
