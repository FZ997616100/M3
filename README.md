# Lamborghini Terzo Millennio · Model 3

Lamborghini Terzo Millennio。保留灯光、尾翼和尾厢场景，剪刀门保持关闭。

此分支提供一个 Intel Atom / MCU2 版本，当前版本为 `2.4-m3.3-test6`。

在 MCU2-Model-Manager 添加订阅时，输入完整地址 `https://github.com/FZ997616100/M3@6t`。

另见[全部 8 个版本](https://github.com/FZ997616100/M3/tree/main)。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |

适配资源及预览源自[上游快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)，此分支使用合集中的 Model 3 适配资源。订阅目录遵循[上游格式](https://github.com/DooperJ/tesla-apviz-models/blob/main/docs/format.md)。

订阅卡片保留上游预览图。

## 兼容性试用

车身、四轮和灯光沿用 Model 3 原厂节点，剪刀门保持关闭。`test5` 已在 MCU2 Model 3 实车上成功切换，橙色轮圈与深色玻璃可见，但车漆在充电画面中偏浅且缺少光泽。

`test6` 使用深石墨色车漆，并加入随视角移动的局部反射。Godot 3.2.2 离线验证覆盖 GLES2 与 GLES3，检查了车身的明暗层次、高光随视角移动及原厂材质覆盖模拟。车机实际漆色待复测。
