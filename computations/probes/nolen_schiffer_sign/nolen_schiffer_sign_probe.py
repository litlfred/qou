#!/usr/bin/env python3
"""Nolen-Schiffer sign test (bean qou-4waf). See PREREGISTRATION.md. Reads the signed mirror errors
of the one-radius-law witness (needs the cell="one" numerator fix of PR 13991) and reports the CSB
energy each corpus Coulomb law would need. Exact mpmath arithmetic on recorded decimals; no new Coulomb run.
Usage: nolen_schiffer_sign_probe.py [path-to-one-radius-law.witness.json]"""
import json, sys
from pathlib import Path
import mpmath as mp
mp.mp.dps = 40
HERE = Path(__file__).resolve().parent
src = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "one_radius_law" / "one-radius-law.witness.json"
d = json.loads(src.read_text())
rows = []
for r in d["mirror"]:
    row = {"pair": r["pair"], "A": r["A"]}
    for k in ("err_q0sq", "err_L2", "err_H"):
        row[k] = mp.mpf(r[k])
    rows.append(row)
pos = lambda k: sum(1 for r in rows if r[k] > 0)  # noqa: E731
mean = lambda k, f=lambda r: True: sum(r[k] for r in rows if f(r)) / sum(1 for r in rows if f(r))  # noqa: E731
res = {"source": str(src), "n_pairs": len(rows),
       "overshoot_count": {k: pos(k) for k in ("err_q0sq", "err_L2", "err_H")},
       "mean_err_q0sq_A_ge_11": mp.nstr(mean("err_q0sq", lambda r: r["A"] >= 11), 6),
       "err_q0sq_A3": mp.nstr(rows[0]["err_q0sq"], 6),
       "rows": [{k: (mp.nstr(v, 6) if k.startswith("err") else v) for k, v in r.items()} for r in rows]}
res["checks"] = {"N1_H_and_L2_overshoot_in_ge6": bool(pos("err_H") >= 6 and pos("err_L2") >= 6),
                 "N2_q0sq_undershoots_A_ge_11": bool(all(r["err_q0sq"] < 0 for r in rows if r["A"] >= 11)),
                 "N2_mean_near_minus_17pct": bool(abs(mean("err_q0sq", lambda r: r["A"] >= 11) + mp.mpf("0.17")) < mp.mpf("0.03")),
                 "N3_A3_q0sq_within_1pct": bool(abs(rows[0]["err_q0sq"]) < mp.mpf("0.01"))}
print(json.dumps(res, indent=1))
(HERE / "nolen-schiffer-sign.result.json").write_text(json.dumps(res, indent=1) + "\n")
