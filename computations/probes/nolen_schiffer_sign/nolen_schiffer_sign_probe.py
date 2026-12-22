#!/usr/bin/env python3
"""Nolen-Schiffer sign test (bean qou-4waf). See PREREGISTRATION.md. Reads the signed mirror errors
of the one-radius-law witness (needs the cell="one" numerator fix of PR 13991) and reports the CSB
energy each corpus Coulomb law would need. Exact rational arithmetic (fractions.Fraction) on the
recorded decimal strings: every recorded error is read as the exact rational its decimal names, so
signs, means and threshold checks are exact; decimals are only printed. No new Coulomb run.
Usage: nolen_schiffer_sign_probe.py [path-to-one-radius-law.witness.json]"""
import json, sys
from decimal import Decimal, localcontext
from fractions import Fraction as Fr
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
src = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "one_radius_law" / "one-radius-law.witness.json"
d = json.loads(src.read_text())

# Preregistered decision thresholds (PREREGISTRATION.md), exact rationals.
N2_MEAN_TARGET, N2_MEAN_WINDOW, N3_WINDOW = Fr("-0.17"), Fr("0.03"), Fr("0.01")


def nstr(x: Fr, n: int) -> str:
    """n significant digits, correctly rounded from an exact rational (mpmath nstr layout)."""
    with localcontext() as ctx:
        ctx.prec = n
        v = Decimal(x.numerator) / Decimal(x.denominator)
    if v == 0:
        return "0.0"
    e = v.adjusted()
    sign = "-" if v < 0 else ""
    digits = str(abs(v).scaleb(-e).quantize(Decimal(1).scaleb(1 - n))).replace(".", "").rstrip("0") or "0"
    if -5 < e < n:
        ip, fp = (digits[: e + 1].ljust(e + 1, "0"), digits[e + 1:]) if e >= 0 else ("0", "0" * (-e - 1) + digits)
        return f"{sign}{ip}.{fp or '0'}"
    return f"{sign}{digits[0]}.{digits[1:] or '0'}e{'+' if e > 0 else ''}{e}"


rows = []
for r in d["mirror"]:
    row = {"pair": r["pair"], "A": r["A"]}
    for k in ("err_q0sq", "err_L2", "err_H"):
        row[k] = Fr(str(r[k]))
    rows.append(row)
pos = lambda k: sum(1 for r in rows if r[k] > 0)  # noqa: E731
mean = lambda k, f=lambda r: True: sum(r[k] for r in rows if f(r)) / sum(1 for r in rows if f(r))  # noqa: E731
try:
    src_label = str(src.resolve().relative_to(ROOT))
except ValueError:
    src_label = str(src)
res = {"source": src_label, "n_pairs": len(rows),
       "overshoot_count": {k: pos(k) for k in ("err_q0sq", "err_L2", "err_H")},
       "mean_err_q0sq_A_ge_11": nstr(mean("err_q0sq", lambda r: r["A"] >= 11), 6),
       "err_q0sq_A3": nstr(rows[0]["err_q0sq"], 6),
       "rows": [{k: (nstr(v, 6) if k.startswith("err") else v) for k, v in r.items()} for r in rows]}
res["checks"] = {"N1_H_and_L2_overshoot_in_ge6": bool(pos("err_H") >= 6 and pos("err_L2") >= 6),
                 "N2_q0sq_undershoots_A_ge_11": bool(all(r["err_q0sq"] < 0 for r in rows if r["A"] >= 11)),
                 "N2_mean_near_minus_17pct": bool(abs(mean("err_q0sq", lambda r: r["A"] >= 11) - N2_MEAN_TARGET) < N2_MEAN_WINDOW),
                 "N3_A3_q0sq_within_1pct": bool(abs(rows[0]["err_q0sq"]) < N3_WINDOW)}
print(json.dumps(res, indent=1))
(HERE / "nolen-schiffer-sign.result.json").write_text(json.dumps(res, indent=1) + "\n")
