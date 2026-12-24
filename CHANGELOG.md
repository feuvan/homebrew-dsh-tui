# Changelog

[简体中文](#简体中文) · [English](#english)

---

## 简体中文

### 0.4.0-alpha.1-20261224.2 · 2026-12-24

- feat(tui): split terminal features into plugins and share lifecycle (`0bc90ad257`)
- chore(tui): require pi-tui 1.11.0 (`8e6621a7ce`)
- 基于提交 `0bc90ad257`（上游版本 `0.4.0-alpha.1`）自动构建并更新四平台预构建归档。
### 0.4.0-alpha.1-20261224.1 · 2026-12-24

- Merge tag 'dsh-v0.4.0-alpha.1' into feat/tui-interaction-upgrade (`237d3536ec`)
- 基于提交 `237d3536ec`（上游版本 `0.4.0-alpha.1`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261222.3 · 2026-12-22

- feat(tui): align file paste with Antigravity (`23bfd6743e`)
- 基于提交 `23bfd6743e`（上游版本 `0.3.0-rc.4`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261222.2 · 2026-12-22

- feat(tui): hint Ctrl+O expansion and empty-prompt rewind (`c649eb8907`)
- 基于提交 `c649eb8907`（上游版本 `0.3.0-rc.4`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261222.1 · 2026-12-22

- feat(tui): clear composer draft with double Esc (`ae4fbcdaf8`)
- 基于提交 `ae4fbcdaf8`（上游版本 `0.3.0-rc.4`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261221.2 · 2026-12-21

- fix(plugin-manager): recover from pnpm store changes and failed installs (`0668aec1f1`)
- 基于提交 `0668aec1f1`（上游版本 `0.3.0-rc.4`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261221.1 · 2026-12-21

- feat(tui): align work details, add two-state Ctrl+O, reuse shared runtime (`8db700333f`)
- 基于提交 `8db700333f`（上游版本 `0.3.0-rc.4`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.4-20261218.1 · 2026-12-18

- 同步上游 `deepseek-harness` master 至 `9e7a0955`（`dsh-v0.3.0-rc.4`），移除已退役的 `workflow` 与 `Ralph` 工具引用，重新同步 TUI 五个内置预置声明与 Web profile 保持逐字节一致，并将 TUI 组件包统一升级至 `0.3.0-rc.4`。
- 新增 **OSC 7501（Program Status Protocol, rev 0.4）** 终端状态上报：启动时发送 `OSC 7501 ; ?` 进行特性探测与 `states`/`kinds` 能力协商（未回复时静默不发射，不依赖 `TERM` 嗅探）。
- 主会话与子智能体状态实时映射：上报根记录（`app=dsh`）的 `idle`、`working`（含运行中工具或处理阶段摘要及 `todo` 完成百分比 `progress`）、`blocked`（区分 `permission`、`question`、`auth` 三类 `kind`）、`done` 与 `error`；同时由 `dsh-tui-agent-team` 为活跃子智能体上报 `subagent/...` 独立子记录（最多 63 条子记录、连同根记录共 64 条，超出按 LRU 淘汰并发送 `state=clear`）。
- 新增实时配置与诊断：支持在 `/config` → 终端显示 中即时切换 `programStatus`（`auto` / `always` / `off`，默认 `auto`），在 `/terminal` 面板展示协商状态、支持集合与当前上报计数；正常退出或挂起时自动为非终态记录发送 `state=clear` 并保留终态 `done` / `error` 根记录，致命异常关闭时写入 `state=error` 根记录。
- 基于功能分支合并提交 `87a64cdb42`（功能提交 `02ba47c32e`）自动构建并更新四平台预构建归档。

### 0.3.0-rc.3-20261217.1 · 2026-12-17

- ci(tui): use git log -n --first-parent in release notes to avoid SIGPIPE on upstream merges (`35d9f9eca2`)
- Merge upstream master d87fa15e into feat/tui-interaction-upgrade (`5ae678aba2`)
- feat(tui): add /new command to start a fresh Session in place (`deb201eb9d`)
- 基于提交 `35d9f9eca2`（上游版本 `0.3.0-rc.3`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.2-20261217.1 · 2026-12-17

- feat(tui): overhaul plan mode UX with scrollable review, inline feedback, editor view, and Shift+Tab cycling (`6a1e8a3de0`)
- 基于提交 `6a1e8a3de0`（上游版本 `0.3.0-rc.2`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.2-20261215.1 · 2026-12-15

- ci(tui): use clang+lld for macOS cross-addon and avoid help pipe EPIPE (`76a319800b`)
- perf(tui): speed up session resume startup, transcript rendering, and SEA packaging (`7abe6b40d1`)
- feat(tui): add /rewind conversation rewind with Esc Esc shortcut and Linux-hosted macOS release cross-build (`254ba56071`)
- ci(tui): automate multi-platform release and Homebrew tap updates (`1ad100a163`)
- 基于提交 `76a319800b`（上游版本 `0.3.0-rc.2`）自动构建并更新四平台预构建归档。
### 0.3.0-rc.2-20261214.1 · 2026-12-14

- 同步上游 `deepseek-harness` master 至 `5cbf6b8d`（`dsh-v0.3.0-rc.2` 与 `@earendil-works/pi-ai` 1.10.0），并将 TUI 组件包升级至 `0.3.0-rc.2`。
- 新增 `/btw <question>` 临时旁路问答卡片：无需打断正在运行的 Agent 轮次即可流式回答并调用只读工具（`read`、`grep`、`glob`、`web_search`、`web_fetch`），不写入 Session 历史；支持无参数 `/btw` 重新展开最近回答、`Tab` 展开/折叠、展开后 `↑/↓` 与 `PgUp/PgDn` 滚动、空白输入框下 `←/→` 翻看历史与 `Enter` 关闭，以及 `Esc` / `Ctrl+C` 优先取消或收起卡片。
- `Ctrl+R`（`/reasoning`）与 `Ctrl+O`（`/cards`）切换时原地重绘会话（含 `inline` 滚动锚点重置），不再追加 `Reasoning visibility: ...` / `Tool cards: ...` 提示行；两者保持相互独立，底栏新增 `工具卡 <模式>`（`cards <mode>`），`/config` → 终端显示 实时展示当前本地化值。
- `/permission` 与 `/config` → 权限 选择会持久化到 profile 的 `permission.defaultPreset` 供新会话默认使用；`Shift+Tab` 仍仅作用于当前会话，`--resume` 保持会话自身记录的权限模式。
- 正常退出恢复终端屏幕后打印区分安装渠道的恢复命令（预构建为 `dsh-tui --resume <session-id>`，源码为 `dsh tui --resume <session-id>`）。
- 推理强度切换快捷键由 `Ctrl+E` 调整为 `Ctrl+T`（输入框与 `/model` 一致），恢复 `Ctrl+E` 跳到行尾的编辑行为。
- 基于功能分支合并提交 `20bd5f5dca`（功能提交 `53b2205a01`）构建，保留交互式 `!` / `!!` Bash 模式、`chat` 预置、`/plugin`、`dsh-tui plugin`、启动更新检测、`/sessions`、首次启动设置、`/account` 与 `/team`。

### 0.3.0-rc.1-20261214.2 · 2026-12-14

- 新增交互式 `!` / `!!` Bash 模式：空白 `dsh>` 提示符下按 `!` 进入 `!>`（以完整宿主权限在当前会话工作目录中执行命令、实时流式渲染 `$ <command>` 卡片，并把 `<user-bash-command>` 结果排队注入下一轮 Agent 上下文）；再按 `!` 切换到 `!!>` 本地模式（不加入上下文）。
- 支持空白提示符下按 `Backspace` 逐级退回（`!!>` → `!>` → `dsh>`），按 `Esc` 或 `Ctrl+C` 取消 Bash 编辑或终止正在运行的 Bash 子进程，且不会误伤运行中的 Agent 轮次。
- Bash 模式下屏蔽以 `/` 开头路径的斜杠命令补全并保留 `@` 工作区文件补全，`--resume` / `/resume` 回放自动还原为 `UserBashBlock`。
- 基于功能分支提交 `b955ece960` 构建，包含 `0.3.0-rc.1-20261214.1` 全部能力。

### 0.3.0-rc.1-20261214.1 · 2026-12-14

- 同步上游 `deepseek-harness` master 至 `bb6cdc38`（`dsh-v0.3.0-rc.1`）。
- 修复启动告警 `cordis-inspect-providers (@deepseek-ai/dsh-tool-cordis/host): failed to import`：移除已退役的 Host 行并改为按 `id` 覆盖 `dsh-base` 的 `agent-preset-registry`。
- 新增第五个内置预置组合 `chat`（支持 `--preset chat` 与 `/preset chat`），并与 Web profile 全部 5 个预置声明保持逐字一致。
- 迁移 Session 历史与投影读取至 `getProjections`、`getProjectionsFromCache` 与 `ReadonlySessionData.readEvents()`，并适配 `@earendil-works/pi-tui` 1.9.0。
- 保留 `/plugin`、`dsh-tui plugin`、Shift+Tab 权限循环、Ctrl+E 推理强度、启动更新检测、`/sessions`、首次启动设置、`/account` 与 `/team`。

### 0.2.3-alpha.3-20261204.1 · 2026-12-04

- 同步上游 `deepseek-harness` master 至 `841f76d3`（`0.2.3-alpha.3`）。
- 工具改名：`tool-document` 行提供 `document_render`、`document_convert` 与
  `document_recalculate`；旧 Session 记录的 `office_*` 名称仍可激活这些工具。
- 内置预置组合默认在 `edit` 旁提供 `apply_patch`；预置声明与 Web profile 保持逐字一致。
- 工具执行器改为根工具注册表（`tool-registry-native`、`tool-registry-ptc`），
  PTC 默认使用 scoped REPL。
- 可选 SQLite Session 存储改为事件逐行存储，并支持归档空闲 Session 与按需压缩。
- 保留 `/plugin`、`dsh-tui plugin`、Shift+Tab 权限循环、Ctrl+E 推理强度、
  启动更新检测、`/sessions`、首次启动设置与 `/account`。

### 0.2.2-rc.4-20261118.5 · 2026-11-18

- 新增 `/plugin`：Session tab 管理当前会话挂载的插件组件，Global tab 管理 profile 组合包。
- 支持 `/plugin add|remove|enable|disable`；需要重启的变更会明确提示。
- 从 `/config` 移除重复的 Experimental capabilities 分区；可选组合包改由 `/plugin` 管理。
- 保留 `dsh-tui plugin`、Shift+Tab 权限循环、Ctrl+E 推理强度与启动更新检测。

### 0.2.2-rc.4-20261118.4 · 2026-11-18
 · 2026-11-18

- Shift+Tab 现在循环权限模式，并通过与 `/permission` 相同的权限服务应用。
- 推理强度切换移至 Ctrl+E，编辑器和模型选择器保持一致。
- 保留 `dsh-tui plugin`、`/sessions` 修复、启动更新检测与 `/update`。
- 更新 TUI 帮助、文案与中英文文档。

### 0.2.2-rc.4-20261118.3 · 2026-11-18
 · 2026-11-18

- 预构建 wrapper 支持 `dsh-tui plugin ...`，转发到共享的 profile 插件 CLI。
- 未指定 `--profile` 时默认管理 `tui` profile；显式 profile 原样透传。
- `plugin` 参数原样转发给 pnpm，与 `dsh plugin` 行为一致；需要 PATH 中有 pnpm。
- 修复单文件运行时中 `/sessions` 恢复 Session 的问题。
- 保留启动更新检查、`/update`、首次启动设置与 `/account`。

### 0.2.2-rc.4-20261118.2 · 2026-11-18
 · 2026-11-18

- 预构建 Homebrew 与 GitHub 安装会在启动时后台检查最新 Release。
- 根据安装渠道提示 `brew upgrade dsh-tui` 或一键安装脚本。
- 新增 `/update`，显示新版本 release notes 与对应升级命令。
- 预构建归档加入 `release.json` 版本标记；源码和无法识别版本的安装跳过检查。
- 设置 `DSH_TUI_UPDATE_CHECK=0` 可关闭检查。
- 修复单文件运行时中 `/sessions` 恢复 Session 时把 SEA bootstrap 路径当成 profile 名的问题。
- 保留首次启动设置、`/account`、Session 切换与 Agent Teams 集成。

### 0.2.2-rc.4-20261118.1 · 2026-11-18
 · 2026-11-18

- 同步上游 `deepseek-harness` master 至 `ca33fd68`（`0.2.2-rc.4`）。
- 适配账号包目录迁移、`0.2.2-rc.4` 清单、插件入口导出规则和 empty-catch 策略。
- 过滤模型列表成功刷新的例行 stderr 日志；失败和警告仍显示。
- 保留首次启动设置、`/account`、Session 切换与 Agent Teams 集成。
- 基于功能分支合并提交 `a5fd06a4` 重新构建预构建归档。

### 0.2.2-rc.1-20261111.1 · 2026-11-11
 · 2026-11-11

- 同步上游 `deepseek-harness` master 至 `fcc0ad46`（`v0.2.2-rc.1` release 合并，vendored Cordis 4.1.0，重新生成 catalogs 与文档图表）。
- 跟随上游 Agent Teams 重构：Team 模式改为 base 组合提供的按根会话保存开关，退役实验性组合包，teammate 即普通 subagent。
- 终端 Team 界面提升为 `@deepseek-ai/dsh-tui-agent-team`，由 TUI 组合包挂载；`/team` 面板成员列表改为从根会话的 subagent 树派生，任务板保持只读。
- 在 TUI `/config` → 模型与推理强度 新增 **Use Agent Teams** 开关，带与 native 面板一致的关闭确认。
- 保留首次启动设置（账号登录、API Key、模型选择、`/login`）与 `/account` 账号/额度 dock。
- 基于功能分支合并提交 `68c28639` 重新构建预构建归档。

### 0.2.2-alpha.2-20261101.1 · 2026-11-01

- 同步上游 `deepseek-harness` master 至 `ce7073d5`。
- 合并 vendored Cordis rescope 更新，并重新生成 catalogs 与文档图表。
- 重新同步 TUI presets 与更新后的 Web profile 声明。
- 保留终端首次启动设置与 `/account` 账号/额度 dock。
- 基于功能分支合并提交 `24336e9b` 重新构建预构建归档。

### 0.2.2-alpha.2-20261028.3 · 2026-10-28

- 新增 `/account`：显示账号身份、充值余额、赠送余额、用量与充值链接。
- 支持刷新、重新登录和带确认的退出登录。
- 账号资料与余额查询独立降级，并提供原地重试。
- 账号查询增加 15 秒超时和可操作错误文案。
- 账号 dock 显示浏览器登录等待状态，Esc 可取消登录。
- 完善账号中英文文案。
- 基于功能分支提交 `52a07954` 重新构建预构建归档。

### 0.2.2-alpha.2-20261028.2 · 2026-10-28

- 增加终端首次启动设置：可用 DeepSeek 账号登录、API Key，或暂时跳过。
- 账号登录通过系统浏览器完成，并仅在登录期间启动 loopback OAuth 回调。
- API Key 经掩码输入并写入受管理凭据库，不写入 profile patch。
- 登录后自动选择 DeepSeek 账号或官方 API 模型路由，并将其保存为默认模型。
- 新增 `/login`，可在之后重新打开设置；已有可用模型路由时不会显示设置。
- 基于功能分支提交 `0aaf55e2` 重新构建预构建归档。

### 0.2.2-alpha.2-20261028 · 2026-10-28

- 同步上游 `deepseek-harness` master 至 `f3803c96`（`0.2.2-alpha.2`）。
- 基于功能分支 `feat/tui-interaction-upgrade` 的合并提交
  `56328446` 重新构建预构建归档。
- 更新 macOS arm64/x86_64、Linux x86_64/arm64 预构建归档及 SHA256。
- 保持 `dsh-tui` 命令名；不安装或覆盖 Desktop 的 `dsh` 命令。
- 继续使用共享 `~/.dsh` home 和独立的 `~/.dsh/profiles/tui` profile。

### 0.2.1-rc.3 · 2026-10-27

- 首次发布预构建 `dsh-tui`。
- 基于功能分支提交 `9c6ac6b8` 构建。
- 提供 macOS arm64/x86_64、Linux x86_64/arm64 归档和一键安装脚本。

---

## English

### 0.4.0-alpha.1-20261224.2 · 2026-12-24

- feat(tui): split terminal features into plugins and share lifecycle (`0bc90ad257`)
- chore(tui): require pi-tui 1.11.0 (`8e6621a7ce`)
- Automatically built and updated four-platform prebuilt archives from commit `0bc90ad257` (upstream version `0.4.0-alpha.1`).
### 0.4.0-alpha.1-20261224.1 · 2026-12-24

- Merge tag 'dsh-v0.4.0-alpha.1' into feat/tui-interaction-upgrade (`237d3536ec`)
- Automatically built and updated four-platform prebuilt archives from commit `237d3536ec` (upstream version `0.4.0-alpha.1`).
### 0.3.0-rc.4-20261222.3 · 2026-12-22

- feat(tui): align file paste with Antigravity (`23bfd6743e`)
- Automatically built and updated four-platform prebuilt archives from commit `23bfd6743e` (upstream version `0.3.0-rc.4`).
### 0.3.0-rc.4-20261222.2 · 2026-12-22

- feat(tui): hint Ctrl+O expansion and empty-prompt rewind (`c649eb8907`)
- Automatically built and updated four-platform prebuilt archives from commit `c649eb8907` (upstream version `0.3.0-rc.4`).
### 0.3.0-rc.4-20261222.1 · 2026-12-22

- feat(tui): clear composer draft with double Esc (`ae4fbcdaf8`)
- Automatically built and updated four-platform prebuilt archives from commit `ae4fbcdaf8` (upstream version `0.3.0-rc.4`).
### 0.3.0-rc.4-20261221.2 · 2026-12-21

- fix(plugin-manager): recover from pnpm store changes and failed installs (`0668aec1f1`)
- Automatically built and updated four-platform prebuilt archives from commit `0668aec1f1` (upstream version `0.3.0-rc.4`).
### 0.3.0-rc.4-20261221.1 · 2026-12-21

- feat(tui): align work details, add two-state Ctrl+O, reuse shared runtime (`8db700333f`)
- Automatically built and updated four-platform prebuilt archives from commit `8db700333f` (upstream version `0.3.0-rc.4`).
### 0.3.0-rc.4-20261218.1 · 2026-12-18

- Synced upstream `deepseek-harness` master to `9e7a0955` (`dsh-v0.3.0-rc.4`), removed retired `workflow` and `Ralph` tool references, resynchronized all five shipped TUI preset declarations byte-for-byte with the Web profile, and bumped TUI packages to `0.3.0-rc.4`.
- Added **OSC 7501 (Program Status Protocol, rev 0.4)** terminal status reporting: sends `OSC 7501 ; ?` feature detection on interactive startup and negotiates `states` and `kinds` from the terminal reply without `TERM` sniffing (staying silent on terminals that do not reply).
- Live root and subagent status records: reports root (`app=dsh`) `idle`, `working` (with active tool or turn activity summary and `todo` completion `progress`), `blocked` (`permission`, `question`, and `auth` kinds), `done`, and `error` transitions, plus per-subagent `subagent/...` child records via `dsh-tui-agent-team` (bounded to 63 child records — 64 total including root — with LRU `state=clear` eviction).
- Live toggle, diagnostics, and teardown cleanup: exposes `programStatus` (`auto` / `always` / `off`, default `auto`) in `/config` → Terminal display, reports negotiated protocol status and record counts in `/terminal`, clears non-terminal records with `state=clear` on clean exit while preserving surviving `done` / `error` root records, and writes a surviving `state=error` root record on fatal shutdown.
- Automatically built and updated four-platform prebuilt archives from merge commit `87a64cdb42` (feature commit `02ba47c32e`, upstream version `0.3.0-rc.4`).

### 0.3.0-rc.3-20261217.1 · 2026-12-17

- ci(tui): use git log -n --first-parent in release notes to avoid SIGPIPE on upstream merges (`35d9f9eca2`)
- Merge upstream master d87fa15e into feat/tui-interaction-upgrade (`5ae678aba2`)
- feat(tui): add /new command to start a fresh Session in place (`deb201eb9d`)
- Automatically built and updated four-platform prebuilt archives from commit `35d9f9eca2` (upstream version `0.3.0-rc.3`).
### 0.3.0-rc.2-20261217.1 · 2026-12-17

- feat(tui): overhaul plan mode UX with scrollable review, inline feedback, editor view, and Shift+Tab cycling (`6a1e8a3de0`)
- Automatically built and updated four-platform prebuilt archives from commit `6a1e8a3de0` (upstream version `0.3.0-rc.2`).
### 0.3.0-rc.2-20261215.1 · 2026-12-15

- ci(tui): use clang+lld for macOS cross-addon and avoid help pipe EPIPE (`76a319800b`)
- perf(tui): speed up session resume startup, transcript rendering, and SEA packaging (`7abe6b40d1`)
- feat(tui): add /rewind conversation rewind with Esc Esc shortcut and Linux-hosted macOS release cross-build (`254ba56071`)
- ci(tui): automate multi-platform release and Homebrew tap updates (`1ad100a163`)
- Automatically built and updated four-platform prebuilt archives from commit `76a319800b` (upstream version `0.3.0-rc.2`).
### 0.3.0-rc.2-20261214.1 · 2026-12-14

- Synced upstream `deepseek-harness` master to `5cbf6b8d` (`dsh-v0.3.0-rc.2` and `@earendil-works/pi-ai` 1.10.0) and bumped TUI packages to `0.3.0-rc.2`.
- Added `/btw <question>` ephemeral side-question card above the composer: streams answers and read-only tools (`read`, `grep`, `glob`, `web_search`, `web_fetch`) without interrupting a running Agent turn or writing to Session history; supports bare `/btw` to reopen the latest answer, `Tab` to expand/collapse, `↑/↓` and `PgUp/PgDn` scrolling when expanded, `←/→` history navigation and `Enter` dismiss on an empty composer, and `Esc` / `Ctrl+C` to cancel or dismiss before touching a running turn.
- Silent full-session redraw for `Ctrl+R` (`/reasoning`) and `Ctrl+O` (`/cards`), including `inline` scrollback re-anchoring without appending `Reasoning visibility: ...` or `Tool cards: ...` notices; both controls stay independent, the status footer shows `cards <mode>`, and `/config` → Terminal display shows live localized values.
- `/permission` and `/config` → Permissions persist eligible presets to the profile's `permission.defaultPreset` for new Sessions, while `Shift+Tab` stays current-Session-only and `--resume` preserves each Session's recorded permission.
- Clean exit prints the channel-aware `--resume` command (`dsh-tui --resume <session-id>` for prebuilt installs, `dsh tui --resume <session-id>` from source) after restoring the terminal screen.
- Moved the reasoning-effort shortcut from `Ctrl+E` to `Ctrl+T` in both the composer and `/model` so `Ctrl+E` keeps its standard line-end editing behavior.
- Built from feature merge `20bd5f5dca` (feature commit `53b2205a01`), retaining interactive `!` / `!!` Bash mode, `chat` preset, `/plugin`, `dsh-tui plugin`, startup update checks, `/sessions`, first-run setup, `/account`, and `/team`.

### 0.3.0-rc.1-20261214.2 · 2026-12-14

- Added interactive `!` / `!!` Bash mode: press `!` on an empty `dsh>` prompt to enter `!>` (runs in the Session working directory with full host access, streams into a `$ <command>` card, and queues a `<user-bash-command>` message into Agent context for the next turn); press `!` again for `!!>` local-only mode (excluded from context).
- Press `Backspace` on an empty prompt to step back (`!!>` → `!>` → `dsh>`), or `Esc` / `Ctrl+C` to cancel Bash editing or terminate a running Bash subprocess without interrupting a running Agent turn.
- Suppresses slash-command autocomplete on leading Unix paths in Bash mode while preserving `@` workspace mentions, and replays `<user-bash-command>` envelopes as `UserBashBlock` cards on `--resume` / `/resume`.
- Built from feature commit `b955ece960`, retaining all `0.3.0-rc.1-20261214.1` capabilities.

### 0.3.0-rc.1-20261214.1 · 2026-12-14

- Synced upstream `deepseek-harness` master to `bb6cdc38` (`dsh-v0.3.0-rc.1`).
- Fixed the startup warning `cordis-inspect-providers (@deepseek-ai/dsh-tool-cordis/host): failed to import` by removing the retired Host row and patching `agent-preset-registry` in place over `dsh-base`.
- Added the fifth shipped agent preset `chat` (`--preset chat` and `/preset chat`) and resynced all five preset declarations byte-for-byte with the Web profile.
- Migrated TUI Session history and projection reads to `getProjections`, `getProjectionsFromCache`, and `ReadonlySessionData.readEvents()`, and updated layout components for `@earendil-works/pi-tui` 1.9.0.
- Keeps `/plugin`, `dsh-tui plugin`, Shift+Tab permission cycling, Ctrl+E effort, startup update checks, `/sessions`, first-run setup, `/account`, and `/team`.

### 0.2.3-alpha.3-20261204.1 · 2026-12-04

- Synced upstream `deepseek-harness` master to `841f76d3` (`0.2.3-alpha.3`).
- Office tools are renamed: the `tool-document` row exposes `document_render`,
  `document_convert`, and `document_recalculate`; Sessions recorded with the
  earlier `office_*` names still activate them.
- The shipped presets offer `apply_patch` beside `edit` by default, and the
  shipped preset declarations now match the Web profile byte for byte.
- Tool executors became root tool registries (`tool-registry-native`,
  `tool-registry-ptc`), and PTC runs the scoped REPL by default.
- The opt-in SQLite Session store keeps one row per event, and idle Sessions
  can be archived while the store is compacted on demand.
- Keeps `/plugin`, `dsh-tui plugin`, Shift+Tab permission cycling, Ctrl+E
  effort, startup update checks, `/sessions`, first-run setup, and `/account`.

### 0.2.2-rc.4-20261118.5 · 2026-11-18

- Added `/plugin`: the Session tab manages plugins mounted for the current
  Session; the Global tab manages profile bundles.
- Added `/plugin add|remove|enable|disable`; restart-only changes are reported.
- Removed the duplicate Experimental capabilities section from `/config`;
  optional bundles are managed from `/plugin`.
- Keeps `dsh-tui plugin`, Shift+Tab permission cycling, Ctrl+E effort, and
  startup update checks.

### 0.2.2-rc.4-20261118.4 · 2026-11-18
 · 2026-11-18

- Shift+Tab now cycles the permission mode through the same service as
  `/permission`.
- Reasoning effort moves to Ctrl+E in the composer and model selector.
- Keeps `dsh-tui plugin`, the `/sessions` fix, startup update checks, and
  `/update`.
- Updated TUI help, copy, and bilingual docs.

### 0.2.2-rc.4-20261118.3 · 2026-11-18
 · 2026-11-18

- The prebuilt wrapper now supports `dsh-tui plugin ...`, forwarding to the
  shared profile plugin CLI.
- Without `--profile`, it defaults to the `tui` profile; an explicit profile
  passes through unchanged.
- Plugin arguments are forwarded to pnpm verbatim, matching `dsh plugin`;
  pnpm must be on PATH.
- Fixed `/sessions` resume in the single-file runtime.
- Keeps startup update checks, `/update`, first-run setup, and `/account`.

### 0.2.2-rc.4-20261118.2 · 2026-11-18
 · 2026-11-18

- Prebuilt Homebrew and GitHub installations check the latest Release in the
  background at startup.
- Shows `brew upgrade dsh-tui` or the one-line installer according to the
  install channel.
- Added `/update` with the new release notes and upgrade command.
- Prebuilt archives carry a `release.json` version stamp; source and
  unversioned installs skip the check.
- Set `DSH_TUI_UPDATE_CHECK=0` to disable the check.
- Fixed `/sessions` resume in the single-file runtime where the embedded SEA
  bootstrap path was treated as the profile name.
- Keeps first-run setup, `/account`, session switching, and Agent Teams.

### 0.2.2-rc.4-20261118.1 · 2026-11-18
 · 2026-11-18

- Synced upstream `deepseek-harness` master to `ca33fd68` (`0.2.2-rc.4`).
- Adapted to the moved account packages, `0.2.2-rc.4` manifests, plugin-entry
  export rules, and the empty-catch policy.
- Filtered routine successful model-listing stderr lines; failures and
  warnings remain visible.
- Keeps first-run setup, `/account`, session switching, and the Agent Teams
  integration.
- Rebuilt the prebuilt archives from feature merge `a5fd06a4`.

### 0.2.2-rc.1-20261111.1 · 2026-11-11
 · 2026-11-11

- Synced upstream `deepseek-harness` master to `fcc0ad46` (the `v0.2.2-rc.1`
  release merge, vendored Cordis 4.1.0, regenerated catalogs and graphs).
- Followed the upstream Agent Teams refactor: Team mode is a saved
  per-root-Session switch supplied by the base composition, the experimental
  bundle is retired, and teammates are ordinary subagents.
- Promoted the terminal Agent Teams surface to
  `@deepseek-ai/dsh-tui-agent-team`, mounted by the TUI bundle; the `/team`
  dock derives its member list from the root Session's subagent tree and keeps
  the shared task board read-only.
- Added **Use Agent Teams** to the TUI `/config` Model & effort section with
  the native panel's disable confirmation.
- Keeps first-run terminal setup (account sign-in, API key, model selection,
  `/login`) and the `/account` account/quota dock.
- Rebuilt the prebuilt archives from feature merge `68c28639`.

### 0.2.2-alpha.2-20261101.1 · 2026-11-01

- Synced upstream `deepseek-harness` master to `ce7073d5`.
- Merged the vendored Cordis rescope update and regenerated catalogs and
  documentation graphs.
- Resynchronized TUI presets with the updated Web profile declarations.
- Keeps first-run terminal setup and the `/account` account/quota dock.
- Rebuilt the prebuilt archives from feature merge `24336e9b`.

### 0.2.2-alpha.2-20261028.3 · 2026-10-28

- Added `/account`: signed-in identity, recharge and bonus wallets, usage and
  top-up links.
- Supports refresh, re-login, and confirmed sign-out.
- Profile and wallet failures degrade independently with in-place retry.
- Account queries now have a 15-second deadline and actionable error copy.
- The account dock shows browser sign-in progress and Esc cancellation.
- Completed English and Chinese account copy.
- Rebuilt the prebuilt archives from feature commit `52a07954`.

### 0.2.2-alpha.2-20261028.2 · 2026-10-28

- Added first-run terminal setup: sign in with a DeepSeek account, use an API
  key, or skip for now.
- Account sign-in completes in the system browser and starts a loopback OAuth
  callback only for the duration of the attempt.
- API keys use masked input and the managed credential store, not the profile
  patch.
- After sign-in the terminal selects the DeepSeek account or official API
  model route and persists it as the default.
- Added `/login` to reopen setup later; setup is skipped when a model route is
  already usable.
- Rebuilt the prebuilt archives from feature commit `0aaf55e2`.

### 0.2.2-alpha.2-20261028 · 2026-10-28


- Synced upstream `deepseek-harness` master to `f3803c96`
  (`0.2.2-alpha.2`).
- Rebuilt the prebuilt archives from the feature-branch merge commit
  `56328446` on `feat/tui-interaction-upgrade`.
- Updated the macOS arm64/x86_64 and Linux x86_64/arm64 archives and their
  SHA256 digests.
- Kept the `dsh-tui` command name; the Desktop `dsh` command is neither
  installed nor replaced.
- Continues to use the shared `~/.dsh` home and its own
  `~/.dsh/profiles/tui` profile.

### 0.2.1-rc.3 · 2026-10-27

- First prebuilt `dsh-tui` release.
- Built from feature-branch commit `9c6ac6b8`.
- Included macOS arm64/x86_64 and Linux x86_64/arm64 archives plus a
  one-line installer.
