# Lamborghini Terzo Millennio · Model 3

Lamborghini Terzo Millennio。保留灯光、尾翼和尾厢场景，剪刀门保持关闭。

此分支提供一个 Intel Atom / MCU2 版本，当前版本为 `2.4-m3.3-test2`。

在 MCU2-Model-Manager 添加订阅时，输入完整地址 `https://github.com/FZ997616100/M3@6t`。

另见[全部 8 个版本](https://github.com/FZ997616100/M3/tree/main)。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |

适配资源及预览源自[上游快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)，此分支使用合集中的 Model 3 适配资源。订阅目录遵循[上游格式](https://github.com/DooperJ/tesla-apviz-models/blob/main/docs/format.md)。

预览图来自上游。原厂包兼容性、实车渲染和性能待验证。

## 兼容性试用

该分支把原有车身和四轮接到 Model 3 的原厂节点，恢复原厂地面并移除全视口灯光覆盖。已在官方 Godot 3.2.2 GLES2 中以占位原厂依赖完成整车出帧验证。原厂包实装和车机切换仍待验证。

左右前门由原厂前门动画播放器驱动。基于 Terzo 门缝设置铰链，保留原始闭合位置。仅改变模型显示。
