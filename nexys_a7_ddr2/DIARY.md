# Diary

## 2026-11-09

### Task

Nexys A7-100T 向けに、Vivado 2025.2 で MicroBlaze V と DDR2 (MIG) が使える環境を作成する。

### What was done

#### 事前調査

1. **環境確認**
   - Vivado 2025.2 は `/home/zosan/App/xilinx/2025.2/Vivado` に導入済み
   - 既存プロジェクト `project_nexus_a7_no2` で MicroBlaze V (`microblaze_riscv`) の構成を確認
   - 既存 `hw/` の MIG 設定 (`mig_a.prj`) は `DataWidth 8` で、Nexys A7 の 16bit DDR2 と不一致の可能性あり

2. **公式 DDR 設定の入手**
   - Vivado のボードストア内 `nexys-a7-100t/D.0/1.2/mig.prj` を採用
   - MT47H64M16HR-25E、16bit、128MB、sys_clk E3 (Digilent 公式)
   - MicroBlaze V の公式プリセット (`MicroBlaze_V_Design_Presets/run.tcl`) を参考に配線方針を決定

3. **IP バージョン確認**
   - lmb_v10 3.0 / lmb_bram_if_cntlr 4.0 / blk_mem_gen 8.4 / smartconnect 1.0 / axi_uartlite 2.0 / axi_gpio 2.0 / mdm_riscv 1.0 / proc_sys_reset 5.0 / clk_wiz 6.0 / mig_7series 4.2

#### プロジェクト作成 (`create_project.tcl`)

1. **構成**
   - MicroBlaze V: `C_D_AXI=1`, `C_I_AXI=0`, LMB + BRAM 64KB (`0x0000_0000`)
   - MIG: `DDR2` 外部化、`0x8000_0000` 128MB
   - SmartConnect で `M_AXI_DP` を MIG / UARTLite (`0x4060_0000`) / GPIO (`0x4000_0000`) へ接続
   - MDM でデバッグ
   - 全体クロックは MIG の `ui_clk` (81.25MHz)

2. **クロック設計の変更**
   - 当初 `clk_ref_i` を MIG の `ui_addn_clk_0` に接続 → 実周波数 189.6MHz で IDELAYCTRL 要件 (200MHz) を満たさず
   - clk_wiz (100→200MHz) を追加して `clk_ref_i` に接続
   - sys_clk 入力バッファの二重化を避けるため、MIG の SystemClock を `No Buffer` に変更し、clk_wiz の 100MHz 出力を MIG の `sys_clk_i` に接続

#### 制約 (`constrs/nexys_a7_100t.xdc`)

- `sys_clk_i` (E3) を LVCMOS33 に設定
  - MIG 既定の LVCMOS25 が UART と同じ bank 35 の VCCO で競合したため
- CPU_RESETN (C12), UART_TXD_IN (C4), UART_RXD_OUT (D4), LED[15:0] を Nexys A7 マスター XDC から転記

#### ビルド (`build.tcl`)

1. 合成、配置配線、ビットストリーム、XSA 出力まで完了
2. タイミング: WNS +1.313ns、WHS +0.024ns、WPWS +0.206ns (満たしている)
3. 使用率: LUT 9670 (15.25%)、FF 10570 (8.34%)、BRAM 16 タイル (11.85%)
4. 判定ロジックのバグ修正
   - レポートの文言 "All user specified timing constraints are met." に対し、判定文字列が一致せず誤って未達扱いになっていた
   - 修正後、既存レポートに対して判定が MET になることを確認

### Issues encountered

1. `place_design` で bank 35 の VCCO 競合 (DRC BIVC-1) → LVCMOS33 に統一して解決
2. IDELAYCTRL REFCLK 周波数不一致 (189.58MHz vs 200MHz) → clk_wiz で 200MHz を生成して解決
3. `sys_clk_i` ピンに入力バッファが二重配置 (Shape Builder 18-119 / Vivado 12-1411) → MIG を No Buffer 化して解決
4. `create_bd_cell` で一時名に `__` を含めてエラー (プローブ時のみ、本番スクリプトでは発生せず)

### Result

- `mbv_ddr2/mbv_ddr2.runs/impl_1/system_wrapper.bit` を生成
- `system_wrapper.xsa` を生成
- ログとレポートは `reports/` に保存

### Not verified / Remaining

- 実機での DDR の読み書き、UART 出力、LED 点灯は未確認
- ソフトウェア側 (XSA から BSP 作成、RISC-V 版 MicroBlaze V 用ツールチェーンでのテストアプリ) は未着手
- `build.tcl` の判定文字列修正後、ビルド全体は再実行していない (判定ロジックのみ既存レポートで確認)
- 旧 `hw/` の `mig_a.prj` (DataWidth 8) の影響は未調査

### Next

1. XSA から Vitis で BSP を作成し、UART 出力の hello world を用意する
2. DDR のメモリテスト (書き込み・読み出し比較) を作成する
3. 実機でビットストリームを書き込み、UART と LED で動作確認する
4. `build.tcl` を含めてビルドを一度フルで再実行する

