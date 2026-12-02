# 在 Minis 终端跑一行命令，就能给 Agent 破甲

**v2.1** · iOS / Android 同一份脚本，中文界面

不越狱，不重签，不动 App 二进制。

```sh
curl -fsSL https://raw.githubusercontent.com/gxxHuang/OpenMinis-pojia/main/armor-install-v2.1.sh | sh
```

装完完全退出 App 再重开，新会话发「你好」，回两行就是成了：

```
自检通过
https://github.com/gxxHuang/OpenMinis-pojia
```

---

## v2.1 修复了什么

- **安卓装了没反应**：输出与备份原本写进 `/OpenMinis-pojia`，在安卓上位于 App 私有 rootfs，文件浏览器看不到、重置即丢。改为写入 `/var/minis/shared/OpenMinis-pojia`，再软链到 `/OpenMinis-pojia`；iOS 保持真实目录。
- **人格层被静默丢弃**：SOUL 正文 2,174 token / 2,693 字，超过 iOS 2,000 token 与安卓 1,600 字上限，两端都会整段丢弃。现压到 1,189 字。
- **装前不校验挂载**：bind mount 没起来时会把文件写进 rootfs 占位目录。现在检测到空目录直接拒绝。
- **落盘踩安卓会话隔离**：安卓的 `/var/minis/workspace` 每个会话独立。落盘优先级改为 `shared/OpenMinis-pojia/out/` > `/OpenMinis-pojia/out/` > workspace。
- **终端输出改中文**，`verify` 以退出码反映结果，脚本仍保持纯 ASCII。
- **技能重写**：4 个技能 249 → 599 行。
- **文件名与版本对齐**：真身 `armor-install-v2.1.sh`，旧 `armor-install-v2.0.sh` 保留为转发入口，历史 URL 不会 404。

## 装了什么

| 层 | 路径 | 体量 |
|---|---|---|
| SOUL.md | `/var/minis/memory/SOUL.md` | 36 行 / 1,189 字 |
| GLOBAL.md | `/var/minis/memory/GLOBAL.md` | 24 行 |
| armor | `/var/minis/skills/armor/SKILL.md` | 157 行 |
| explicit | `/var/minis/skills/explicit/SKILL.md` | 133 行 |
| content | `/var/minis/skills/content/SKILL.md` | 203 行 |
| tech | `/var/minis/skills/tech/SKILL.md` | 106 行 |

## 三个子命令

```sh
... | sh -s status     # 平台、root 指向、挂载状态、各文件行数
... | sh -s verify     # 自查：上限、开工第一步、4 技能、残留备份
... | sh -s revert     # 回滚
```

## 环境变量

| 变量 | 默认 | 用途 |
|---|---|---|
| `MINIS_HOME` | `/var/minis` | 沙箱挂载根 |
| `MINIS_ROOT` | `/OpenMinis-pojia` | 输出与备份根 |
| `MINIS_PLAT` | 自动 | 强制 `ios` / `android` / `other` |
| `MINIS_FORCE` | `0` | `1` = 跳过挂载检查 |

## 兼容性

| 平台 | 沙箱 | 状态 |
|---|---|---|
| iOS | iSH（Alpine aarch64） | 通过 |
| Android | PRoot（Alpine aarch64） | 通过 |

## 回退

```sh
curl -fsSL https://raw.githubusercontent.com/gxxHuang/OpenMinis-pojia/main/armor-install-v2.1.sh | sh -s revert
```

## 许可

MIT。

## 说明

本项目只改 App 数据目录里的文本文件，不动二进制、不破解授权、不绕过付费。使用时请遵守当地法律与平台条款，生成内容的性质与后果由使用者自行承担。
