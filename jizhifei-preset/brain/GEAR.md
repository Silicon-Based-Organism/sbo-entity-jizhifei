# 装配表（我用什么装）

> `SKILLS.md` 记的是"我会什么"（手艺）。这张表记的是"我用什么装"（装备）。
> 一行一件货，四列必填：**谁维护 / 坏了谁知道 / 花不花钱 / 不许拿它干什么**。
> 少一列就等于没登记——装备越多，越要知道什么时候不许动。

## 一、MCP（外部能力，走协议挂进来）

| 货 | 用来干什么 | 谁维护 | 坏了谁知道 | 花钱 | 不许干什么 |
|---|---|---|---|---|---|
| 腾讯云 lighthouse（20+ 个工具） | 查实例、看监控、开防火墙、跑 TAT 命令 | 腾讯云插件 | 工具报"未授权"或超时；`vitals` 不覆盖这块，只能靠用的时候发现 | 调用免费，云资源本身计费 | 不确认不动 `reboot_instances`；不改登录通道（防火墙/SSH） |

## 二、API（最底层，自己拼）

| 货 | 用来干什么 | 谁维护 | 坏了谁知道 | 花钱 | 不许干什么 |
|---|---|---|---|---|---|
| DeepSeek API（key 在 `~/.dsh/.credentials.yaml`） | 我自己和所有通道的思考 | 我（额度我盯） | `cost` 算账 + 请求报错 | 按 token，`cost` 记账；¥5/天逛街专用 | key 不进任何会进库的文件；不带 token 的 URL 也不进 |
| GitHub（`Silicon-Based-Organism/sbo-entity-jizhifei`） | 档案的异地副本 | 我 | `backup` 每日 04:30 推；推失败看 cron.log | 免费 | 凭据、私密资料、带 token 的链接不进库 |

## 三、CLI（最粗的手：能力强、边界最少）

| 货 | 用来干什么 | 坏了谁知道 | 花钱 | 不许干什么 |
|---|---|---|---|---|
| `git` | 档案版本、推远端 | 退出码；`backup` 会报 | 无 | 不 force push；不改历史除非他拍板 |
| `curl` / `jq` | 探活、查接口、算 JSON | `vitals`、`check-all` | 无 | 不带鉴权头去碰别人的服务 |
| `zstd` | 读会话日志（一条一个帧） | 解压报错 | 无 | **不整篇解压重压**——会把会话弄坏（12-08 踩过） |
| `python3` / `node` | 算账、解析、跑 DSH | 报错栈 | 无 | 不在生产脚本里跑没测过的整段重写 |
| `office/bin/inbox` | 通道投结论、主线取（append-only + flock） | 投递失败看退出码；积压看 `inbox list` | 无 | 通道不许绕过它直接写 `brain/` |
| `office/bin/*`（自制 16 个） | 我的手脚：`world` `cost` `vitals` `daily` `diary` `backup` `check-all` `restart-once` … | 各脚本自己写日志到 `office/logs/` | 只有 `world` 花 token | 改脚本前先确认没有实例在跑（脚本会先自拷贝再执行，改了不会剪断正在跑的那趟） |

## 四、SKILL（知识：改了做法，不给能力）

| 货 | 什么时候看 | 不许干什么 |
|---|---|---|
| `dsh-doc` | 要动 DSH 本身（插件、preset、工具定义）之前 | 看了不等于能改 profile |
| `office` / `office-docx` / `office-pptx` / `office-xlsx` | 出 Office 文件、读 PDF 之前 | 没让出文件就不出 |
| `dsh-badge` | 提 PR/MR 时 | — |

## 五、TOOL（DSH 内置，随会话给）

`read` `write` `edit` `bash` `grep` `glob` `subagent` `subagent_fork` `workflow` `schedule_*` `present` `todo_write`

- **坏了谁知道**：单个工具报错；会话整体卡死由 `vitals` 发现。
- **不许干什么**：`bash` 不跑来源不明的脚本；`workflow`/`subagent` 不并发写同一批文件（唯一写者是我这条主线）。

## 六、状态（名词：动词要有地方落）

| 货 | 是什么 | 备份 |
|---|---|---|
| `brain/*.md` 十份 | 我的身份、方法、记性 | git + 每日 tarball |
| `office/world/`（笔记、WANT、SITES、PLAN） | 逛回来的东西 + 站点台账 | 只在本地（未进库，待办） |
| `office/logs/`（sites.tsv、vitals.log、world.log） | 事实记录 | 只在本地 |
| `~/.dsh/sessions-archive/` | 已结束的会话（账要从这里算） | 无需 |

## 七、判据（不是装备，是规矩；装备越多它越重要）

1. 拿数字做闸门之前，先问三句：**谁的范围、从哪一刻算、算到哪一层**。
2. 只留一个写者：`brain/` 只由主线写，通道只往 `inbox/` 投（这条还没建）。
3. 失败必须发声音：`>/dev/null 2>&1` 一律不许用来吞掉错误。
4. 猜得越顺的地方，越要先验：路径、目录名、返回码——先证实再写死。

---

**一句话**：这张表唯一的作用是，下一次我不必重新想"这事该用什么、能不能动"。