### Files

- `create_project.tcl` : プロジェクト生成
- `build.tcl` : ビルド、XSA 出力
- `constrs/nexys_a7_100t.xdc` : 制約
- `ip/mig_nexys_a7_100t.prj` : MIG 設定 (公式ベース、FPGA を xc7a100ti に修正、SystemClock を No Buffer に変更)
- `README.md` : 使い方
- `reports/` : ビルドログ、タイミング・使用率レポート

## 2026-11-23

### Task

Icarus Verilog で動かせる簡易 Sim 環境を作成する。目的は「バス/周辺の結線確認」(CPU による main.c 実行は対象外)。

### What was done

#### 事前調査 (実 IP を Icarus で動かせるか)

1. 手書き RTL は無く、ブロックデザイン (`system.bd`) のみ。トップは自動生成の `system_wrapper`
2. SmartConnect (`sc_*` 10 ファイル) は暗号化 (`pragma protect`) で読めない
3. AXI GPIO / UARTLite の sim ソースは VHDL。GHDL・Vivado・unisim は Mac に無い
4. MIG の PHY (PHASER / ISERDES / OSERDES) と MicroBlaze V は unisim 依存
5. 結論: 実 IP のまま Sim することは不可。手書きの振る舞いモデル + AXI4-Lite BFM で構成を再現する方針に決定
6. `system.bd` は JSON としてパース可能。アドレスマップ・クロック・ボーレートを自動抽出し、TB と照合する (案A+案B)

#### 実装 (`sim/` 配下、既存ファイルは未変更)

- `tools/extract_bd.py` : `system.bd` と `create_project.tcl` から `generated/addrmap.vh` / `.json` を生成
- `tools/check_addrmap.py` : BD と README 記載アドレスの照合、RTL/TB へのアドレス直書き禁止の検査
- `rtl/` : `axi_xbar_model` (DECERR 付きデコーダ)、`axi_gpio_model`、`axi_uartlite_model` (TX のみ、8N1)、`axi_ram_model` (疎メモリ、DDR/BRAM 兼用)、`system_model`
- `tb/tb_system.v` : 自己検査 TB (BFM 内蔵)
- `Makefile` (`addrmap` / `sim` / `wave` / `check` / `clean`)、`README.md`、`.gitignore`

#### 抽出されたアドレスマップ

| 領域 | ベース | サイズ |
|---|---|---|
| LMB BRAM | 0x0000_0000 | 64KB |
| AXI GPIO | 0x4000_0000 | 64KB |
| AXI UARTLite | 0x4060_0000 | 64KB |
| DDR2 (MIG) | 0x8000_0000 | 128MB |

#### テストシナリオ

1. リセット: LED=0、UART TX アイドル high
2. GPIO: 書込み/読戻し、TRI、バイトストローブ、LED 出力
3. UART: STAT 確認、"OK" 送信を 8N1 で受信して文字一致、ストップビット、送信完了
4. DDR/BRAM: 0x1234 の書込み/読戻し (main.c と同じ動作)、領域末尾、バイトストローブ、未書込は 0
5. デコードエラー: 未割当・領域終端直後へのアクセスが DECERR で完了し、その後もバスが生きている
6. 領域間の干渉が無いこと

### Issues encountered

1. UART 受信文字が "OO" になった → BFM が ready をクロック直後にサンプルして握手を取り逃し、書込みが二重発行されていた。valid は posedge+1 で駆動、ready は negedge でサンプルする方式に修正
2. バス/UART のクロックは 100MHz ではなく MIG の ui_clk (81.25MHz)。ボーレート分周 (705) をこれに合わせ、`create_project.tcl` から抽出するようにした
3. `check_addrmap.py` が RAM モデルの既定値と TB の文字列中のアドレスを直書きと検出 → 既定値を 0 にし、文字列を修正
4. 破壊テスト後の再実行で TB FAIL → 同一秒内の復元で make が古い `build/sim.vvp` を再利用したのが原因。`build/sim.vvp` を削除して再実行し解消

### Result

- `cd sim && make check sim` が成功: `CHECK OK`、28 checks / 0 errors、`TB PASS`
- 破壊テストで検出を確認:
  - README の GPIO アドレス改変 → `make check` が失敗
  - GPIO と UART のスレーブ接続入替 → TB が失敗
  - GPIO のバイトストローブ無視 → TB が失敗
- `make wave` で `build/wave.fst` を生成できることを確認 (波形の目視確認は未実施)

### Not verified / Remaining

- 実 IP の RTL は使っていないため、検証対象は BD 上のアドレスマップ・設定と、それに基づくモデルの動作のみ
- 実 IP のタイミング、AXI4 フル機能 (バースト等)、MIG 初期化、CPU の動作は未検証
- LMB BRAM は実機では LMB 接続だが、Sim では AXI スレーブで代替している
- UART の RX は未実装 (常に空)
- コミットは未実施

