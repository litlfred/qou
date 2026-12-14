"""Aether shunt and the n–p count. Preregistration: PREREGISTRATION.md (pushed in 9c24b0b95).
Exact in sympy; numbers at the proton pin with set_compute_dps(). CODATA: comparison only."""
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
q = sp.symbols("q", positive=True)


def qint(n):
    return sp.simplify((q**n - q**-n) / (q - 1 / q))


# S1: walks of length M from V0 on the half-line fusion graph, weighted by endpoint amplitude
def walk_counts(M):
    counts = {0: 1}
    for _ in range(M):
        nxt = {}
        for n, c in counts.items():
            for m in (n - 1, n + 1):
                if m >= 0:
                    nxt[m] = nxt.get(m, 0) + c
        counts = nxt
    return counts


out = {"S1": {}}
for M in (1, 2, 3):
    wc = walk_counts(M)
    quantum = sp.simplify(sum(c * qint(n + 1) for n, c in wc.items()))
    classical = sum(c * (n + 1) for n, c in wc.items())
    out["S1"][f"M={M}"] = {"walks": wc, "quantum_eq_[2]^M": sp.simplify(quantum - (q + 1 / q) ** M) == 0,
                           "classical": classical}

P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
cov = (t / 3) * q**3 / (q**2 + 1) * q**2 / (2 * q - 1)
k2 = (q + 1 / q) ** 2 * cov
q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
v2 = me * sp.lambdify(q, k2, "mpmath")(q0)
F2 = TARGET / v2
m2 = (q0 + 1 / q0) - 2
out["K2_MeV"] = mp.nstr(v2, 10)
out["F2"] = mp.nstr(F2, 10)
out["shunt_m2"] = mp.nstr(m2, 10)
fam = {f"1+{a}m2": 1 + a * m2 for a in (1, 2, 3)}
fam["1/(1+m2)"] = 1 / (1 + m2)
out["S2"] = {k: {"MeV": mp.nstr(v2 * f, 10), "rel": mp.nstr(v2 * f / TARGET - 1, 5)} for k, f in fam.items()}
out["S2_hits_within_0.1pct"] = sum(1 for f in fam.values() if abs(v2 * f / TARGET - 1) < mp.mpf("0.001"))
out["S3_(F2-1)/m2"] = mp.nstr((F2 - 1) / m2, 8)
for k, v in out.items():
    print(k, v)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
