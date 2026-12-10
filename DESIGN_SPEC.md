# Custom 48-Key 紧凑型机械键盘设计规格书 (v3.1 — 极限窄边框对称版 · STM32F072CBT6)

## 1. 版本迭代与反馈响应（v2.0 → v3.0 → v3.1）

针对您的全部反馈（STM32 主控、宽度收窄、U2 周边二极管规范化、键帽与 PCB 中心对称对齐、PCB 边框尽量收窄与边缘键帽齐平）以及 `kicad-full-workflow` 工程规范，v3.1 完成了最终极限窄边框对称重构与全门禁校验：

| 迭代项 | 之前问题 | v3.1 最终方案 | 改善幅度 / 验证状态 |
|---|---|---|---|
| **1. 极限窄边框与中心对称（v3.1 核心）** | v3.0 板框 `274.0 × 86.0 mm` 存在较宽留边（左/右 `3.94 mm`，上 `6.03 mm` / 下 `4.83 mm` 上下不对称），且 3D 透视/USB-C 突出模型导致装配图底图产生约 3 mm 投影错位 | 将 PCB 极致收窄至 **`267.0 × 76.6 mm`**（`KEY_X0=0.15 mm, KEY_Y0=0.20 mm`，四角 `R1.2 mm`）：**左右边距严格对称 `0.438 mm`**（距 `Esc/Bksp 28mm` 键帽边缘），**上下边距严格对称 `0.725 mm`**（距 Row 0 / Row 3 `18mm` 键帽边缘），**中心偏移 `0.000 mm`** | 板宽再减 `7.0 mm`（`296 → 274 → 267.0 mm`），板高再减 `9.4 mm`（`106 → 86 → 76.6 mm`）；正交底图校准后全板轴芯孔与键帽中心实测最大误差 **≤ 0.064 mm** |
| **2. 无额头 USB-C 与钢丝朝北卫星轴** | 顶边 USB-C 曾依赖上边框额外留白；底部双空格传统朝南卫星轴 `Ø4.0` 孔距下板边过近 | 将 `J1 (TYPE-C-31-M-12)` 移至左上 **`Esc (SW1)` 与 `Q (SW2)` 之间 9.81 mm 自然空隙**（`X=26.35, Y=3.20, B.Cu`），`SW1/SW2` 朝南旋转 180° 避让壳脚；底部 `SpaceL`/`SpaceR` 2u 卫星轴改为**钢丝朝北（Wire-North）**，底部 `Ø3.05` 螺丝孔距下板边保留 **`1.20 mm`** 安全板肉 | **零额外额头**、USB-C 4 个椭圆槽孔与轴体零干涉、卫星轴底孔无崩边风险 |
| **3. 主控与紧凑度** | v2.0 使用 RP2040-Zero 模块导致板高 106 mm | 裸片 **STM32F072CBT6**（LQFP-48 `7×7 mm`，内置 48 MHz HSI48+CRS 免晶振 USB-FS、原生 USB-DFU），贴装在背面 `B.Cu` 轴间空隙 `(139.5, 63.8)` | 单板高度仅 **`76.6 mm`**，几乎与 4 行键帽总高 (`75.15 mm`) 齐平 |
| **4. U2 周围二极管规范性** | 早期版本 `D48–D52` 焊盘互相重叠 | `U2` 直焊在 `F.Cu` `(100.16, 66.88)`；`D48–D50` 位于左侧 `B.Cu` `(91.1, 60.2 / 66.7 / 73.2)`（**6.5 mm 垂直间距**）；`D51–D52` 垂直摆放在右侧 `B.Cu` `(110.0, 61.2 / 72.2)`（**5.9 mm 焊盘净距**） | **0 焊盘重叠、0 阻焊桥、0 丝印压焊盘**（DRC + 高清 3D 放大复核） |
| **5. KiCad 工程规范** | — | 全面执行 `kicad-full-workflow`：左下角设计原点 `(0, 76.6)`、本地便携库、全板 45° 走线、双面倒角 GND 铺铜、G1/G2/G3 全量门禁 | **ERC 0/0、DRC 0/0/0、自由转角违规 0、走线质量告警 0** |

---

## 2. 键位与键帽库映射（48 键，14.00u 齐边矩形）

- **PCB 尺寸**：`267.0 × 76.6 mm`，2 层 FR-4，板厚 `1.6 mm`，标准 `19.05 mm` 轴距，键区起点 `(X0=0.15, Y0=0.20)`，四角圆角 `R1.2 mm`。
- **外圈键帽至 PCB 边缘距离（全对称）**：
  - 左边距 = 右边距 = **`0.438 mm`**（`Esc 28mm` / `Bksp 28mm` 外缘至 PCB 左右板边）
  - 上边距 = 下边距 = **`0.725 mm`**（Row 0 / Row 3 `18mm` 键帽外缘至 PCB 上下板边）
  - 左右/上下中心不对称度 = **`0.0000 mm`**
