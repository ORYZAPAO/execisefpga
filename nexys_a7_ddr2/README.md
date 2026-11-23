# Nexys A7-100T : MicroBlaze V + DDR2 環境 (Vivado 2025.2)

## 構成

| 項目 | 内容 |
|---|---|
| FPGA | xc7a100tcsg324-1 (Nexys A7-100T) |
| CPU | MicroBlaze V (`microblaze_riscv` v1.0) |
| ローカルメモリ | BRAM 64KB, `0x0000_0000` (命令/データ, LMB) |
| DDR2 | MIG 7-series 4.2, MT47H64M16HR-25E (128MB, 16bit), `0x8000_0000` |
| 周辺 | AXI UARTLite 115200bps (`0x4060_0000`), AXI GPIO LED[15:0] (`0x4000_0000`) |
| デバッグ | MDM (`mdm_riscv`), JTAG |
| クロック | sys_clk 100MHz (E3) → clk_wiz → 100MHz (MIG入力) / 200MHz (IDELAYCTRL基準)。MIG の `ui_clk` 81.25MHz をバス/CPUに使用 |
| リセット | CPU_RESETN (C12, active low), MIG 初期化完了まで CPU を保持 |

DDR2 のピン割り当て・タイミングは Digilent 公式ボード定義 (`mig.prj`) を使用しています。
同梱の `ip/mig_nexys_a7_100t.prj` は、そのファイルに対して以下を変更したものです。
- `FPGADevice` を `xc7a50t` → `xc7a100ti` に修正
- `SystemClock` を `Single-Ended` → `No Buffer` に変更し、`System_Clock` (ピン指定) を削除 (E3 は clk_wiz 側で受けるため)

## ファイル

```
project_mbv_ddr2/
├── create_project.tcl        # BD / MIG / 制約を含むプロジェクト生成
├── build.tcl                 # 合成 → 実装 → ビットストリーム → XSA 出力
├── constrs/nexys_a7_100t.xdc # sys_clk_i(E3) / CPU_RESETN / UART / LED
├── ip/mig_nexys_a7_100t.prj  # MIG 設定 (Digilent 公式ベース)
└── README.md
```

## 使い方

```bash
cd ~/xilinxprj/project_mbv_ddr2

# 1. プロジェクト生成 (mbv_ddr2/ を作成)
vivado -mode batch -source create_project.tcl

# 2. ビルド (ビットストリーム + XSA)
vivado -mode batch -source build.tcl
```

GUI で開く場合は `mbv_ddr2/mbv_ddr2.xpr` を Vivado で開いてください。

## 生成物

- `mbv_ddr2/mbv_ddr2.runs/impl_1/system_wrapper.bit` : ビットストリーム
- `system_wrapper.xsa` : Vitis 用ハードウェア定義 (BSP 作成に使用)
- `reports/` : タイミング / 使用率レポート

## 注意

- MicroBlaze V のプログラムは `LMB` の BRAM (64KB) から起動します。DDR は **データ領域として** 使用します。
- DDR 上で命令を実行したい場合は `create_project.tcl` の `CONFIG.C_I_AXI` を `1` にし、`ILMB` 側のアドレス割り当てを見直してください。
  (リセットベクタは BRAM のまま、DDR 上のコードは JTAG 等で事前ロードする想定です。)
- 参考: 既存の `~/xilinxprj/hw/hw.ip_user_files/mem_init_files/mig_a.prj` は設定値が `DataWidth 8` (DQ 8bit) になっています。
  Nexys A7 の DDR2 は 16bit 幅のため、今回の環境は公式ボード定義 (`DataWidth 16`) を使用しています。
