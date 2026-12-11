#!/usr/bin/env python3
"""Summarise probe_qstrand.jsonl: B per routing, range, uniform and q-weighted (q^{2 inv}) averages (arb).
Run from repo root: python3 -I computations/probes/m1_rank4_cell/summarise_qstrand.py"""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import probe_qstrand as P  # noqa: E402
from flint import arb  # noqa: E402
P.init()
E0 = P.B.E0T; q = P.q
free = P.trace(P.BASE, False)
rows = [json.loads(line) for line in (HERE / "probe_qstrand.jsonl").read_text().splitlines()]
tb = {r["idx"]: (arb(r["tau_bonded_mid"].strip("[]").split(" +/-")[0]), r["inv"]) for r in rows}
from functools import cmp_to_key
Bs = [((-E0 * (t / free).log()), i) for i, (t, _) in tb.items()]
Bs.sort(key=cmp_to_key(lambda x, y: -1 if x[0].mid() < y[0].mid() else (1 if x[0].mid() > y[0].mid() else 0)))
print(f"routings done: {len(tb)} of 1296")
print(f"B min = {Bs[0][0].str(8)} (idx {Bs[0][1]}),  B max = {Bs[-1][0].str(8)} (idx {Bs[-1][1]})")
base_idx = 0
if base_idx in tb:
    print(f"identity routing (PR 13472 route) B = {(-E0 * (tb[base_idx][0] / free).log()).str(10)}")
wq = {i: q ** (2 * n) for i, (_, n) in tb.items()}
uni = sum((t for t, _ in tb.values()), arb(0)) / len(tb)
qav = sum((wq[i] * t for i, (t, _) in tb.items()), arb(0)) / sum(wq.values(), arb(0))
print(f"uniform average B = {(-E0 * (uni / free).log()).str(8)};  q^(2 inv)-weighted B = {(-E0 * (qav / free).log()).str(8)}"
      f"  (over the routings done)")
hist = {}
for b, _ in Bs:
    k = int(b.mid().floor().unique_fmpz())
    hist[k] = hist.get(k, 0) + 1
print("histogram (MeV floor: count):", dict(sorted(hist.items())))