- **卫星轴**：共 4 颗标准 `2u` Cherry PCB 卫星轴：
  - `Enter (2.25u)`、`LShift (2.0u)`：标准钢丝朝南（Wire-South）
  - `SpaceL (2.25u)`、`SpaceR (2.75u)`：**钢丝朝北（Wire-North）**，确保底边 `Ø3.05 mm` 卫星轴孔距板边 ≥ `1.20 mm`。
- **倒 T 方向键精确垂直对齐**：`Up`（Row 2 Col 11）与 `Down`（Row 3 Col 11）中心完全重合于 `12.00u`（`0.00 mm` 错位）。
- **6 颗 M2 安装孔 (`H1–H6`)**：全部排布在轴间菱形自然空隙 `(4.2,19.25)`、`(106.5,19.25)`、`(183.0,19.25)`、`(262.8,19.25)`、`(24.0,66.88)`、`(247.8,57.35)`，与所有轴座、卫星轴和键帽零碰撞。

| 行 | 总宽 | 键位与宽度（括号为 [键帽库.txt](键帽库.txt) 对应键帽） | 卫星轴 |
|---|---|---|---|
| **Row 0** (`Y=9.725`) | `14.00u` | `Esc 1.5u`(tab 28mm) · `Q W E R T Y U I O P` (`10×1u`) · `Del 1u` · `Bksp 1.5u`(backspace 28mm) | 无 |
| **Row 1** (`Y=28.775`) | `14.00u` | `Tab 1.75u`(caps 32mm) · `A S D F G H J K L` (`9×1u`) · `; 1u` · `Enter 2.25u`(enter 42mm) | `Enter` (`2u` 朝南) |
| **Row 2** (`Y=47.825`) | `14.00u` | `LShift 2.0u`(shift 37mm) · `Z X C V B N M , . /` (`10×1u`) · `Up 1u`(@12.00u) · `\ 1u` | `LShift` (`2u` 朝南) |
| **Row 3** (`Y=66.875`) | `14.00u` | `LCtrl 1.25u`(23mm) · `LAlt 1.25u`(23mm) · `SpaceL 2.25u`(42mm) · **`Joy 1u`(U2 SKRHABE010)** · `RClk 1.25u`(23mm) · `SpaceR 2.75u`(51mm) · `Fn 1.25u`(23mm) · `Left 1u` · `Down 1u`(@12.00u) · `Right 1u` | `SpaceL` (`2u` 朝北), `SpaceR` (`2u` 朝北) |

---

## 3. 硬件电路架构与 STM32F072CBT6 引脚分配

### 3.1 最小系统与保护电路（全部位于 `B.Cu`，正面仅保留轴座与 `U2` 摇杆）

| 模块 | 器件 | 规格 / 设计要点 |
|---|---|---|
| **主控 MCU** | `U1`: `STM32F072CBT6` (`C81720`) | LQFP-48 `7×7 mm` 贴装于 `(139.5, 63.8)`，内置 48 MHz HSI48 + USB CRS 时钟恢复（无需外置晶振），出厂自带系统 ROM USB-DFU Bootloader |
| **USB Type-C** | `J1`: `TYPE-C-31-M-12` (`C165948`) | 左上 `Esc–Q` 间隙顶边 `(26.35, 3.20)` 贴装，`CC1/CC2` 各接 `R1/R2` `5.1k 1%` 下拉至 GND；`DP/DM` 双面触点在 `B.Cu` 上下平面桥接（0 过孔、0 交叉）；4 个金属壳脚输出 `G85` 椭圆形槽孔 |
| **ESD 防护** | `U3`: `USBLC6-2SC6` (`C7519`) | 紧邻 `J1` 下方 `(26.35, 13.80)`，通道 1（Pin 1→6）走 `USB_DM`，通道 2（Pin 3→4）走 `USB_DP`，实现 `J1 → U3 → U1` 零交叉直通 |
| **3.3V LDO 电源** | `U4`: `AP2112K-3.3TRG1` (`C51118`) | 600 mA 低压差 LDO，位于 `Tab–A` 间隙 `(29.8, 28.0)`；输入 `C7(10uF 0805)` + `C8(1uF 0603)`，输出 `C9(4.7uF 0603)` + `C10(100nF 0603)` |
| **每电源引脚去耦** | `C1–C4` (`100nF`), `C5` (`1uF`) | `VDD/VDDA/VDDIO2/VBAT` 共 5 颗 `+3V3` 引脚在 `U1` 封装下方形成内环星形供电；底边 `C5/C1/C6/R3/C4` 按 `3.10 mm` 规整排列，右侧 `C2/C3` 就近退耦 |
| **复位 / DFU / 调试** | `R3(10k)`, `C6(100nF)`, `R4(10k)`, `SW48/SW49(PTS810)`, `TP1–TP4` | `NRST` 上拉 RC + 轻触按键 `SW48 (181.5, 70.0)`；`BOOT0` 10k 下拉 + 上拉按键 `SW49 (181.5, 62.2)`（按住 BOOT 再按 RST 进入 USB-DFU）；预留 `SWDIO/SWCLK/+3V3/GND` 1.2 mm 调试焊盘 |
| **5×13 防鬼键矩阵** | `SW1–SW47` (Kailh MX 热插拔), `U2` (SKRHABE010), `D1–D52` (`1N4148W`) | `ROW2COL` 方向（`ROW → 轴体/摇杆 → 二极管阳极 A → 阴极 K → COL`），47 颗轴体 + 5 路摇杆触点（`ROW4, COL1–COL5`）全部串联独立 `1N4148W` 防鬼键二极管，支持全键无冲 (NKRO) |

