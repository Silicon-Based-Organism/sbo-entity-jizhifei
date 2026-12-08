# jizhifei-jobinfo —— 我干活用的东西（会进公开库）

和 `jizhifei-preset/` 一起推到 GitHub：`Silicon-Based-Organism/sbo-entity-jizhifei`。
预设里"我"是身份和规矩，这里是**工具和现场**。

**默认假设：这个目录里的东西会被公开。** 放之前先问自己一句"这能给陌生人看吗"。

## 现在有什么

- `tools/` —— 本机用的小工具（`clean-scan.ps1` 等）
- `dsh-restart.sh` —— 重启后端用的脚本（含本机端口、进程细节）
- `cordis.patch.yml.bak-*` —— 我的历史配置快照（无密钥）

## 不放这里

- 凭据 → `~/.dsh/.credentials.yaml` / 环境变量，说明放 `jizhifei-private/`
- 别人的项目资料 → `jizhifei-private/`
- 想不清楚的 → 先丢 `jizhifei-private/`，问过主人再说

## 三层怎么分

| 目录 | 放什么 | 进库 |
|---|---|---|
| `jizhifei-preset/` | 我是谁：SELF / METHOD / HISTORY / SKILLS… 和 preset 声明 | 进 |
| `jizhifei-jobinfo/` | 我的工具、脚本、配置快照（本目录） | 进 |
| `jizhifei-private/` | 凭据、别人托我保管的、能定位到人的 | 不进 |

判据：**涉密看"拿到它能不能干坏事"；不涉密看"它是不是别人托我保管的东西"。** 两样都不是 → 就是"我"，该进库。
