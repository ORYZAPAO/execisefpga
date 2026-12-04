# Vivado xsim: MIG (DDR2) 実 RTL + Micron DDR2 モデル 検証環境

MIG 7-series の実 RTL と DDR2 挙動モデル(MT47H64M16HR-25E 相当, 128MB x16)を接続し、
AXI4 (128bit) BFM から `S_AXI` を駆動して読み書きを検証します。

## 使い方

```bash
cd sim/xsim
make sim     # コンパイル/エラボレート/実行。末尾に "[OK] TB PASS" で成功
make wave    # 全信号を build/tb_ddr2.wdb に保存 (xsim -gui build/tb_ddr2.wdb で閲覧)
make neg     # 故意のビット誤りを注入し、TB が検出(FAIL)することを確認
make clean
```

必要なもの: Vivado 2025.2 の `xvlog` / `xelab` / `xsim` が PATH にあること。
実行時間は約 3 分(MIG 初期化 + 約 850 チェック)。

## 構成

| 要素 | ソース | 備考 |
|---|---|---|
| DUT | `mbv_ddr2/.../system_mig_7series_0_0/user_design/rtl/` | `_mig_sim.v` を使用 (`SIM_BYPASS_INIT_CAL="FAST"`)。非 sim 版 `_mig.v` は除外 |
| DDR2 モデル | `.../example_design/sim/ddr2_model.v` | `-d x1Gb -d sg25E -d x16` (MT47H64M16HR-25E と一致) |
| BFM | `tb/tb_ddr2.sv` | AXI4 128bit, INCR, 16byte/beat, 4KB 境界を跨がないバースト |
| 参照モデル | `tb/tb_ddr2.sv` | 16byte スロット単位。部分ストローブは既知スロットのみ |

生成物はリポジトリ内の MIG 生成ディレクトリを直接参照します(コピーはしません)。
MIG を再生成した場合は、そのまま再実行できます。

## テスト内容

1. 単発 R/W: 先頭 (0x0000_0000) と領域末尾 (0x07FF_FFF0)
2. バースト: 8 ビート。通常位置と 4KB 境界ちょうどで終わる位置 (0x0F80)
3. バイトストローブ: 下位 8byte のみ更新 / byte0 と byte15 のみ更新
4. ランダム: 400 トランザクション (読出し/書込み混在, 部分ストローブ, バースト長 1〜8)

判定: エラー 0 で `TB PASS`。BRESP / RLAST の異常、データ不一致、ウォッチドッグ(100ms)超過で `TB FAIL`。

## ログの扱い

- MIG 内部 RTL の `VRFC 10-xxxx` 警告(未接続ポート、ビット幅差など)はベンダー RTL 由来で、動作には影響しません。
- `design.txt could not be opened` (XADC) は温度モニタ用のシミュレーションデータが無いことを示す警告で、DDR 動作には影響しません。

## 限界

- DDR2 モデルは Micron 公開モデル(Xilinx 同梱版)です。実基板の信号品質、タイミング(MIG の PHY 校正の実時間)は対象外です。
- `SIM_BYPASS_INIT_CAL="FAST"` のため、キャリブレーションは短縮されています。実機同等の初期化時間は検証していません。
- BFM は 128bit AXI を直接駆動します。MicroBlaze V からの 32bit AXI-Lite → SmartConnect 経由の変換は含みません(`sim/` の Icarus 環境で BD 側の結線を確認済み)。
- 実行時の DQ/DQS 信号の遅延は 0 (`TPROP_*` 相当は未設定)。