### 3.2 STM32F072CBT6 引脚映射（与原理图、PCB、QMK `keyboard.json` 1:1 同步）

- **行线 (`ROW0–ROW4`, 共 5 路)**：`PB12`(Pin 25), `PB14`(Pin 27), `PA8`(Pin 29), `PC13`(Pin 2), `PC15`(Pin 4)
  > 注：`PC13/PC15` 处于备份域（3 mA / 2 MHz 上限）；在 `ROW2COL` 扫描模式下即使整行 13 键同时按下，拉低内部 ~40 kΩ 上拉电阻的灌电流仅约 `1.07 mA`（远低于 3 mA 规格上限）。
- **列线 (`COL0–COL12`, 共 13 路)**：`PF1`(Pin 6), `PA0`(Pin 10), `PA2`(Pin 12), `PA4`(Pin 14), `PA6`(Pin 16), `PB0`(Pin 18), `PB2`(Pin 20), `PB11`(Pin 22), `PA10`(Pin 31), `PB3`(Pin 39), `PB5`(Pin 41), `PB7`(Pin 43), `PB9`(Pin 46)
- **功能引脚**：`PA11`(Pin 32) = `USB_DM`，`PA12`(Pin 33) = `USB_DP`，`PA13`(Pin 34) = `SWDIO`，`PA14`(Pin 37) = `SWCLK`，`NRST`(Pin 7)，`BOOT0`(Pin 44)。

---

## 4. 工程门禁与机械干涉验证报告（G1 / G2 / G3）

### 4.1 本地已完成验证（实测结果）

| 门禁 | 校验项 / 工具 | 实测结果 | 状态 |
|---|---|---|---|
| **G1 原理图** | `kicad-cli sch erc --severity-all` | **0 errors, 0 warnings** | PASS |
| **G1 原理图** | `check_wire_overlaps.py` | **0 wire overlap issues**（280 条导线全检） | PASS |
| **G1→G2→QMK 一致性** | `g1_netlist.xml` ↔ `custom_48.kicad_pcb` ↔ QMK `keyboard.json`/`keymap.c` | **130 器件（120 SMD 贴片点位 BOM=CPL + 4 调试焊盘 + 6 安装孔）、83 多端网络 100% 拓扑一致**；QMK 引脚、`ROW2COL` 极性及 52 键位矩阵 100% 匹配 | PASS |
| **G2 PCB DRC** | `kicad-cli pcb drc --severity-all`（线距 ≥0.16mm、线宽 ≥0.22/0.30mm、板边 ≥0.30mm、孔距 ≥0.25mm） | **0 errors, 0 warnings, 0 unconnected items** | PASS |
| **G2 走线质量** | `check_track_corners.py` | **0 自由 90°/锐角违规**（`free_corner_violations=0`），**0 重复线段**，**0 包含冗余线段**，**0 重叠射线**，**0 零长线段**；仅 14 处同网焊盘入口/U1 内部电源环微小交叠已复核无风险 | PASS |
| **G2 走线策略** | `check_route_quality.py`（`routing-quality-policy.json`） | `status=screening_review_complete`, **0 findings** | PASS |
| **机械装配与零干涉** | `render_keycap_assembly.py`（直接读取 PCB 真实坐标 + 无阴影正交板框校准） | 1081 对键帽 **0 处重叠**（水平最小净距 `0.81 mm`、垂直行距 `1.05 mm`）；U2 满倾摆 (`Ø14 mm`) 余量 `2.93–3.05 mm`；左右对称边距 `0.438 mm` / 上下对称边距 `0.725 mm`；实测轴芯孔与键帽中心校准误差 **≤ 0.064 mm** | PASS |
| **G3 嘉立创投产包** | RS-274X Gerber (`--no-x2 --no-netlist --use-drill-file-origin`) + Excellon 分离 PTH/NPTH (`--excellon-oval-format alternate`) | 裸板 ZIP 严格仅含 **9 个文件**（`GTL/GBL/GTS/GBS/GTO/GBO/GM1/PTH.drl/NPTH.drl`），实测 `PTH.drl` 含 **4 处 `G85` 槽孔**，无 `%TF.` X2 属性，无多余文件混入 | PASS |

