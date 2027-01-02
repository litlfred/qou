#!/usr/bin/env python3
"""Round 2 (PREREGISTRATION.md Addendum B, committed first): pn vs like alignment weights; q-6j cell weights.
Exact in Q(q)/sympy; numerals at proton pin q0 = 1.1099785827513808; 0 fitted parameters."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped
import itertools, json, random
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
import sympy as sp
import mpmath as mm
set_compute_dps(40)
q = sp.symbols("q", positive=True)
QS = "1.1099785827513808"
ev = lambda e: mm.mpf(str(sp.N(sp.sympify(e).subs(q, sp.Float(QS, 50)), 40)))  # noqa: E731
S3 = list(itertools.permutations(range(3)))
length = lambda p: sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])  # noqa: E731
C3 = [p for p in S3 if length(p) % 2 == 0]
W = lambda p: q ** (2 * length(p))  # noqa: E731
P, N_ = ("u", "u", "d"), ("u", "d", "d")
def mean_count(aset, fx, fy, rule, kind, braid):
    f = (lambda a, b: a != b) if kind == "unlike" else (lambda a, b: a == b)
    tot = sum((W(p) if braid else 1) * sum(1 for i in range(3) if f(fx[i], fy[p[i]])) for p in aset)
    den = sum((W(p) if braid else 1) for p in aset)
    return sp.simplify(tot / den)
t1, pool1 = [], {}
for sn, aset in (("lone_S3", S3), ("cell_C3", C3)):
    for braid in (False, True):
        for kind in ("unlike", "like"):
            pp, pn, nn = (mean_count(aset, a, b, None, kind, braid) for a, b in ((P, P), (P, N_), (N_, N_)))
            for dn, num, den in (("like/pn", pp, pn), ("pn/like", pn, pp)):
                r = sp.simplify(num / den); v = ev(r)
                key = f"{sn}|{'braid' if braid else 'uniform'}|rule={kind}|{dn}"
                t1.append({"key": key, "exact": str(r), "value": str(mm.nstr(v, 10)), "pp": str(pp), "pn": str(pn), "nn": str(nn)})
                pool1[key] = v
# q-6j
qi = lambda n: (q ** n - q ** (-n)) / (q - 1 / q)  # noqa: E731
def qf(n):
    n = int(n)
    assert n >= 0
    out = sp.Integer(1)
    for k in range(1, n + 1): out *= qi(k)
    return out
def Delta(a, b, c): return sp.sqrt(qf(a + b - c) * qf(a - b + c) * qf(-a + b + c) / qf(a + b + c + 1))
def adm(a, b, c): return (a + b + c) % 1 == 0 and abs(a - b) <= c <= a + b
def sixj(j1, j2, j3, j4, j5, j6):
    tri = [(j1, j2, j3), (j1, j5, j6), (j4, j2, j6), (j4, j5, j3)]
    if not all(adm(*t) for t in tri): return None
    a = [sum(t) for t in tri]
    b = [j1 + j2 + j4 + j5, j2 + j3 + j5 + j6, j3 + j1 + j6 + j4]
    z0, z1 = int(max(a)), int(min(b))
    s = sum((-1) ** z * qf(z + 1) / (sp.prod([qf(z - x) for x in a]) * sp.prod([qf(y - z) for y in b])) for z in range(z0, z1 + 1))
    d = sp.prod([Delta(*t) for t in tri])
    return d * s
from decimal import Decimal as _Dec
def _df(x):
    return _Dec(mm.nstr(mm.mpf(x), 18))
half = sp.Rational(1, 2)
seen, t2 = {}, []
for js in itertools.product((half, 1), repeat=6):
    v = sixj(*js)
    if v is None: continue
    tet = v * sp.sqrt(sp.prod([qi(2 * j + 1) for j in js]))
    key = (round(_df(ev(v)), 9), round(_df(ev(tet)), 9))
    if key in seen: continue
    seen[key] = 1
    t2.append({"spins": [str(j) for j in js], "sixj": str(mm.nstr(ev(v), 10)), "tet": str(mm.nstr(ev(tet), 10))})
rho = mm.sqrt(ev(qi(2) * qi(3) / qi(4)))
tg2 = {"rho_q1": rho, "rho^2": rho ** 2, "1/3": mm.mpf(1) / 3, "1/6": mm.mpf(1) / 6}
hits2 = {}
for tn, tv in tg2.items():
    hits2[tn] = [(r["spins"], k, r[k]) for r in t2 for k in ("sixj", "tet") if abs(abs(mm.mpf(r[k])) - tv) / tv < mm.mpf("0.05")]
_SFI = json.loads((Path(__file__).resolve().parents[1] / "strong_fixes_isoscalar" / "strong-fixes-isoscalar.witness.json").read_text())
_w_like = _SFI["slot1"]["w_like_over_pn_production"]  # read the witness, not a typed copy
_SLA = json.loads((Path(__file__).resolve().parents[1] / "strand_level_audit" / "result.json").read_text())
_w_zp = _SLA["T3_post_registration"]["w_like_over_pn_zero_point_removed"]  # read the producer, not a typed copy (bean qou-q5pf)
tg1 = {"w_like 0.7881": mm.mpf(_w_like), "zero-pt-removed 1.1523": mm.mpf(_w_zp)}
hits1 = {tn: [(k, str(mm.nstr(v, 8))) for k, v in pool1.items() if abs(v - tv) / tv < mm.mpf("0.05")] for tn, tv in tg1.items()}
# null: random targets log-uniform in [0.5, 2] against pool1
random.seed(0); nulls = []
for _ in range(20000):
    tv = mm.mpf(2) ** random.uniform(-1, 1)
    nulls.append(sum(1 for v in pool1.values() if abs(v - tv) / tv < mm.mpf("0.05")) > 0)
out = {"test1": t1, "test2": t2, "hits1": hits1, "hits2": hits2,
       "null_prob_any_pool1_hit": mm.nstr(mm.mpf(sum(nulls)) / len(nulls), 30), "n_pool1": len(pool1), "n_tetra_distinct": len(t2),
       "targets2": {k: str(mm.nstr(v, 10)) for k, v in tg2.items()}}
Path(__file__).with_name("input-alignment-round2.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default))
for r in t1: print(r["key"], r["exact"][:40], r["value"])
print("hits1", json.dumps(hits1, default=_mpf_strict_json_default)); print("null_any", _df(out["null_prob_any_pool1_hit"]))
print("targets2", out["targets2"])
for r in t2: print(r)
print("hits2", json.dumps(hits2, default=_mpf_strict_json_default))
