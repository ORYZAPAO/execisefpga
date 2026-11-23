#!/usr/bin/env python3
"""BD(真値)と、README の記載 / sim の記述が食い違っていないかを検査する。不一致で exit 1。"""
import json, re, sys, pathlib, subprocess

ROOT = pathlib.Path(__file__).resolve().parents[2]
SIM = ROOT / "sim"
fails = []

# 1) BD から再抽出し、生成済み addrmap.vh と一致するか
subprocess.run([sys.executable, str(SIM / "tools/extract_bd.py")], check=True, stdout=subprocess.DEVNULL)
j = json.loads((SIM / "generated/addrmap.json").read_text())
vh = (SIM / "generated/addrmap.vh").read_text()
for k, v in j["map"].items():
    if f"`define {k}_BASE 32'h{v['base']:08x}" not in vh:
        fails.append(f"addrmap.vh {k}_BASE mismatch")

# 2) README の記載アドレスが BD と一致するか
readme = (ROOT / "README.md").read_text()
def norm(s): return int(s.replace("_", ""), 16)
for key, label in (("GPIO", r"GPIO[^|\n]*?`(0x[0-9A-Fa-f_]+)`"), ("UART", r"UARTLite[^|\n]*?`(0x[0-9A-Fa-f_]+)`"),
                   ("DDR", r"DDR2.*?`(0x[0-9A-Fa-f_]+)`")):
    m = re.search(label, readme)
    if not m:
        fails.append(f"README: {key} address not found"); continue
    if norm(m.group(1)[2:]) != j["map"][key]["base"]:
        fails.append(f"README {key} {m.group(1)} != BD 0x{j['map'][key]['base']:08x}")

# 3) sim の rtl/tb にアドレスが直書きされていないか(マクロ経由を強制)
bases = {f"{v['base']:08x}" for k, v in j["map"].items() if v["base"]}
for f in list((SIM / "rtl").glob("*.v")) + list((SIM / "tb").glob("*.v")):
    txt = f.read_text().lower().replace("_", "")
    for b in bases:
        if b in txt:
            fails.append(f"{f.relative_to(ROOT)}: hard-coded base 0x{b}")

if fails:
    print("CHECK FAIL"); [print(" -", x) for x in fails]; sys.exit(1)
print("CHECK OK (addrmap.vh / README / no hard-coded addresses)")