### 4.2 尚未完成的工厂与实板验证（下单/装机前必做）

> 按 `jlc-release.md` 规范，本地导出通过 **不能** 等同于平台审核与实板功能验证。投产前请务必完成：
1. **嘉立创下单助手 / Gerber Viewer 在线复检**：上传 [custom_48_gerber_jlc_bare.zip](production/custom_48_gerber_jlc_bare.zip)，核对板框尺寸 `267.0 × 76.6 mm`、左上 USB-C 4 处椭圆槽孔、`U2` 与 `D48–D52` 阻焊开窗及丝印清晰度。
2. **PCBA 贴片极性与旋转角确认**：若走嘉立创 SMT，上传 [bom_jlcpcb.csv](production/bom_jlcpcb.csv) 与 [pos_jlcpcb.csv](production/pos_jlcpcb.csv) 后，务必在嘉立创 3D SMT 预览中核对 `U1 (STM32F072)`、`U3 (USBLC6)`、`U4 (AP2112K)`、`J1 (TYPE-C)`、`U2 (SKRHABE010)` 与 `D1–D52` 阴极方向（KiCad 与 LCSC 部分封装存在 90°/180° 初始旋转偏移，以 SMT 预览图为准微调）。
3. **首板上电与实测**：首板到手先测 `+5V / +3V3` 对地阻值，上电确认 `3.3V` 正常后，按住背面 `SW_BOOT (SW49)` 再短按 `SW_RST (SW48)` 进入 STM32 USB-DFU，刷入 QMK 固件并逐键测试 47 颗 MX 轴 + 5 向摇杆功能。

---

## 5. 交付文件清单

### KiCad 10 工程（便携本地库，可直接打开编辑）
- [custom_48.kicad_pro](KiCad/custom_48.kicad_pro)
- [custom_48.kicad_sch](KiCad/custom_48.kicad_sch)
- [custom_48.kicad_pcb](KiCad/custom_48.kicad_pcb)
- [routing-quality-policy.json](KiCad/routing-quality-policy.json)
- 本地符号与封装库：[libs/custom_48.kicad_sym](KiCad/libs/custom_48.kicad_sym)、[libs/custom_48.pretty/](KiCad/libs/custom_48.pretty)

### 嘉立创生产制造文件
- **裸板打样专用 ZIP（仅 9 个制造文件）**：[custom_48_gerber_jlc_bare.zip](production/custom_48_gerber_jlc_bare.zip)
- **独立钢网层**：[production/stencil/](production/stencil)（`F.Paste`, `B.Paste`）
- **物料清单 (BOM)**：[bom_jlcpcb.csv](production/bom_jlcpcb.csv)
- **贴片坐标 (CPL/POS)**：[pos_jlcpcb.csv](production/pos_jlcpcb.csv)
- **原理图 PDF**：[custom_48_schematic.pdf](production/custom_48_schematic.pdf)
- **3D 正反面渲染预览**：[preview_top.png](production/preview_top.png)、[preview_bottom.png](production/preview_bottom.png)
- **键帽装配与零干涉校验图（已正交精准居中校准）**：[keycap_assembly_top.png](production/keycap_assembly_top.png)、[keycap_assembly_closeup.png](production/keycap_assembly_closeup.png)
- **SHA-256 校验清单**：[SHA256SUMS.txt](production/SHA256SUMS.txt)

### QMK STM32F072 固件
- [keyboard.json](qmk/keyboards/custom_48/keyboard.json)
- [keymap.c](qmk/keyboards/custom_48/keymaps/default/keymap.c)
- [config.h](qmk/keyboards/custom_48/config.h) · [rules.mk](qmk/keyboards/custom_48/rules.mk) · [readme.md](qmk/keyboards/custom_48/readme.md)
