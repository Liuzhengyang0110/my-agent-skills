# 我的 Agent Skills

个人技能的本地 Git 仓库。首次收录来自本机的 10 份快照。安装脚本为每个技能建立独立目录链接，不替换技能根目录。原有同名目录会保留并报告冲突。建议搭配 GitHub 私有仓库使用。

## 技能索引

| 用途 | 技能 |
|---|---|
| 需求与计划 | [grilling](skills/grilling/SKILL.md)、[engineering-plan-author](skills/engineering-plan-author/SKILL.md) |
| 任务编排 | [task-instruction-orchestrator](skills/task-instruction-orchestrator/SKILL.md)、[learning-driven-execution](skills/learning-driven-execution/SKILL.md) |
| 代码质量 | [review-swarm](skills/review-swarm/SKILL.md)、[code-simplification](skills/code-simplification/SKILL.md) |
| 面试与复盘 | [interview-notes](skills/interview-notes/SKILL.md)、[interview-skills](skills/interview-skills/SKILL.md)、[task-retrospective](skills/task-retrospective/SKILL.md) |
| 图表 | [diagram-design](skills/diagram-design/SKILL.md) |

推荐顺序为 $grilling 澄清需求，$superpowers:writing-plans 拆分计划，$learning-driven-execution 执行一项并复盘。单独复盘可用 $task-retrospective full。选择性安装学习流程时请同时安装两个个人技能。

## 首次安装

先审查来源和脚本。在新设备克隆自己的私有仓库后进入仓库根目录。Windows 使用 PowerShell 和本地 NTFS 目录联接，macOS/Linux 使用 Bash 和目录符号链接。默认沿用本机布局，code-simplification 放在 ~/.agents/skills，其余放在 ~/.codex/skills。使用非默认主目录时通过参数指定两个隐藏目录的共同父目录。

### Windows

~~~powershell
.\scripts\install.ps1 -DryRun
.\scripts\install.ps1
# 或仅安装一组
.\scripts\install.ps1 -Name learning-driven-execution,task-retrospective
# 解除一项链接
.\scripts\install.ps1 -Uninstall -Name grilling
~~~

### macOS 和 Linux

~~~bash
bash scripts/install.sh --dry-run
bash scripts/install.sh
# 或仅安装一组
bash scripts/install.sh learning-driven-execution task-retrospective
bash scripts/install.sh --uninstall grilling
~~~

省略卸载时的技能名会解除本仓库中仍存在的全部匹配链接。脚本只解除指向本仓库相应技能的链接，保留源文件。支持重复安装。冲突时处理其他项目后返回非零值。可用 -HomeDir 或 --home 指定空的测试主目录。安装后打开新会话核对技能列表。

## 已有技能的电脑

先预览。真实文件夹和其他来源的链接都不会被覆盖。确认仓库内容完整后，将希望接管的原件移至技能扫描目录之外备份，再选择性运行安装。例如在当前 Windows 电脑仅迁移 grilling，以下命令需要手动决定是否执行。

~~~powershell
$old = Join-Path $HOME '.codex\skills\grilling'
$backup = Join-Path $HOME 'grilling-before-link'
if (Test-Path -LiteralPath $backup) { throw 'Backup exists' }
Move-Item -LiteralPath $old -Destination $backup -ErrorAction Stop
.\scripts\install.ps1 -Name grilling
Get-Item -LiteralPath $old | Format-List LinkType,Target
~~~

恢复时先解除本仓库链接，确认入口已不存在，再将备份移回。未迁移前，修改原件不会同步到仓库。链接生效后从任一入口编辑都会修改同一份文件，切勿进入链接后删除内容。仓库改名、移动或删除某个技能前先解除对应链接。

## 版本同步

首次发布前审阅 git ls-files 和敏感信息，核对第三方许可。先创建空的 GitHub 私有仓库，再替换下方示例中的 OWNER。未配置 SSH 时改用 HTTPS 地址。

~~~bash
git remote add origin git@github.com:OWNER/my-agent-skills.git
git push -u origin main
~~~

其他设备执行 git clone git@github.com:OWNER/my-agent-skills.git 后进入目录并安装。日常编辑前先 git pull --ff-only，编辑后查看 git diff，按需 git add、git commit 和 git push。其他设备拉取后已有链接生效，新增技能需重新运行安装。链接自身不传输文件。若分支分叉，先检查差异再合并。

## 来源与依赖

- [interview-skills](https://github.com/jennifer88huang/interview-skills) 为本地内容快照，原仓库历史未复制。保留原说明，第三方内容沿用各自许可，公开分发前逐项确认授权。
- Superpowers 通过插件管理安装，供计划、验证等流程使用。另行管理的 [agent-browser](https://github.com/vercel-labs/agent-browser) 和 Paseo 系列未纳入快照。系统技能、插件缓存、凭据和会话不纳入。
- 脚本仅链接技能目录，不安装 Python、外部命令或插件。跨平台可用性取决于每个技能自身的依赖与路径约定。

