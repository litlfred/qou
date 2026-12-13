"""Every vertex word and the R-matrix on the n–p second-order remainder.
W+W- pair insertions. Preregistration: PREREGISTRATION-ww-pair.md (5b0f1c392). sympy exact; proton pin. CODATA: comparison only."""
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
q, l, d = sp.symbols("q ell d", positive=True)
h = q - 1 / q


def kron(*ms):
    r = ms[0]
    for m in ms[1:]:
        r = sp.kronecker_product(r, m)
    return r


I2 = sp.eye(2)
R = sp.Matrix([[q, 0, 0, 0], [0, q - 1 / q, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
idx = [i for i in range(8) if bin(i).count("1") == 1]
W = sp.Matrix.hstack(*[sp.eye(8)[:, i] for i in idx])


def wt(M):  # restrict to the nucleon weight space
    return sp.simplify(W.T * M * W)


s0 = wt(kron(R, I2))
s1 = wt(kron(I2, R))
s0i, s1i = s0.inv(), s1.inv()
V = sp.simplify(s0 * s1i)
V3 = sp.simplify(V**3)
tV3 = sp.simplify(V3.trace())
one = sp.eye(3)


def pw(m, k):
    return m**k if k >= 0 else m.inv() ** (-k)


words = {}
for name, k in [("W+W-", 4), ("pi+pi-", 2), ("Z Zbar", 6)]:
    words[f"{name} s0^k s1^-k"] = pw(s0, k) * pw(s1, -k)
    words[f"{name} s1^k s0^-k"] = pw(s1, k) * pw(s0, -k)
    words[f"{name} s0^-k s1^k"] = pw(s0, -k) * pw(s1, k)
    words[f"{name} s1^-k s0^k"] = pw(s1, -k) * pw(s0, k)


def series(F):
    s = sp.series(sp.log(sp.simplify(F).subs(q, sp.exp(l))), l, 0, 4).removeO()
    return [sp.nsimplify(sp.expand(s).coeff(l, k)) for k in (1, 2, 3)]


q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
two = q + 1 / q
T = q**2 / (2 * q - 1)
wired = me * sp.lambdify(q, two * q**2 * (tV3 / 3) * T, "mpmath")(q0)
L = mp.log(q0)
need_c2 = mp.log(TARGET / wired) / L**2  # preregistered target, derived, not typed in
out = {"wired_MeV": mp.nstr(wired, 10), "need_c2": mp.nstr(mp.log(TARGET / wired) / L**2, 6), "rows": {}}
hits = []
for name, X in words.items():
    X = sp.simplify(X)
    tX = sp.simplify(X.trace())
    tVX = sp.simplify((V3 * X).trace())
    rows = {}
    if sp.simplify(tX) != 0:
        rows["I1_connected"] = sp.simplify(3 * tVX / (tV3 * tX))
    bare = sp.simplify(tVX / tV3)
    b1 = sp.limit(bare, q, 1)
    if b1 != 0:
        rows["I2_bare"] = sp.simplify(bare / b1)
    res = {}
    for r, F in rows.items():
        c = series(F)
        Fv = sp.lambdify(q, F, "mpmath")(q0)
        cell = wired * Fv
        rel = (cell / TARGET - 1) * 100
        hit = c[0] == 0 and abs(mp.mpf(str(sp.N(c[1], 40))) - need_c2) < mp.mpf(1) / 20 and abs(rel) < 0.1
        if hit:
            hits.append(f"{name}/{r}")
        res[r] = {"c1": str(c[0]), "c2": str(c[1]), "c3": str(c[2]),
                  "cell_MeV": mp.nstr(cell, 10), "vs_target_pct": mp.nstr(rel, 5)}
    out["rows"][name] = res
out["hits"] = hits
out["n_readings"] = sum(len(v) for v in out["rows"].values())

for k, v in out.items():
    if k != "rows":
        print(k, v)
for name, r in out["rows"].items():
    print(name, {k: (v["c1"], v["c2"], v["vs_target_pct"]) for k, v in r.items()})
(HERE / "result_ww_pair.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
