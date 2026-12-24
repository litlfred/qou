#!/usr/bin/env python3
"""Centre split of the lepton photon response: muon, tau, and n = 4 (PREREGISTRATION_B).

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
from qou_substrate.witness import atomic_write_json  # noqa: E402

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

checks = []
def check(name, ok, detail=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(detail)})
    print(("PASS " if ok else "FAIL ") + name, detail)

def setup(n):
    B = {}
    for lam in partitions(n):
        gens, d = block(lam, n)
        check(f"relations_n{n}_{lam}", check_rel(gens, d))
        y = qint(lam[0] - (lam[1] if len(lam) > 1 else 0) + 1) / (q + 1/q)**n if len(lam) <= 2 else sp.Integer(0)
        B[lam] = (gens, d, sp.simplify(y))
    s = sp.simplify(sum(d * y for _, d, y in B.values()) - 1)
    check(f"trace_normalised_n{n}", s == 0)
    return B

def word(gens, d, letters):
    M = sp.eye(d)
    for i, e in letters:
        M = M * (gens[i] if e > 0 else gens[i].inv())
    return M

WORDS = {"electron": [(0, 1), (1, 1), (0, 1)],
         "muon": [(0, 1)] * 4 + [(1, -1)],
         "tau": [(0, 1)] * 6 + [(1, -1)]}

def split(B, wl, a, b):
    chans = {f"s{a}": [(a, 1)], f"s{b}": [(b, 1)], "V": [(a, 1), (b, -1)]}
    out = {}
    for cn, cl in chans.items():
        F1 = 0; F2 = 0; full = 0
        for lam, (gens, d, y) in B.items():
            W = word(gens, d, wl); X = word(gens, d, cl); c = X.trace() / d
            F1 += y * (W * c).trace(); F2 += y * (W * (X - c * sp.eye(d))).trace()
            full += y * (W * X).trace()
        F1, F2, full = sp.factor(sp.simplify(F1)), sp.factor(sp.simplify(F2)), sp.factor(sp.simplify(full))
        a1 = sp.simplify((F2 / F1).subs(q, 1)) if F1 != 0 else None
        out[cn] = {"tr_eX": str(full), "F1": str(F1), "F2": str(F2),
                   "a": str(sp.factor(sp.simplify(F2 / F1))) if F1 != 0 else None, "a_q1": str(a1)}
    return out

res = {}
B3 = setup(3)
for w in ("electron", "muon", "tau"):
    r = split(B3, WORDS[w], 0, 1); res[f"n3_{w}_photon01"] = r
    print(f"n=3 {w}:", {k: (v['F2'], v['a_q1']) for k, v in r.items()})
B4 = setup(4)
for w in ("electron", "muon", "tau"):
    for (a, b) in ((0, 1), (1, 2)):
        r = split(B4, WORDS[w], a, b); res[f"n4_{w}_photon{a}{b}"] = r
        print(f"n=4 {w} photon on ({a},{b}):", {k: (v['F2'], v['a_q1']) for k, v in r.items()})

# Markov consistency: tr_4 on H_3 words equals tr_3
for w in ("electron", "muon", "tau"):
    t3 = res[f"n3_{w}_photon01"]["V"]["tr_eX"]; t4 = res[f"n4_{w}_photon01"]["V"]["tr_eX"]
    check(f"markov_tr4_eq_tr3_{w}_V", sp.simplify(sp.sympify(t3) - sp.sympify(t4)) == 0)

isz = lambda s: sp.simplify(sp.sympify(s)) == 0
check("P1_muon_n3_V_F2_nonzero", not isz(res["n3_muon_photon01"]["V"]["F2"]), res["n3_muon_photon01"]["V"]["F2"])
check("P1_tau_n3_V_F2_nonzero", not isz(res["n3_tau_photon01"]["V"]["F2"]), res["n3_tau_photon01"]["V"]["F2"])
check("P2_electron_n4_V01_F2_nonzero", not isz(res["n4_electron_photon01"]["V"]["F2"]), res["n4_electron_photon01"]["V"]["F2"])
p3 = all(not isz(v["F2"]) for key, r in res.items() for cn, v in r.items() if cn != "V")
check("P3_single_letters_always_noncentral", p3)

atomic_write_json("lepton-charge-channel-words.witness.json",
                  {"preregistration": "PREREGISTRATION_B_more_words.md", "results": res, "checks": checks,
                   "q0Anchor": "independent",
                   "q0AnchorReason": "exact in Q(q) with q symbolic; evaluated only at q = 1; never reads q0"},
                  indent=1, ensure_ascii=True)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)} (a FAIL on a P-check is a recorded outcome)")
