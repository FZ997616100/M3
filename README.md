# Lamborghini Terzo Millennio · Model 3

Lamborghini Terzo Millennio。保留灯光、尾翼和尾厢场景，剪刀门保持关闭。

此分支提供一个 Intel Atom / MCU2 版本，当前版本为 `2.4-m3.3-test4`。

在 MCU2-Model-Manager 添加订阅时，输入完整地址 `https://github.com/FZ997616100/M3@6t`。

另见[全部 8 个版本](https://github.com/FZ997616100/M3/tree/main)。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |

适配资源及预览源自[上游快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)，此分支使用合集中的 Model 3 适配资源。订阅目录遵循[上游格式](https://github.com/DooperJ/tesla-apviz-models/blob/main/docs/format.md)。

订阅卡片保留上游预览图。

## 兼容性试用

车身、四轮和灯光沿用 Model 3 原厂节点，剪刀门保持关闭。`test3` 已在 MCU2 Model 3 实车上成功切换，充电画面中的车身和轮圈有泛白现象。

`test4` 对车身使用独立的深灰漆面着色，将上游原版橙色装饰网格接回四个轮圈。在 Godot 3.2.2 GLES2 离线验证中，强光和模拟原厂材质覆盖时仍能显示深灰车身和橙色轮圈。新版的车机颜色待实测。
