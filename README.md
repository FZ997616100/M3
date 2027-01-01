# Tesla Model 3 自车模型合集 · Intel Atom / MCU2

本仓库收录 6 款 AP 可视化自车模型，共 8 个可独立选择的版本，供 [MCU2-Model-Manager](https://github.com/DooperJ/MCU2-Model-Manager) 订阅。感谢原模型创作者和上游适配者的工作。

## 订阅

在 MCU2-Model-Manager 添加 `https://github.com/FZ997616100/MCU2_Model3_Six`。一个源收录全部 8 个版本。管理器下载任一版本时会先取整个仓库归档，再从中提取选中的模型。

## 模型署名与来源

| 模型（点击查看来源） | 原作者或上游标注的来源 | 模型许可 |
| --- | --- | --- |
| [Custom Porsche 911 GT3 RS](https://sketchfab.com/3d-models/custom-porsche-911-gt3-rs-864334d94a6b4e1dbb6f3cf93af5d768) | [TEJAZ_GTR](https://sketchfab.com/TEJAZ_GTR) | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| [Dirt 2 · Dallenbach Special](https://sketchfab.com/3d-models/dirt-2-dallenbach-special-c2182f2dba004d3a98233c2fba833584) | [VuckyZ](https://sketchfab.com/VuckyZ123) | [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) |
| [Porsche 911 · v0.5](https://cars.gao-fei.com/) | GAOFEI 911（上游署名） | 未核实再分发许可 |
| [Ferrari SF90 XX · v0.4](https://cars.gao-fei.com/) | GAOFEI SF90 XX（上游署名） | 未核实再分发许可 |
| [2020 Aston Martin Vantage GTE](https://sketchfab.com/3d-models/2020-aston-martin-vantage-gte-76701626966347b5ac768fafe7d2602b) | [Ddiaz Design](https://sketchfab.com/ddiaz-design) | [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) |
| [Lamborghini Terzo Millennio](https://sketchfab.com/3d-models/free-lamborghini-terzo-millennio-7ad3dffa9d344c3c978eafcc220cb709) | [SDC PERFORMANCE™](https://sketchfab.com/3Duae) | [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) |
| [Porsche 911 · v0.14 全精度测试版](https://cars.gao-fei.com/) | GAOFEI 911（上游署名） | 未核实再分发许可 |
| [Ferrari SF90 XX · v0.11](https://cars.gao-fei.com/) | GAOFEI SF90 XX（上游署名） | 未核实再分发许可 |

原六个版本的老款 Model Y 适配及预览图均来自 [daaaxie758-sys/tesla-apviz-models](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/0c60b968f5c57cd2801c3e9b80c02f8006871015)。订阅格式参考 [DooperJ/tesla-apviz-models](https://github.com/DooperJ/tesla-apviz-models)。

四款 Sketchfab 模型的原始署名和许可说明保留在各自模型目录的 `LICENSE-model.txt` 中。Dallenbach Special 和 Aston Martin Vantage GTE 的适配版本继续按 CC BY-NC-SA 4.0 共享。两款 GAOFEI 模型按上游清单标注来源，不代表已取得再分发授权。

两个新版来自 [daaaxie758-sys 的新版快照](https://github.com/daaaxie758-sys/tesla-apviz-models/tree/064bdc7219b24a0338e46865fc594fd8dab95744)。新旧版使用独立 ID，可分别选择。911 v0.14 为全精度性能测试版，Atom 车机流畅度尚未验证。

## 适配状态

这一版恢复了 GT3 RS 的材质贴图，修正了 911 的重复轮组和轮毂选择、两版 SF90 的前门动画、Aston 的刹车灯和转向灯、Terzo 的倒车灯，并为 SF90 v0.11 接入现有的大灯发光面。两个新版已清理无引用的预览导入缓存。

911 v0.14 的门窗与车身使用整合网格，保持静态。SF90 v0.11 的自定义联动覆盖大灯，其余灯光沿用现有场景。已使用 Godot 3.6.2 做资源和联动隔离测试。基包哈希来自上游，原厂包兼容性、实车渲染和性能待验证。预览图来自上游版本。

## 二次适配与版权声明

本仓库仅在上游版本基础上进行 **Model 3 二次适配和合集整理**，不主张原始模型、贴图或预览图的著作权。相关权利归各自权利人所有。

**如有侵权，请通过本仓库的 GitHub Issues 联系我，注明涉及的模型与相关权属信息，我会核实并及时删除。**
