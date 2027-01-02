# Lamborghini Terzo Millennio · Model 3

Lamborghini Terzo Millennio。左右剪刀门随车门状态独立开合。

此分支提供一个 Intel Atom / MCU2 版本，当前版本为 `2.4-m3.3-test16`。

在 MCU2-Model-Manager 添加订阅时，输入完整地址 `https://github.com/FZ997616100/M3@6t`。

另见[全部 8 个版本](https://github.com/FZ997616100/M3/tree/main)。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |

适配资源及预览源自[上游快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)，此分支使用合集中的 Model 3 适配资源。订阅目录遵循[上游格式](https://github.com/DooperJ/tesla-apviz-models/blob/main/docs/format.md)。

订阅中的 72 张环绕图与七种状态图均由当前模型离线渲染。

## 兼容性试用

`test11` 用随视角移动的长条反射表现石墨色漆面的曲面。大灯、日行灯、刹车、左右转向和倒车跟随原厂可视状态。左右剪刀门、后舱和后左侧充电盖沿用原厂动画触发。

`test12` 调整剪刀门开启轨迹，并让左右侧窗随门开合。车门预览取自本版模型。

`test13` 为车漆、玻璃和碳纤维加入一致的棚灯反射，并为原碳纤维编织纹理生成多级纹理。尾翼和支架随舱盖抬起，调整了充电盖全开角度，分开布置尾部示宽灯和倒车灯。前舱保留原厂状态入口，模型没有独立的前盖动画。

`test14` 加强了随观察方向移动的车漆高光，并为大灯、示宽、刹车、倒车和转向增加对应的地面光斑。剪刀门是本模型的动画演绎，兰博基尼公开的 Terzo 展示资料未展示全尺寸展车的开门动作。

`test15` 为石墨车漆分开绘制清漆亮带和柔和的金属底漆反射。玻璃在正视时透出座舱，在斜视时呈现更明显的灯带反射。

`test16` 将智驾底光使用的车身挂点校正到原厂坐标，烘入网格的变换保持车壳的原位置。

Godot 3.2.2 GLES2 与 GLES3 离线检查通过。新版车机效果待实测。
