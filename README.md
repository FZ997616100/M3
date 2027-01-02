# Lamborghini Terzo Millennio · Model 3

Lamborghini Terzo Millennio。保留灯光、尾翼和尾厢场景，剪刀门保持关闭。

此分支提供一个 Intel Atom / MCU2 版本，当前版本为 `2.4-m3.3-test9`。

在 MCU2-Model-Manager 添加订阅时，输入完整地址 `https://github.com/FZ997616100/M3@6t`。

另见[全部 8 个版本](https://github.com/FZ997616100/M3/tree/main)。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |

适配资源及预览源自[上游快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)，此分支使用合集中的 Model 3 适配资源。订阅目录遵循[上游格式](https://github.com/DooperJ/tesla-apviz-models/blob/main/docs/format.md)。

订阅卡片保留上游预览图。

## 兼容性试用

车身、四轮和灯光沿用 Model 3 原厂节点，剪刀门保持关闭。实车已确认 `test8` 可见座舱，车身金属反光仍与上游预览有差距。

`test9` 单独替换车壳的石墨色金属漆。用三个上游环绕机位校准反射，再用留出的侧视机位检查。Godot 3.2.2 GLES2 与 GLES3 均完成离线渲染检查。新版的车机画面待实测。
