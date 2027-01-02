#!/usr/bin/env python3
"""Input-alignment averaging probe. Preregistration: PREREGISTRATION.md (committed first, incl. Addendum A).
Exact in Q(q) with sympy; numerals mpmath at proton pin q0 = 1.1099785827513808. No fitted parameter."""

from decimal import Decimal as _Dec  # noqa: E402
import mpmath as _mp_fmt  # noqa: E402
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))

from qou_substrate.constants import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import itertools, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from fractions import Fraction
from pathlib import Path
import sympy as sp
import mpmath as mm
set_compute_dps(40)
q = sp.symbols("q", positive=True)
Q0 = Q_MP
ev = lambda e: mm.mpf(str(sp.N(sp.sympify(e).subs(q, sp.Float(Q_50_DIGIT_STR, 50)), 40)))  # noqa: E731

S3 = list(itertools.permutations(range(3)))
def length(p): return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])
def cycles(p):
    seen, c = set(), 0
    for i in range(3):
        if i not in seen:
            c += 1
            while i not in seen:
                seen.add(i); i = p[i]
    return c
def klass(p): return {3: "id", 2: "transp", 1: "3cycle"}[cycles(p)]
def parity(p): return length(p) % 2
SETS = {"lone_S3(6)": S3, "cell_C3(3)": [p for p in S3 if parity(p) == 0]}
W = lambda p: q ** (2 * length(p))  # noqa: E731
qfact = sum(W(p) for p in S3)  # = [3]_{q^2}!

def share(pred, aset, rule):
    if rule == "uniform":
        return sp.Rational(sum(1 for p in aset if pred(p)), len(aset))
    return sp.simplify(sum(W(p) for p in aset if pred(p)) / sum(W(p) for p in aset))

classes = {"id": lambda p: klass(p) == "id", "transp": lambda p: klass(p) == "transp",
           "3cycle": lambda p: klass(p) == "3cycle", "even": lambda p: parity(p) == 0, "odd": lambda p: parity(p) == 1}
rows, pool = [], {}
for sn, aset in SETS.items():
    for rule in ("uniform", "braid"):
        for cn, pr in classes.items():
            v = share(pr, aset, rule)
            rows.append({"set": sn, "rule": rule, "class": cn, "exact": str(v), "value": str(ev(v) if rule == "braid" else mm.mpf(v.p) / v.q)})
            pool[f"{sn}|{rule}|{cn}"] = ev(v) if rule == "braid" else mm.mpf(v.p) / v.q
# reversal-doubled sets: bonding channels = the 3 rotations, N doubled -> uniform shares of the 3 rotations
dbl = {"lone_x2(12)": Fraction(3, 12), "cell_x2(6)": Fraction(3, 6)}
for k, v in dbl.items(): pool[f"{k}|rotations|uniform"] = mm.mpf(v.numerator) / v.denominator
# Q2 ratios
for rule in ("uniform", "braid"):
    for cn in ("even", "3cycle", "id"):
        a = [r for r in rows if r["set"] == "cell_C3(3)" and r["rule"] == rule and r["class"] == cn][0]
        b = [r for r in rows if r["set"] == "lone_S3(6)" and r["rule"] == rule and r["class"] == cn][0]
        if mm.mpf(b["value"]) != 0:
            pool[f"cell/lone|{rule}|{cn}"] = mm.mpf(a["value"]) / mm.mpf(b["value"])

# Addendum A: N(t)
def avg_over_pins(t):
    # allowed = bijections fixing t pinned strands (cyclic-consistent); average W over the choice of pinned set
    from itertools import combinations
    if t == 0: sets = [S3]
    else:
        sets = [[p for p in S3 if all(p[i] == i for i in pin)] for pin in combinations(range(3), t)]
    return sets
tab = {}
for rule_name, fn in {
    "R-orient": lambda t: [S3] if t == 0 else [SETS["cell_C3(3)"]],
    "R-pin": avg_over_pins,
}.items():
    for kind in ("uniform", "braid"):
        seq = []
        for t in (0, 1, 2):
            sets = fn(t)
            if kind == "uniform":
                n = sp.Rational(sum(len(s) for s in sets), len(sets)); seq.append(n / 6)
            else:
                n = sum(sum(W(p) for p in s) for s in sets) / len(sets); seq.append(sp.simplify(n / qfact))
        vals = [ev(x) if kind == "braid" else mm.mpf(sp.Rational(x).p) / sp.Rational(x).q for x in seq]
        tab[f"{rule_name}|{kind}"] = [str(mm.nstr(v, 10)) for v in vals]
        for t, v in zip((0, 1, 2), vals): pool[f"N(t={t})/N(0)|{rule_name}|{kind}"] = v
        mono = all(vals[i] > vals[i + 1] for i in range(2))
        tab[f"{rule_name}|{kind}|strictly_decreasing"] = mono
        # scaled so t=0 -> 0.98, compare levels 0.98,0.90,0.61 within 5 %
        sc = [v * mm.mpf("0.98") / vals[0] for v in vals]
        tgt = [mm.mpf("0.98"), mm.mpf("0.90"), mm.mpf("0.61")]
        tab[f"{rule_name}|{kind}|levels_hit_5pct"] = [bool(abs(s - g) / g < mm.mpf("0.05")) for s, g in zip(sc, tgt)]

# integer counts for T2/T3
counts = {"3": 3, "6": 6, "12": 12, "27=3^3": 27, "64=8*8": 64, "216=6^3": 216, "36=6*6": 36, "9": 9, "18": 18}
for k, v in counts.items(): pool[f"count|{k}"] = mm.mpf(v)

targets = {"s_bulk 1/2": 0.5, "s_lone~1": 1.0, "Stokes z_D 0.6127": 0.6127, "share 1/4": 0.25,
           "lone 0.98": 0.98, "tri 0.90": 0.90, "Q_beta 0.8957": 0.8957, "pairing ~30": 30.0, "asym ~31": 31.0}
hits, nulls = {}, {}
vals = [v for v in pool.values() if v > 0]
lo, hi = min(vals), max(vals)
for tn, tv in targets.items():
    tv = mm.mpf(tv)
    h = [k for k, v in pool.items() if v > 0 and abs(v - tv) / tv < mm.mpf("0.05")]
    hits[tn] = h
    nulls[tn] = mm.nstr(len(vals) * mm.log(mm.mpf("1.05") / mm.mpf("0.95")) / mm.log(hi / lo), 30)
out = {"q0": "1.1099785827513808", "n_pool": len(pool), "rows": rows, "addendum_A": tab,
       "hits": hits, "null_expected_hits": nulls, "pool": {k: str(mm.nstr(v, 12)) for k, v in pool.items()}}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy+mpmath", q0_anchor="proton")
Path(__file__).with_name("input-alignment.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default))
print("pool", len(pool))
for r in rows: print(r["set"], r["rule"], r["class"], r["exact"], r["value"][:10])
print(json.dumps(tab, indent=1, default=_mpf_strict_json_default))
for t in targets: print(t, "hits:", len(hits[t]), "null %.2f" % _df(nulls[t]), hits[t][:6])
