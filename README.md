# Lantern Vault · 灯塔秘境

[English](README-EN.md) · [玩法代码](src/World.wang) · [自动通关路线](src/Route.wang)

一座浮空遗迹，五块石台。你从中央出发，先往纵深探索，拿到飞翼后回到原地。此时东边原本跳不上去的高台，已经有路可走。

![灯塔秘境的起点、飞翼、守卫和封印灯塔](docs/Vault.png)

`BlackEngine-template-HollowKnight` 是一份原创的类银河恶魔城玩法模板。固定斜俯视镜头下，X、Z 控制平面移动，Y 控制跳跃。平台按三维位置检测落点，角色使用像素画。所有画面均由 Wang 生成。

## 启动

使用 PowerShell 7.7+ 和本机 [Wang](https://github.com/neko233-com/wang) release 编译器。让本项目和 [BlackEngine](https://github.com/neko233-com/BlackEngine) 位于同一父目录。编译器可放在同级 `wang/target/release`，也可通过 `WANG_EXE` 指定可执行文件的绝对路径。

在本仓根目录执行。首次启动加 `-Prepare`，在本地缓存解析并核验 [wang-gui v0.4.0](window/wang.lock)。后续直接运行第二条命令。

```powershell
pwsh -NoProfile -File ./run.ps1 -Prepare
pwsh -NoProfile -File ./run.ps1
```

按 **WASD** 或方向键移动，**空格**跳跃，**J** 环斩，**R** 重开，**Esc** 退出。默认窗口期限 600 秒，可加 `-Seconds 1800`。

1. 按 W 向远处跳到中转台，向左跳到发光的飞翼上。落到中心附近即可获得二段跳。
2. 原路返回起点。向右起跳，在最高点附近松开再按一次空格，登上守卫高台。空中金色投影圈标示脚下有可落地的平台。
3. 接近红色守卫时按 J，击破封印后向右跳到最后的灯塔。坠落或触敌会回到起点，已获得的能力和已击败的守卫会保留到重开。

## 复验

| 命令 | 检查内容 |
| --- | --- |
| `pwsh -NoProfile -File ./run.ps1 -Mode verify` | 工程图、场景、Wang 严格检查、VM 和 native 用例、AOT 通关及 PNG 回读，无需 GUI |
| `pwsh -NoProfile -File ./run.ps1 -Mode shots` | 只跑工程检查和 AOT 出图，输出到 `build/shots/` |
| `pwsh -NoProfile -File ./run.ps1 -Mode replay` | 逐 tick 播放通关路线，结束后自动退出 |
| `pwsh -NoProfile -File ./run.ps1 -Mode smoke` | 对照五种合成刷新间隔，打开原生窗口，读回首尾画面中线 |

窗口命令首次使用均可加 `-Prepare`。若本地依赖与锁不一致，核对 [清单](window/wang.toml) 和 [锁文件](window/wang.lock)，在干净的项目目录重新准备，勿手改锁定提交。窗口需要 OpenGL 桌面。

### macOS 实测

Apple M4 上 7 项 VM 与 7 项 native 测试通过。AOT 和窗口都在第 332 tick 零死亡通关，状态哈希 `832528891`。BlackEngine 固定步进器在合成 30、60、120、144、240 Hz 下均得到轨迹 `2008721995`。原生窗口回放 332 帧，快速检查 42 帧并读回 GPU 中线。合成刷新间隔只用于验证时钟，未测实际帧率。Windows、Linux 和实体键盘手动通关未验证。

| tick | 关键帧 | RGBA CRC32 |
| --- | --- | --- |
| 0 | Start.png | 1812867507 |
| 108 | Wing.png | 2903121621 |
| 256 | Leap.png | 2605773838 |
| 269 | Strike.png | 2263714645 |
| 332 | Beacon.png | 3138371611 |

## 改成自己的关卡

- [Map.wang](src/Map.wang) 用 Q8 表示平台中心、顶面和半径范围。同步编辑 [main.scene](assets/main.scene) 中相同 ID 的立方体。顶面等于中心 Y 加一半高度，启动时两份数据必须吻合。
- [World.wang](src/World.wang) 每步接收方向和按键边沿，固定 60 tick/s。平台允许从下方穿过。改跳跃、移动速度或地图后，复查 [回放](src/Route.wang) 和 [边界测试](tests/World.test.wang)。
- [Render.wang](src/Render.wang) 在 640×360 缓冲上合成背景、平台和角色。[原生窗口](window/src/main.wang) 使用 BlackEngine FixedTick 和 wang-gui 显示同一缓冲。可对照[公开引擎版本](https://github.com/neko233-com/BlackEngine/tree/f7f5921b009b75d4db1f488cc7e2609e14a21ae6)。
- 本例只验证一段可回访路线，采用固定镜头、单向平台和局内进度。未包含存档、关卡流送或自由视角网格渲染。
