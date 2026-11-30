# zer配置harness

把我正在用的 DeepSeek Harness 桌面环境分享给新手：只包含已启用的插件、可露希尔皮肤、调过的桌宠和一部分外观设置。不包含登录、密钥、聊天记录、账单、个人工作区、其他插件的本地数据，也不重新分发 Harness 安装包或桌宠素材。

## macOS：从零安装

1. 从 [DeepSeek Harness 官网](https://deepseek.com/harness/) 下载并安装 Desktop。自动安装脚本针对 **Desktop 0.2.2-rc.3**；这是我这台机器的版本。如果官网提供的版本不同，用下面的「手动安装」，不要为这套配置强行降级。Windows 也使用手动方式。
2. 在此 GitHub 页面点 **Code → Download ZIP**，解压。在「终端」输入 `cd `（末尾留一个空格），把解压后的文件夹拖进终端，再按回车。
3. 运行安装命令。它只创建 `~/.dsh-zer`，不会覆盖你原有的 `~/.dsh`。

   ```bash
   bash install.sh --list
   bash install.sh
   ```

4. 如果已打开 Harness，先用 `⌘Q` 完全退出，再从刚才的终端启动分享配置。需要账号的服务请用你自己的账号登录。以后也用同一条命令开启这套配置；从 Dock 正常打开仍使用应用默认的数据目录。应用级设置与 Electron 缓存不在此隔离目录内。

   ```bash
   bash install.sh --launch
   ```

### 手动安装（其他版本或 Windows）

1. 打开 **设置 → 插件**。根据下表搜索或在添加入口输入包名与版本，安装后启用；优先使用与当前 Harness 兼容的版本。三个官方实验功能在内置插件列表里开启，无需另装一套 Harness。
2. 如果该版本允许直接安装 tarball URL，皮肤与桌宠的固定地址在 [`profile.json`](profile.json) 中。桌宠来自 [调校版 fork](https://github.com/sihanhope7-oss/dsh-closure-pet/tree/feat/pet-tuning)，皮肤来自 [原作者发布页](https://github.com/fengshiyangrouguan/dsh-closure-skin/releases/tag/v0.1.1)。如果插件管理器不支持该来源，或显示兼容警告，先跳过，不要强制绕过。先试官方兼容版本也可以，但它不是这里固定的调校版。
3. 在桌宠设置里按需调节；分享预设为尺寸 75%、气泡比例 60%、关闭底板、开启音效、音量 70%。本地的皮肤字体与扫描线偏好，以及模型与服务账号，需要你在界面里自行选择。

## 启用了哪些插件

| 外部插件 | 固定版本或来源 |
| --- | --- |
| `superpowers-dsh` | `0.4.0` |
| `@tt-a1i/archify-dsh` | `1.0.0` |
| `@smalltailqwq/dsh-client-ui-skin-deep-whale-manager` | `0.1.8` |
| `dshmarket` | `1.73.11` |
| `dsh-context` | `0.85.1` |
| `billion-context` | `0.1.218` |
| `dsh-claude-preset` | `1.0.1` |
| `dsh-closure-pet` | `3.2.0` 调校版，提交 `20693c23cda9e2b8ed7cf489a38a54ea755cac71` |
| `dsh-closure-skin` | `0.1.1`，原作者发行包 |
| `dsh-codex-subscription` | `3.2.36` |

官方内置的实验插件也保留了启用顺序：实验插件市场、自动审查、Git worktree 工具。安装脚本禁用第三方安装脚本，但启用插件后，Harness 仍会运行插件代码；只启用你信任的插件。

## 已验证和未验证的部分

在全新数据目录安装了上述十个包，核对了调校版桌宠的代码与提示音，并用同版本 Harness 合成了配置。包管理器在独立插件目录会报告部分宿主对等依赖缺失；Desktop 自带其中的宿主模块，但这次没有逐个验证插件在 Desktop 窗口里的运行效果，也没有验证登录及其他操作系统。

如果安装中断，原目录不会被覆盖。可以给下一次安装指定一个新的绝对路径，例如 `ZER_DSH_HOME="$HOME/.dsh-zer-test" bash install.sh`；启动时也要用同一个 `ZER_DSH_HOME`。要回到原环境，退出当前窗口后从 Dock 正常打开 Harness 即可。