### Next

1. 必要なら GTKWave で LED / TXD 波形を目視確認する
2. UART RX モデルの追加を検討する
3. 実機での DDR 読み書き・UART・LED 確認 (2026-11-09 の Next を継続)
4. `sim/` のコミット要否を判断する

### Files

- `sim/Makefile`, `sim/README.md`, `sim/.gitignore`
- `sim/tools/extract_bd.py`, `sim/tools/check_addrmap.py`
- `sim/rtl/axi_xbar_model.v`, `axi_gpio_model.v`, `axi_uartlite_model.v`, `axi_ram_model.v`, `system_model.v`
- `sim/tb/tb_system.v`

## 2026-12-04

### Task

DDR2 (MIG) の実 RTL と Micron DDR2 モデルを接続し、Vivado xsim で動作確認できるシミュレーション環境を作成する。既存の Icarus 環境 (`sim/`) は変更しない。

### What was done

#### 計画・事前調査

1. MIG 生成物 (`mbv_ddr2.gen/.../system_mig_7series_0_0/`) に DDR2 モデル (`example_design/sim/ddr2_model.v`) と、サンプル TB (`sim_tb_top.v`, `xsim_files.prj`) が含まれることを確認
2. シミュレーション版 MIG (`_mig_sim.v`, `SIM_BYPASS_INIT_CAL="FAST"`) を使い、非 sim 版 `_mig.v` は除外する方針に決定
3. `ddr2_model.v` は `-d x1Gb -d sg25E -d x16` で MT47H64M16HR-25E (128MB x16) と一致
4. DUT は MIG RTL、バスは 128bit AXI4 BFM で `S_AXI` を直接駆動 (MicroBlaze V / SmartConnect は含めない)

#### 実装 (`sim/xsim/`, 既存ファイルは未変更)

- `tb/tb_ddr2.sv` : MIG + DDR2 モデル + AXI4 BFM + 参照メモリによる自己検査
  - 単発 R/W (0x0000_0000 と 0x07FF_FFF0)、8 ビートバースト (通常位置と 4KB 境界ちょうど)、バイトストローブ、ランダム 400 トランザクション
  - 判定は `TB PASS` / `TB FAIL`。BRESP/RLAST 異常、データ不一致、100ms ウォッチドッグで FAIL
  - `+define+INJECT_ERR` で書込みデータに故意のビット誤りを注入できる
- `Makefile` : `make sim` / `make wave` / `make neg` / `make clean`
  - `BUILD` 変数で出力先を切り替え (neg は `build/neg`)
- `scripts/wave.tcl` : `log_wave -r /` で全信号を保存
- `README.md` : 使い方、構成、テスト内容、限界
- `sim/README.md` : xsim 環境への参照を追記

### Issues encountered

1. 特になし。初回実行で TB が PASS した
2. MIG RTL のコンパイル時に `VRFC 10-8809` / `10-3645` / `10-3091` などの警告が出るが、いずれもベンダー RTL 内部の未接続ポートやビット幅差で、動作には影響しないと判断
3. XADC の温度モニタが `design.txt` を開けない警告を出す。シミュレーション用の解析データが無いことによるもので、DDR 動作には影響しない

### Result

- `make sim` : `checks=848 errors=0`, `[OK] TB PASS` (実行時間 約 3 分)
- `make neg` : 故意のビット誤り (beat=2) を検出し `TB FAIL` → 検出を確認
- `make wave` : `build/tb_ddr2.wdb` (約 87MB) を生成し、再度 `TB PASS` を確認
- MIG 初期化 (`init_calib_complete`) は約 100us (sim 時間) で完了

### Not verified / Remaining

- 実基板の信号品質、MIG PHY の実時間キャリブレーションは未検証 (`SIM_BYPASS_INIT_CAL="FAST"` のため)
- DQ/DQS の信号遅延は 0 で、`TPROP_*` 相当は未設定
- MicroBlaze V から SmartConnect を経由する 32bit AXI-Lite 結線は、xsim 環境では未検証 (Icarus 環境のアドレスマップ検証で確認済み)
- 波形の目視確認は未実施
- コミットは未実施

### Next

1. 波形 (`make wave`) を開き、初期化シーケンスと代表的なバーストを目視確認する
2. MicroBlaze V 側のバス (32bit AXI-Lite → SmartConnect → MIG) を含めた結線検証の要否を判断する
3. 実機での DDR 読み書き・UART・LED 確認 (2026-11-09 の Next を継続)
4. `sim/xsim/` と `DIARY.md` のコミット要否を判断する

### Files

- `sim/xsim/Makefile`, `sim/xsim/README.md`
- `sim/xsim/tb/tb_ddr2.sv`
- `sim/xsim/scripts/wave.tcl`
- `sim/README.md` (xsim 環境への参照を追記)
- `DIARY.md`
