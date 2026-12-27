# FPGA 数字逻辑实验 · 从组合电路到交通灯控制器

本仓库整理了 13 个独立的 Verilog RTL 源码目录。可以从一个 4 位进位加法器开始，逐步读到二进制转 BCD、数码管扫描和两种交通灯控制策略。每组源码单独编译，避免跨实验的同名模块相互覆盖。

**推荐入口**　[固定周期控制器](project_4_traffic/project_4_traffic.srcs/sources_1/new/traffic_top.v) · [请求式控制器](project_1/project_1.srcs/sources_1/new/traffic.v) · [组合逻辑自检](tests/logic_tb.v) · [验证脚本](tests/run.sh)

## 在本机复现

使用 Bash、Icarus Verilog 11 和配套的 vvp。以下命令适用于 Ubuntu 22.04 或相应的 WSL 环境，从仓库根目录执行。

```bash
sudo apt-get update
sudo apt-get install -y iverilog
bash tests/run.sh
```

脚本先独立编译并展开 13 组 RTL，再运行三个自检测试台。断言失败会导致非零退出码。下图是本地运行时的控制台截图。

![Icarus Verilog 11 的展开、组合逻辑及两组时序测试输出](docs/simulation.png)

| 范围 | 入口 | 目前验证的内容 |
|---|---|---|
| 加法、译码、比较 | `project_1_1` 至 `project_1_3` | 分别穷举 512、8、512 组输入 |
| 数码管、按键、加减法、数字时钟 | `project_1_4` 至 `project_1_9` | 检查 RTL 编译与模块连接，未覆盖功能时序 |
| 4 位和 8 位 BCD | `project_2_4bin_bcd`、`project_3_8bin_bcd` | 穷举 0–15 和 0–255，逐个比较十进制数字 |
| 请求式交通灯 | `project_1` | 控制器与计时器联测，覆盖 300 拍空闲、请求提前撤销和完整通行 |
| 定周期交通灯 | `project_4_traffic` | 顶层仿真覆盖两个 66 秒模型周期、倒计时、位选和异步复位 |

## 设计导读

```mermaid
flowchart LR
    CLK[100 MHz 主时钟] --> DIV[周期计数器]
    DIV -->|每秒 200 次使能| SCAN[四位扫描]
    DIV -->|每秒 1 次使能| COUNT[33 到 1 倒计时]
    COUNT --> CTRL[方向寄存器与灯色逻辑]
    CTRL --> LIGHT[水平和垂直灯组]
    CTRL --> BCD[两路 BCD 与显示掩码]
    BCD --> SCAN
    SCAN --> SEG[位选与段码]
    COUNT --> DEBUG[剩余时间 BCD]
```

**固定周期**　每个方向绿灯 30 拍、黄灯 3 拍，另一方向保持红灯。两侧分别在当前灯色还剩 15 拍以内时显示倒计时。复位低有效，异步置位、两级同步释放。扫描和计时复用同一个系统时钟。测试台将 `CLK_HZ` 覆盖为 600，每 3 个上升沿扫描一次，每 200 次扫描产生一个模型秒。硬件默认值为 100,000,000。替换时请使用不小于 400 的 200 整数倍。

**请求式**　主路空闲时保持绿灯。控制器收到请求后启动倒计时，支路通行期间请求撤回会触发 3 拍黄灯。原板级约束没有请求输入引脚，顶层用参数 `REQUEST` 模拟静态请求，默认置 1。动态请求仅在[控制器测试台](project_1/project_1.srcs/sim_1/new/traffic_tb.v)中施加。该练习保留旧分频结构，接入真实传感器前需单独处理引脚、输入同步与时序约束。

## 演示与开发

1. 先执行回归脚本，查看 5 行 PASS。尝试将测试副本中的计时边界从 3 改成 4，再运行一次，观察断言指出的输入边沿。演示后撤销该实验改动。
2. 如需看波形，在第一次回归成功后运行下列命令。GTKWave 需另行安装。将 `counter` 设为十六进制读取 BCD，观察 04 → 03 时由绿切黄、01 → 33 时交替通行。

```bash
vvp build/tb_traffic_top.vvp +waves
gtkwave build/traffic.vcd
```

3. 在 Vivado 中新建 RTL 工程。以固定周期为例，选取原教学板器件 XC7A75T-FGG484-2，导入 `project_4_traffic/project_4_traffic.srcs/` 下的 `sources_1/new/*.v`，设置顶层 `traffic_top`。约束文件和仿真文件分别位于 `constrs_1/new` 与 `sim_1/new`。原始开发环境记录为 Vivado 2018.2。仓库不包含生成的 .xpr。

本轮只验证数字仿真，未运行 Vivado 综合、布局布线、静态时序分析或实板测试。引脚映射与晶振须按实际板卡复核。设计仅供数字逻辑学习。

## 版本说明

**翻新分支**　修正请求式实验的端口命名、悬空请求端、倒计时截断与黄灯重装；将定周期实验中的仿真分频常量改为显式时钟参数，加入主时钟约束与自检仿真。GitHub Actions 在推送和拉取请求时运行同一脚本。

**历史基线**　`47daa20` 保留原课程快照。两份教学 PDF 未纳入当前分支的工作树。仓库暂未指定整体开源许可证，再分发前请核对作者及第三方授权。
