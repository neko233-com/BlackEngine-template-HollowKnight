# Lantern Vault · 灯塔秘境

[English](README-EN.md) · [战斗规则](src/World.wang) · [通关回放](src/Route.wang) · [美术来源与授权](docs/Art.md)

练习一开始，你就站在飞眼的攻击范围内。按 **P** 开始，先用 **J** 砍它一刀。等它俯冲下来，按 **K** 从它身下穿过去，转身再砍。出手太早，按 **B** 就能重来。

![第 269 tick，战斗编辑器记录下第一刀命中的瞬间](docs/Combat.png)

## 打开战斗编辑器

准备 PowerShell 7.7+、支持 OpenGL 的桌面和本机 [Wang](https://github.com/neko233-com/wang) release 编译器。把 [BlackEngine](https://github.com/neko233-com/BlackEngine) 放在本仓同级目录。启动脚本会在 `../wang/target/release/` 找编译器，也可以用 `WANG_EXE` 指定可执行文件的绝对路径。

首次在本仓根目录运行下面的命令。`-Prepare` 会下载并核验 [wang-gui v0.4.0](window/wang.lock)。

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode editor -Prepare
```

以后用 `pwsh -NoProfile -File ./run.ps1 -Mode editor`。想直接玩，把 `-Mode editor` 去掉。默认窗口开 10 分钟，加 `-Seconds 1800` 可延长到半小时。

## 先练下劈

跳到飞眼上方，按 **S + J**。砍中后，角色会弹起来。此时二段跳和空中冲刺都能再用一次，脚不用落地。

![下劈的刀光落在飞眼身上，玩家向上反弹](docs/Rebound.png)

| 按键 | 动作 |
| --- | --- |
| A / D 或左右键 | 移动、转身 |
| 空格 | 轻点小跳，长按跳高。走出台阶后还有 4 tick 可以起跳。拿到飞翼后，在空中再按一次能二段跳 |
| J | 朝面前挥刀。每次命中攒 1 点能量 |
| W + J / S + J | 上挑 / 空中下劈。也可以用上下方向键瞄准 |
| K | 冲刺穿过攻击。持续 8 tick，冷却 30 tick。着地前能用一次空中冲刺 |
| 按住 L | 站定 40 tick，消耗 2 点能量回复 1 点生命。蓝槽每两格够用一次 |
| M / Esc | 开关音效（macOS）/ 退出 |

每秒模拟 60 tick。练习时自带飞翼，死亡后在高台重来。想从头探索，按 **R**。往左跳过两道裂隙取到飞翼，再折返，二段跳登上右侧的高台。击败飞眼，去最右边点亮灯塔。途中死亡，拿到的飞翼还在，已经击败的飞眼也不会复活。

## 改一刀，看看结果

1. 点 **Replay**，等第 269 tick 第一刀命中，按 **P** 暂停。
2. 在下方时间线上点到第 **268** tick。相邻两条大刻度隔一秒。用 **-1 tick** 退一步，用 **N** 前进一步。
3. 点右侧 **Your strike** 旁的 **+**，把伤害从 1 调到 2。按一次 **N**，飞眼应剩 **3 点**生命。按 **T** 可以看判定框，青色表示刀能打到的范围，红色表示碰到会受伤的范围。

时间线保留最近 360 tick，约 6 秒。回退后按 **P** 就能重看。换个动作或改伤害，会从这里改写后面的记录。双方伤害都能在 1 到 5 之间调节，关闭窗口后不保存。点 **Replay** 会恢复默认伤害。

## 本机复验

| 命令 | 检查内容 |
| --- | --- |
| `pwsh -NoProfile -File ./run.ps1 -Mode editor-check` | 校验场景，打开静音编辑器，检查单步、调伤和回退，窗口图和关键帧写入 `build/shots/` |
| `pwsh -NoProfile -File ./run.ps1 -Mode display` | 合成按键、静音 PCM、纹理提交和像素对照。保持窗口在前台，不要按键 |
| `pwsh -NoProfile -File ./run.ps1 -Mode sound-check` | 在 macOS 读取 5 个音效的播放和静音状态 |
| `pwsh -NoProfile -File ./run.ps1 -Mode verify` | 无窗口运行工程检查、VM 和 native 用例、AOT 截图回读 |
| `pwsh -NoProfile -File ./run.ps1 -Mode replay` | 播放完整路线 |

Apple M4 上的编辑器回放在第 434 tick 满血通关，零死亡。合成 30、60、120、144、240 Hz 刷新间隔时，轨迹均为 `2123614261`，最终状态为 `883096865`。

这是模板自带的[战斗编辑器](Editor/Session.wang)。它复用 BlackEngine 的 GameFrames 计算视口。窗口请求 1920×1080，本机实际可用 1920×953。游戏和战斗编辑器入口严格检查通过。[场景校验](Editor/SceneCheck.wang) 已通过 AOT 实跑，上游 Source.wang 仍有 19 项所有权诊断。完整 Windows 桌面编辑器、其他平台、实体键盘手感和音质未验证。

调整关卡时，同时检查 [Q8 平台](src/Map.wang) 和 [编辑器主场景](assets/main.scene)。镜头始终正对侧面，玩家只需按左右键，角色沿 XZ 路线移动，高度由 Y 决定。落脚、挥刀和接触伤害都会检查纵深。
