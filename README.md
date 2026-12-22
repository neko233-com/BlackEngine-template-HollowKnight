# Lantern Vault · 灯塔秘境

[English](README-EN.md) · [近战规则](src/World.wang) · [输入回放](src/Route.wang) · [美术来源](docs/Art.md)

![战斗编辑器在第 269 tick 记录第一次命中](docs/Combat.png)

在守卫面前按 **J** 挥刀。红光预警后，等它俯冲时按 **K** 穿过攻击，再转身反击。跳到守卫上方按 **S + J**，下劈命中会把你弹回空中，也会恢复二段跳和空中冲刺。

游戏采用 3D 空间和 2D 正侧视镜头。左右输入沿 XZ 路线移动，Y 轴决定高度。落地、斩击和接触都检查纵深。

## 在本机练习

准备 PowerShell 7.7+、本机 [Wang](https://github.com/neko233-com/wang) release 编译器和同级 [BlackEngine](https://github.com/neko233-com/BlackEngine) 仓库。编译器放在同级 `wang/target/release` 或用 `WANG_EXE` 指定绝对路径。窗口需要 OpenGL 桌面。

在本仓根目录运行。首次加 `-Prepare` 解析并核验锁定的 [wang-gui v0.4.0](window/wang.lock)。后续可直接运行第二条。

```powershell
pwsh -NoProfile -File ./run.ps1 -Mode editor -Prepare
pwsh -NoProfile -File ./run.ps1 -Mode editor
```

进入时已停在守卫面前，按 **P** 开始。**B** 重新练习，**R** 从起点探索，**Replay** 演示完整路线。也可以直接运行 `pwsh -NoProfile -File ./run.ps1` 游玩。

| 按键 | 动作 |
| --- | --- |
| A / D 或左右键 | 移动和转向 |
| 空格 | 轻点小跳，长按完整跳。走出台阶后仍有 4 tick 起跳容错。拿到飞翼后可空中再跳 |
| J | 朝面前挥刀 |
| W + J / 空中 S + J | 上挑 / 下劈。上下方向键也可瞄准 |
| K | 冲刺 8 tick，冷却 30 tick，空中一次 |
| 按住 L | 站定集中 40 tick，消耗 2 点能量恢复 1 点生命。每次命中获得 1 点能量 |
| M / Esc | 切换音效 / 退出 |

守卫有 5 点生命。全程模式先跳过左侧的两道裂隙收集飞翼，再返回中央，二段跳登上东边高台。战胜守卫后前往灯塔。死亡保留飞翼和击败守卫的进度。练习模式死亡会在高台重置遭遇。

![空中下劈命中后反弹](docs/Rebound.png)

## 拆解一次命中

1. 点击 **Replay**。到首次命中后按 **P** 暂停，点击底部时间线回到第 268 tick。可用 **-1** 回退，**N** 前进一步。
2. 按 **T** 看判定。白色十字是脚底锚点，青色是可击中的范围，红色是守卫接触范围。暗色虚线表示当前无效。点击 **0.25x** 可以慢放。
3. 在右侧 **Your strike** 把伤害从 1 改为 2，按 **N**。守卫剩下 3 点生命。伤害可调范围为 1 到 5，只在本次会话生效。
4. 时间线保留最近 360 tick。不改输入就沿原记录播放；改变动作或伤害会从该处开始新分支。**Replay** 恢复基准伤害。

[项目战斗编辑器](Editor/Session.wang) 使用 BlackEngine 编辑器的 GameFrames 计算视口，使用同一个玩法和渲染入口。它独立运行，不要求安装完整的 Windows 桌面编辑器。游戏默认运行期限 600 秒，按需加 `-Seconds 1800`。

## 本机验证

| 命令 | 用途 |
| --- | --- |
| `pwsh -NoProfile -File ./run.ps1 -Mode editor-check` | 用 BlackEngine 编辑器 Source 校验场景，打开静音编辑器，检查时序、调伤和分支，保存窗口及关键帧至 `build/shots/` |
| `pwsh -NoProfile -File ./run.ps1 -Mode display` | 合成按键、静音 PCM、纹理提交和像素对照。保持窗口在前台，不要按键 |
| `pwsh -NoProfile -File ./run.ps1 -Mode sound-check` | macOS 有声检查，读取 5 个合成音效的播放及静音状态 |
| `pwsh -NoProfile -File ./run.ps1 -Mode verify` | 无窗口工程检查、玩法与会话测试、AOT 图片回读 |
| `pwsh -NoProfile -File ./run.ps1 -Mode replay` | 只播放完整路线 |

macOS Apple M4 实测。第 269 tick 首击，第 285 tick 冲刺，第 305 tick 回身斩，第 327 tick 上挑，第 350 和 387 tick 下劈。第 434 tick 满血、零死亡点亮灯塔。合成 30、60、120、144、240 Hz 间隔下的轨迹均为 `2123614261`，最终状态为 `883096865`。

编辑器以 1920×1080 请求创建，桌面实际给出 1920×953。应用入口严格检查通过。独立的 [场景校验](Editor/SceneCheck.wang) 使用 AOT 执行，当前上游 Source.wang 仍有 19 项严格所有权诊断。完整桌面编辑器、实体键盘主观手感、音质和其他平台未验证。

改地图时同步维护 [定点平台](src/Map.wang) 与 [编辑器主场景](assets/main.scene)。实现细节见[战斗设计](openspec/changes/lantern-combat-editor/design.md)。
