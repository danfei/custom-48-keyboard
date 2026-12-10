# Custom-48 Compact STM32 Mechanical Keyboard

一款 **极限窄边框、14.00u 齐边矩形、集成 Alps 五向摇杆鼠标** 的 48 键客制化机械键盘（`STM32F072CBT6` + QMK 固件，已完成实板打样、焊接、烧录与全键/摇杆实测）。

![Keycap Assembly Overview](production/keycap_assembly_top.png)

---

## 核心特性

- **极限窄边框全对称尺寸**：PCB 仅 **`267.0 × 76.6 mm`**（2 层 FR-4，1.6 mm），左右边距严格对称 `0.44 mm`，上下边距严格对称 `0.725 mm`（零“额头”留边）。
- **48 键紧凑布局（47 颗 MX 热插拔轴 + 1 颗 Alps SKRHABE010 五向摇杆）**：
  - 4 行标准 `19.05 mm` 轴距，含独立倒 T 方向键（`Up/Down` 中心精确垂直对齐 `12.00u`）与分裂空格（`2.25u + 2.75u`）；
  - 4 颗 2u PCB 螺丝卫星轴（`Enter`/`LShift` 钢丝朝南，底部 `SpaceL`/`SpaceR` 钢丝朝北防底边崩边）；
  - 摇杆默认层控制 **鼠标光标移动 + 中按左键**，配合旁边 `RClk`（右键），`Fn` 层切换为 **四向滚轮 + 中键**。
- **免晶振单芯片主控 (`STM32F072CBT6`)**：
  - LQFP-48 背面轴间贴装，内置 48 MHz `HSI48 + CRS` USB-FS 时钟恢复（无需外置晶振），出厂自带系统 ROM USB-DFU，无需 ST-Link 即可 Type-C 直刷固件；
  - 配备 `USBLC6-2SC6` USB ESD 防护与 `AP2112K-3.3` LDO，5×13 `ROW2COL` 全键无冲（NKRO）二极管矩阵；
  - 左上 `Esc–Q` 自然空隙顶边布置 `TYPE-C-31-M-12`（含 4 处 `G85` 椭圆槽孔）。
- **全套开源交付**：便携式 KiCad 10 工程（ERC 0 / DRC 0 / 0 未连接）、嘉立创可直接下单的 Gerber / BOM / CPL / 钢网、QMK 源码与已编译固件（`.bin` / `.hex`）、1:1 键盘定位板与矮款摇杆帽 3D/CAD 模型。

---

## 预览图

### 正反面 PCB 3D 渲染
| 正面（Top） | 背面（Bottom） |
|---|---|
| ![PCB Top](production/preview_top.png) | ![PCB Bottom](production/preview_bottom.png) |

### 关键区域键帽透视与间隙核验
![Keycap Assembly Closeup](production/keycap_assembly_closeup.png)

### 1:1 键盘定位板 & U2 矮款人体工学摇杆帽
![Mechanical Models Preview](production/models/mech_models_preview.png)

---

## 目录结构

```text
.
├── DESIGN_SPEC.md                         # 完整硬件与机械设计规格书
├── KiCad/                                 # KiCad 10 工程（自带便携本地符号/封装库）
│   ├── custom_48.kicad_pro
│   ├── custom_48.kicad_sch
│   ├── custom_48.kicad_pcb
│   └── libs/                              # custom_48.kicad_sym & custom_48.pretty
├── production/                            # 嘉立创生产制造文件、固件成品与 3D 模型
│   ├── custom_48_gerber_jlc_bare.zip      # 裸板打样专用 Gerber+DRL（严格 9 文件，4×G85 槽孔）
│   ├── bom_jlcpcb.csv                     # 已核实立创编码的 BOM（14 行 / 120 贴片点位）
│   ├── pos_jlcpcb.csv                     # 嘉立创 SMT 贴片坐标 (CPL)
│   ├── stencil/                           # 独立钢网层 (F.Paste / B.Paste)
│   ├── custom_48_schematic.pdf            # 原理图 PDF
│   ├── custom_48_default.bin              # 已编译 QMK 固件（可直接 DFU 烧录）
│   ├── custom_48_default.hex
│   ├── models/                            # 配套机械结构模型
│   │   ├── custom_48_plate.stl            # 1:1 定位板 3D 模型 (267.0×76.6×1.5 mm)
│   │   ├── custom_48_plate.dxf            # 激光切割 / CNC / FR-4 加工图纸
│   │   ├── custom_48_plate.svg
│   │   ├── custom_48_plate.3mf
│   │   ├── u2_joystick_cap.stl            # Alps SKRHABE010 矮款摇杆帽（装机总高 13.5 mm）
│   │   └── u2_joystick_cap.scad           # OpenSCAD 参数化源码（可微调松紧/高度）
│   └── SHA256SUMS.txt
└── qmk/keyboards/custom_48/               # QMK 固件源码（含 HSI48+CRS 无晶振时钟配置）
```

---

## 制造与装机指南

### 1. PCB 打样（嘉立创）
- 直接上传 `production/custom_48_gerber_jlc_bare.zip`：
  - **2 层板 / FR-4 / 板厚 1.6 mm（必选） / 1 oz / 过孔盖油 / 推荐沉金（ENIG）**。
- 如需 SMT 贴片，上传 `production/bom_jlcpcb.csv` 与 `production/pos_jlcpcb.csv`（注：`U2` 为正面唯一贴片件，可只贴背面 119 颗、正面 `U2` 手焊以省双面开机费）。
- 卫星轴采购规格：**4 组 `2u` PCB 螺丝卫星轴（适配 1.6 mm 板厚）**。

### 2. 定位板与摇杆帽
- **定位板**：用 `production/models/custom_48_plate.dxf` 激光切割 `1.5 mm` 铝合金 / FR-4 / 亚克力，或用 `.stl` / `.3mf` 3D 打印。
- **摇杆帽**：用 `production/models/u2_joystick_cap.stl` 光固化（SLA）或 `0.12 mm` 层高 FDM 打印，装机后外缘高 `13.5 mm`（低于相邻键帽 `2–4 mm`，防打字误触）。

### 3. QMK 固件烧录（USB-DFU 免编程器）
- **首次进入 DFU**：插上 USB，按住背面 `SW49 (BOOT)` → 短按 `SW48 (RST)` → 松开 `SW49`，设备管理器识别 `STM32 BOOTLOADER (0483:DF11)`（Windows 首次可用 Zadig 绑定 `WinUSB` 驱动）。
- **刷入固件**：使用 QMK Toolbox / `dfu-util` 将 `production/custom_48_default.bin` 烧录至 `0x08000000`：
  ```bash
  dfu-util -a 0 -d 0483:df11 -s 0x08000000:leave -D production/custom_48_default.bin
  ```
- **后续二次刷机**：直接按 **`Fn + \`**（第 3 行最右侧键）即可软件重启进入 DFU 模式。
- **自行修改键位编译**：将 `qmk/keyboards/custom_48` 复制到 `qmk_firmware/keyboards/` 后运行 `qmk compile -kb custom_48 -km default`。

---

## 开源协议

本项目基于 [MIT License](LICENSE) 开源，欢迎自由复刻、修改与二次创作。
