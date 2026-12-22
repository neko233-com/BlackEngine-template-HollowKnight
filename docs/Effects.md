# 战斗特效素材

[SpritePilot](https://spritepilot.com/free-game-assets#license) 将这六张像素动画图集按 [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) 发布。原图来自 [Effects](https://spritepilot.com/free-game-assets/effects)、[Combat](https://spritepilot.com/free-game-assets/combat) 和 [Magic](https://spritepilot.com/free-game-assets/magic)。[assets/fx](../assets/fx/) 保留下载时的 PNG 与文件名。

[CombatFx.wang](../src/CombatFx.wang) 读取单行图集。第 i 帧从左上角 (32i, 0) 开始，宽高都是 32 像素，i 从 0 开始。表中坐标是各帧左上角的 x，步长均为 32。游戏按 60 Hz 模拟计数器选帧，原图等比整数放大，保留透明边距。

| 事件与原图 | x 坐标 | 在游戏中的位置和时机 |
| --- | --- | --- |
| [斩中](https://spritepilot.com/free-assets/effects/hit-spark-32px_strip6.png) | 0–160 | 2 倍，中心对准命中点。每 2 tick 一帧，停顿时保留当前帧。挥空不显示。 |
| [受伤](https://spritepilot.com/free-assets/combat/critical-hit-32px_strip8.png) | 0–224 | 2 倍，中心在玩家脚底上方 50 像素，朝面向偏 16 像素。每 2 tick 一帧。 |
| [落地](https://spritepilot.com/free-assets/effects/landing-dust-32px_strip7.png) | 0–192 | 3 倍，底边比脚底低 3 像素。落地后的 10 tick 内播完。 |
| [冲刺](https://spritepilot.com/free-assets/effects/smoke-puff-32px_strip8.png) | 0–224 | 2 倍，在身后留下浅灰烟尘，8 tick 播完。 |
| [二段跳](https://spritepilot.com/free-assets/combat/shockwave-32px_strip8.png) | 0–224 | 3 倍，蓝环留在起跳高度。松开跳跃键提前结束上升时也收起蓝环。 |
| [集中治疗](https://spritepilot.com/free-assets/magic/healing-aura-32px_strip8.png) | 0–224 | 3 倍，绿环从脚下升起。40 tick 蓄力期间逐渐变亮，中断时熄灭。 |

刀光随角色的攻击帧播放。冲刺、二段跳和落地的脚下效果互斥，优先显示冲刺。
