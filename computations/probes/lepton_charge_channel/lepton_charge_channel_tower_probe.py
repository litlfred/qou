#!/usr/bin/env python3
"""Tower-stable (C2) charge split of the electron vertex (PREREGISTRATION_C).

Exact in Q(q). Hecke blocks of H_n(q) from Young's seminormal form; eigenvalues q, -1/q.
Convention-D trace: y_lambda = dim_q W_lambda / [2]^n, W_lambda the U_q(gl2) irrep
(zero for >= 3 rows), dim_q W_(a,b) = [a-b+1].
"""
import json, itertools
import sympy as sp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402

q = sp.symbols('q', positive=True)
qint = lambda d: sp.simplify((q**d - q**-d) / (q - 1/q))

def partitions(n, maxp=None):
    if maxp is None: maxp = n
    if n == 0: yield (); return
    for k in range(min(n, maxp), 0, -1):
        for p in partitions(n - k, k): yield (k,) + p

def syt(shape):
    n = sum(shape); res = []
    def rec(t, k):
        if k > n: res.append(tuple(tuple(r) for r in t)); return
        for r in range(len(shape)):
            if len(t[r]) < shape[r] and (r == 0 or len(t[r-1]) > len(t[r])):
                t[r].append(k); rec(t, k+1); t[r].pop()
    rec([[] for _ in shape], 1); return res

def content(T, k):
    for r, row in enumerate(T):
        if k in row: return row.index(k) - r

def swap(T, i):  # swap i+1, i+2 (generator sigma_i acts on letters i+1,i+2)
    a, b = i + 1, i + 2
    return tuple(tuple(b if x == a else a if x == b else x for x in row) for row in T)

def block(shape, n):
    Ts = syt(shape); idx = {T: k for k, T in enumerate(Ts)}; d = len(Ts)
    gens = []
    for i in range(n - 1):
        M = sp.zeros(d)
        for T in Ts:
            k = idx[T]; dd = content(T, i + 2) - content(T, i + 1)
            M[k, k] = q**dd / qint(dd) if abs(dd) > 0 else 0
            if abs(dd) > 1:
                T2 = swap(T, i); k2 = idx[T2]
                # basis pair (T, T2): b = 1 above diagonal for the smaller index, c = 1 - 1/[d]^2
                if k < k2: M[k, k2] = 1
                else: M[k, k2] = 1 - 1 / qint(dd)**2
        gens.append(M.applyfunc(sp.simplify))
    return gens, d

def check_rel(gens, d):
    h = q - 1/q; I = sp.eye(d); ok = True
    for i, A in enumerate(gens):
        ok &= sp.simplify(A*A - h*A - I) == sp.zeros(d)
        if i + 1 < len(gens):
            B = gens[i+1]; ok &= sp.simplify(A*B*A - B*A*B) == sp.zeros(d)
        for j in range(i + 2, len(gens)):
            ok &= sp.simplify(A*gens[j] - gens[j]*A) == sp.zeros(d)
    return ok


def restrict_shape(T):
    sub = [[x for x in row if x <= 3] for row in T]
    return tuple(len(r) for r in sub if r)

def word(gens, d, letters):
    M = sp.eye(d)
    for i, e in letters:
        M = M * (gens[i] if e > 0 else gens[i].inv())
    return M

E_W = [(0, 1), (1, 1), (0, 1)]

def c2(n, X_letters):
    F_tot = 0; Pn = {}   # tr_n(X p_mu)
    for lam in partitions(n):
        gens, d = block(lam, n)
        y = qint(lam[0] - (lam[1] if len(lam) > 1 else 0) + 1) / (q + 1/q)**n if len(lam) <= 2 else sp.Integer(0)
        if y == 0: continue
        Ts = syt(lam)
        X = word(gens, d, X_letters); W = word(gens, d, E_W)
        F_tot += y * (W * X).trace()
        for k, T in enumerate(Ts):
            mu = restrict_shape(T)
            Pn[mu] = Pn.get(mu, 0) + y * X[k, k]
    # H_3 data
    F1 = 0
    for mu in partitions(3):
        g3, d3 = block(mu, 3)
        y3 = qint(mu[0] - (mu[1] if len(mu) > 1 else 0) + 1) / (q + 1/q)**3 if len(mu) <= 2 else sp.Integer(0)
        if y3 == 0: continue
        trmu_e = word(g3, d3, E_W).trace()
        F1 += (Pn.get(mu, 0) / (y3 * d3)) * y3 * trmu_e
    F1 = sp.factor(sp.simplify(F1)); F2 = sp.factor(sp.simplify(F_tot - F1))
    return F1, F2, sp.factor(sp.simplify(F_tot))

V01 = [(0, 1), (1, -1)]; V12 = [(1, 1), (2, -1)]
res = {}
for n in (3, 4, 5):
    for nm, X in (("V01", V01), ("V12", V12)):
        if nm == "V12" and n < 4: continue
        F1, F2, T = c2(n, X)
        a = sp.simplify(F2 / F1) if F1 != 0 else None
        a1 = sp.simplify(a.subs(q, 1)) if a is not None else None
        res[f"n{n}_{nm}"] = {"F1": str(F1), "F2": str(F2), "tr_eX": str(T), "a_q1": str(a1)}
        print(f"n={n} {nm}: F1={F1} F2={F2} a(1)={a1}")
checks = []
def check(name, ok, detail=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(detail)}); print(("PASS " if ok else "FAIL ") + name, detail)
z = lambda s: sp.simplify(sp.sympify(s)) == 0
check("P1_V01_F2_zero_n3_4_5", all(z(res[f"n{n}_V01"]["F2"]) for n in (3, 4, 5)))
check("P2_V12_n4_eq_n5", z(sp.sympify(res["n4_V12"]["F2"]) - sp.sympify(res["n5_V12"]["F2"])) and z(sp.sympify(res["n4_V12"]["F1"]) - sp.sympify(res["n5_V12"]["F1"])))
check("P3_V12_n4_F2_nonzero", not z(res["n4_V12"]["F2"]), res["n4_V12"]["F2"])
check("P4_n3_V01_F1_matches_FINDINGS", z(sp.sympify(res["n3_V01"]["F1"], locals={"q": q}) - q**3*(q**4+1)/(q**2+1)**2), res["n3_V01"]["F1"])
atomic_write_json("lepton-charge-channel-tower.witness.json",
    _WB.stamp_staleness_metadata({"preregistration": "PREREGISTRATION_C_tower_criterion.md", "results": res, "checks": checks,
     "q0Anchor": "independent", "q0AnchorReason": "exact in Q(q) with q symbolic; evaluated only at q = 1"}, script_path=__file__, engine="sympy", q0_anchor=False),
    indent=1, ensure_ascii=True)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
