# Lantern Vault · 灯塔秘境

[English](README-EN.md) · [玩法](src/World.wang) · [自动通关路线](src/Route.wang) · [美术素材与生成说明](docs/Art.md)

![正侧视实机首帧，手持灯笼的旅人在洞窟中央，右侧高台上有红色守卫](docs/Vault.png)

先往左跳过两道裂隙，找到飞翼。带着它回到起点，再用二段跳登上右边的高台。接近守卫时挥刀，穿过最后的裂隙，点亮灯塔。

**3D 空间，2D 正侧视镜头。** 玩家只需控制左右和跳跃。角色沿 XZ 路线行走，Y 轴决定高度。平台边界、守卫巡逻、斩击和灯光都使用纵深。镜头跟随路线平移，跳跃时能看清脚下的落点。

## 启动

使用 PowerShell 7.7+ 和本机 [Wang](https://github.com/neko233-com/wang) release 编译器。将 [BlackEngine](https://github.com/neko233-com/BlackEngine) 放在本仓同级目录。编译器可放在同级 `wang/target/release`，也可通过 `WANG_EXE` 指定可执行文件的绝对路径。

在本仓根目录执行。首次启动加 `-Prepare`，解析并核验 [wang-gui v0.4.0](window/wang.lock)。后续使用第二条命令。

```powershell
pwsh -NoProfile -File ./run.ps1 -Prepare
pwsh -NoProfile -File ./run.ps1
```

| 操作 | 按键 |
| --- | --- |
| 左右移动 | A / D 或左右方向键 |
| 跳跃 | 空格。拿到飞翼后，在最高点附近再按一次 |
| 斩击 | J |
| 重开 / 退出 | R / Esc |

坠落或触敌会回到起点，飞翼和击败守卫的进度保留到重开。默认窗口期限 600 秒，可加 `-Seconds 1800`。

## 复验

| 命令 | 检查内容 |
| --- | --- |
| `pwsh -NoProfile -File ./run.ps1 -Mode verify` | 工程图、场景、严格检查、VM 和 native 用例、AOT 回放及 PNG 回读，无需 GUI |
| `pwsh -NoProfile -File ./run.ps1 -Mode shots` | 工程检查和 AOT 出图，输出到 `build/shots/` |
| `pwsh -NoProfile -File ./run.ps1 -Mode replay` | 逐 tick 演示通关，结束后自动退出 |
| `pwsh -NoProfile -File ./run.ps1 -Mode smoke` | 对照五种合成刷新间隔，打开原生窗口，读回首尾画面中线 |
| `pwsh -NoProfile -File ./run.ps1 -Mode display` | 前台合成按键、纹理上传、提交计时、硬件像素核对。运行时不要按键 |
| `pwsh -NoProfile -File ./run.ps1 -Mode draw-time` | 每四个 tick 绘制一次，统计 83 帧软件绘制耗时 |

窗口命令需要 OpenGL 桌面，首次使用均可加 `-Prepare`。依赖核验失败时，核对 [清单](window/wang.toml) 和 [锁文件](window/wang.lock)，在干净的项目目录重新准备，勿手改锁定提交。

### macOS 验证记录

Apple M4 上 7 项玩法和 2 项画面合成测试均通过 VM、native。AOT 和窗口都在第 332 tick 零死亡通关，状态哈希 `1649373006`。BlackEngine 固定步进器在合成 30、60、120、144、240 Hz 下均得到轨迹 `478797278`。原生回放 332 帧，快速检查 42 帧并核对 GPU 中线。Windows、Linux 和实体键盘手动通关未验证。

| tick | 1280×720 画面 | RGBA CRC32 |
| --- | --- | --- |
| 0 | Start.png | 3614970951 |
| 108 | Wing.png | 485418010 |
| 256 | Leap.png | 3026985748 |
| 269 | Strike.png | 108332642 |
| 332 | Beacon.png | 2081245703 |

同一输入路线按每四步一次取样。初版逐帧绘制地形共 2492 ms，改用 RGBA8 和缓存后 1111 ms，加上预先索引的扫描行后 770 ms，复测 785 ms。期间还调整了中转台宽度、阴影和 HUD。扫描行索引前后五张图校验值相同。

1280×720 纹理提交测试预热 6 帧，每轮采样 30 帧。RGB 列表双像素写入三轮均值的中位数为 7.43 ms，改用 RGBA8 和 SIMD 四像素读取后为 4.02 ms。提交计时只含 CPU 暂存、上传和绘制提交，排除画面生成、交换与回读。以上均为分项计时，未测整场帧率。

## 改成自己的关卡

- [Map.wang](src/Map.wang) 用 Q8 表示平台中心、顶面和半宽半深。同步改 [main.scene](assets/main.scene) 中相同 ID 的立方体。顶面等于中心 Y 加一半高度，启动时两份数据必须吻合。
- [World.wang](src/World.wang) 按 60 tick/s 更新。平台允许从下方穿过。调整地图或动作后，复查 [回放](src/Route.wang) 和 [边界测试](tests/World.test.wang)。
- [Render.wang](src/Render.wang) 使用固定朝向的正交镜头。远景按镜头水平位移的 1/4 移动，前景按 8/5 移动。灯笼按三维距离照亮附近岩面。背景天光来自画稿，角色使用透明图集。
- [原生窗口](window/src/main.wang) 使用 [BlackEngine FixedTick](https://github.com/neko233-com/BlackEngine/tree/f7f5921b009b75d4db1f488cc7e2609e14a21ae6) 与 wang-gui。模板只验证一段可回访路线，未包含自由视角、通用 3D 网格渲染、存档或关卡流送。
