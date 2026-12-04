# Icarus Verilog 簡易 Sim(バス/周辺の結線確認)

```
cd sim
make check   # BD(system.bd)から再抽出し、README記載/直書きアドレスと照合
make sim     # 自己検査TB。末尾に "TB PASS" が出れば成功
make wave    # build/wave.fst を生成 (gtkwave 等で閲覧)
```
必要なもの: iverilog 13, python3(追加インストール不要)

## 何を検証するか
MicroBlaze V の代わりに AXI4-Lite BFM(`tb/tb_system.v`)がバスを叩き、アドレスマップと周辺の挙動を確認します。
アドレス/クロック/ボーレートは `tools/extract_bd.py` が `system.bd` と `create_project.tcl` から抽出し
`generated/addrmap.vh` に出力します(RTL/TB への直書きは `make check` で禁止)。

| 領域 | ベース | モデル |
|---|---|---|
| LMB BRAM | 0x0000_0000 (64K) | `axi_ram_model`(実機はLMB。便宜上AXIで代替) |
| AXI GPIO | BD参照 | `axi_gpio_model` -> LED[15:0] |
| AXI UARTLite | BD参照 | `axi_uartlite_model`(TXのみ。バスclk=ui_clk 81.25MHz基準で115200bps) |
| DDR2 (MIG) | BD参照 (128MB) | `axi_ram_model`(疎メモリ) |

テスト: リセット/GPIO(レジスタ・ストローブ)/UART(8N1で "OK" を受信)/DDR・BRAM(R/W・境界・ストローブ)/
未割当アドレス(DECERR)/領域間の干渉。

## 限界(重要)
- 実 IP の RTL は使いません。SmartConnect は暗号化、GPIO/UARTLite は VHDL、MIG/MicroBlaze V は unisim 依存で Icarus では動かないためです。
- 検証できるのは「BD上のアドレスマップ・設定」と、それに基づくモデルの振る舞いのみです。実IPのタイミング、AXI4フル機能(バースト等)、MIGの初期化、CPU動作は対象外です。
- RTL モデルの AXI は Lite 単発・1 outstanding です。

## 関連: xsim 環境 (DDR2 実 RTL)

DDR2 (MIG) を実 RTL + Micron DDR2 モデルで検証する Vivado xsim 環境を `sim/xsim/` に用意しています (`make sim` / `make wave` / `make neg`)。本 README の DDR2 行 (`axi_ram_model`) はこの環境で補完されます。
