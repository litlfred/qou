"""Heavy asymmetry A-shape: per-term c2*A decomposition, Coulomb radius, derived Weyl symmetry-surface bracket. Trials in PREREGISTRATION.md.
Scope (a) diagnostic; AME2020 comparison side only; nothing wired. mpmath 30 dps, no float64 arithmetic."""
import os, sys, json
from collections import defaultdict
HERE = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(COMP, "..", "tools", "qou-substrate", "python"), os.path.join(COMP, "..", "tools", "pyhecke", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from coulomb_energy import HBAR_C_MEV_FM, R0_FM, cell_coefficient
F = lambda x: mp.mpf(str(x))
rows = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json")))["rows"]
summ = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summary"]
m_n = (F(summ["m_p_pred_MeV"]) + F(summ["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2 * R0_FM      # as pauli_ladder_conditional
eps_F = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * m_n * r0 ** 2); AKIN = eps_F / 3
Q0SQ = cell_coefficient("q0sq")
R = []
for r in rows:
    Z, N = r["Z"], r["N"]; A = Z + N
    if A < 16: continue
    e = F(r["edge_unc"]) / 2; f = F(r["face"]); t = F(r["tet"]); h = F(r["hinge"]); C = F(r["Cc"])
    R.append(dict(Z=Z, N=N, A=A, edge=e, face=f, tet=t, hinge=h, C=C, S=e + f + t + h, B=F(r["Bame"])))
def lsq(cols, ys):
    k = len(cols); M = mp.matrix(k, k); v = mp.matrix(k, 1)
    for i in range(k):
        for j in range(k): M[i, j] = mp.fsum(a * b for a, b in zip(cols[i], cols[j]))
        v[i] = mp.fsum(a * b for a, b in zip(cols[i], ys))
    return mp.lu_solve(M, v)
med = lambda xs: sorted(xs)[len(xs) // 2]
chains = defaultdict(list)
for r in R:
    if r["A"] % 2: chains[r["A"]].append(r)
def c2A(ch, ys, extra=False):
    tz = [F(r["N"] - r["Z"]) / 2 for r in ch]; one = [mp.mpf(1)] * len(ch)
    cols = [one, tz, [x * x for x in tz]] + ([[abs(x) for x in tz]] if extra else [])
    b = lsq(cols, ys); return b[2] * ch[0]["A"], (b[3] if extra else None)
BANDS = ((16, 40), (41, 90), (91, 150), (151, 250), (65, 250))
TERMS = ("edge", "face", "tet", "hinge", "S")
CELLS = {"q0sq": Q0SQ, "one": mp.mpf(1), "fcc0.829": mp.mpf("0.829")}   # FCC packing 0.829 as cited in coulomb_energy.py; not fitted
per = []
for A, ch in sorted(chains.items()):
    if len(ch) < 4: continue
    d = dict(A=A)
    for k in TERMS: d[k] = c2A(ch, [r[k] for r in ch])[0]
    d["negC"] = c2A(ch, [-r["C"] for r in ch])[0]
    for cn, c in CELLS.items():
        d["ame_" + cn] = c2A(ch, [r["B"] + r["C"] * Q0SQ / c for r in ch])[0]       # AME strong part with the Coulomb of cell c added back
        d["negC_" + cn] = c2A(ch, [-r["C"] * Q0SQ / c for r in ch])[0]
    d["lad"] = -4 * AKIN
    per.append(d)
out = {"a_kin_MeV": mp.nstr(AKIN, 10), "eps_F_MeV": mp.nstr(eps_F, 10), "n_chains": len(per), "cells": {k: mp.nstr(v, 8) for k, v in CELLS.items()}}
bands = {}
for lo, hi in BANDS:
    s = [d for d in per if lo <= d["A"] <= hi]
    if not s: continue
    b = {"n": len(s), "medA": med([d["A"] for d in s])}
    for k in list(TERMS) + ["negC"] + ["ame_" + c for c in CELLS] + ["negC_" + c for c in CELLS]: b[k] = mp.nstr(med([d[k] for d in s]), 5)
    b["post_ladder_leftover_q0sq"] = mp.nstr(med([d["ame_q0sq"] - d["S"] - d["lad"] + 0 for d in s]), 5)  # AME strong - (S + ladder); Coulomb added back so the base S is compared
    for c in CELLS: b["leftover_" + c] = mp.nstr(med([d["ame_" + c] - d["S"] - d["lad"] for d in s]), 5)
    bands[f"{lo}-{hi}"] = b
out["D1_D3_bands"] = bands
# D2 cusp on straddling chains (A<=80), basis [1,Tz,Tz^2,|Tz|]
cusp = []
for A, ch in sorted(chains.items()):
    tz = [F(r["N"] - r["Z"]) / 2 for r in ch]
    if len(ch) < 6 or min(tz) >= 0 or A > 80: continue
    d = {}
    for k in TERMS + ("negC",):
        ys = [(-r["C"] if k == "negC" else r[k]) for r in ch]; _, cu = c2A(ch, ys, True); d[k] = cu
    _, d["ame"] = c2A(ch, [r["B"] + r["C"] for r in ch], True)
    cusp.append(d)
out["D2_cusp_median"] = {k: mp.nstr(med([d[k] for d in cusp]), 5) for k in (list(TERMS) + ["negC", "ame"])}; out["D2_n"] = len(cusp)
# D4 Weyl bracket: n and p in an FCC ball at the ladder density, g=2, finite-size level law N = 2[V k^3/6pi^2 - sig S k^2/16 pi], sig=+1 Dirichlet, -1 Neumann
rho = mp.sqrt(2) / (mp.mpf(3) / 2 * R0_FM) ** 3
def curv(Nn, V, S, sig):   # E''(N)=dEps/dN = (hbar^2 k/m)/(dN/dk)
    c3 = V / (3 * mp.pi ** 2); c2 = sig * S / (8 * mp.pi)           # c3 k^3 - c2 k^2 = N: closed-form (Cardano) root, no root-find
    P = -c2 ** 2 / (3 * c3 ** 2); Qd = -2 * c2 ** 3 / (27 * c3 ** 3) - Nn / c3; D = Qd ** 2 / 4 + P ** 3 / 27
    assert D > 0                                                    # one real root
    rc = lambda x: mp.sign(x) * mp.cbrt(abs(x))
    kk = rc(-Qd / 2 + mp.sqrt(D)) + rc(-Qd / 2 - mp.sqrt(D)) + c2 / (3 * c3)
    dN = 2 * (V * kk ** 2 / (2 * mp.pi ** 2) - sig * S * kk / (8 * mp.pi))
    return HBAR_C_MEV_FM ** 2 / m_n * kk / dN
g = {}
for A in (30, 60, 90, 120, 150, 200, 250):
    V = A / rho; Rb = (3 * V / (4 * mp.pi)) ** (mp.mpf(1) / 3); S = 4 * mp.pi * Rb ** 2
    base = curv(mp.mpf(A) / 2, V, S, 0)
    g[A] = {"Dirichlet": mp.nstr(curv(mp.mpf(A) / 2, V, S, 1) / base, 6), "Neumann": mp.nstr(curv(mp.mpf(A) / 2, V, S, -1) / base, 6)}
out["D4_g_ratio"] = g
d4 = {}
for lo, hi in BANDS:
    s = bands.get(f"{lo}-{hi}")
    if not s: continue
    A = s["medA"]; V = A / rho; Rb = (3 * V / (4 * mp.pi)) ** (mp.mpf(1) / 3); S = 4 * mp.pi * Rb ** 2; base = curv(mp.mpf(A) / 2, V, S, 0)
    lo_left = mp.mpf(s["leftover_q0sq"])
    row = {"leftover": s["leftover_q0sq"]}
    for nm, sg in (("Dirichlet", 1), ("Neumann", -1)):
        delta = -4 * AKIN * (curv(mp.mpf(A) / 2, V, S, sg) / base - 1); row[nm + "_delta"] = mp.nstr(delta, 5); row[nm + "_frac_of_leftover"] = mp.nstr(delta / lo_left, 4)
    d4[f"{lo}-{hi}"] = row
out["D4_vs_leftover"] = d4
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json, _mpf_strict_json_default as _mj
w = {"probe": "heavy_asymmetry_a_shape", "data": out, "scriptFile": os.path.basename(__file__), "status": "diagnostic scope (a); preregistered; nothing wired; shell excluded; odd A; Coulomb column = corpus c=q0^2 unless stated"}
_WB.stamp_staleness_metadata(w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="evaluator at q_at, proton pin (rows from binding_error_budget)")
atomic_write_json(os.path.join(HERE, "heavy-asymmetry-a-shape.witness.json"), w)
print(json.dumps(out, indent=1, default=_mj))
