#!/usr/bin/env python3
"""Excited-electron model, pass 4 (preregistered in PREREGISTRATION.md). Scope (a).

Step 0: exact Hecke H_3(q) arithmetic in the T_w basis. Step 3: comparison-only scoring
(bound beta- table by the vertex_variants_impact method; tau_n phase-space sensitivity).
Run from the repo root with PYTHONPATH=tools/qou-substrate/python:computations.
"""
import json, statistics as st, sys
from itertools import permutations
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()

# ---------- Step 0: H_3(q), T_s^2 = h T_s + 1 ----------
q = sp.symbols("q", positive=True); h = q - 1 / q
def act(i, w):  # s_i * w on permutations of (0,1,2) as tuples (one-line)
    w = list(w); w[i], w[i + 1] = w[i + 1], w[i]; return tuple(w)
def length(w): return sum(1 for a in range(3) for b in range(a + 1, 3) if w[a] > w[b])
def left_mul(i, x):  # T_{s_i} * x, x: dict perm->coeff; left mult swaps values? use word convention below
    out = {}
    for w, c in x.items():
        sw = tuple(w[k] if w[k] not in (i, i + 1) else (i + 1 if w[k] == i else i) for k in range(3))
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c; out[sw] = out.get(sw, 0) + c
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}
e = (0, 1, 2)
def word(*idx):  # T_{i1} T_{i2} ... as element
    x = {e: sp.Integer(1)}
    for i in reversed(idx): x = left_mul(i, x)
    return x
def mul(x, y):
    out = {}
    for w, c in x.items():
        # express T_w as a reduced word: find word by bubble
        red = reduced_word(w)
        z = dict(y)
        for i in reversed(red): z = left_mul(i, z)
        for k, v in z.items(): out[k] = out.get(k, 0) + c * v
    return {k: sp.factor(sp.simplify(v)) for k, v in out.items() if sp.simplify(v) != 0}
WORDS = {}
for idx in [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]:
    WORDS[list(word(*idx).keys())[0]] = idx
def reduced_word(w): return WORDS[w]
def add(x, y, cy=1):
    out = dict(x)
    for k, v in y.items(): out[k] = out.get(k, 0) + cy * v
    return {k: sp.factor(sp.simplify(v)) for k, v in out.items() if sp.simplify(v) != 0}
name = {k: "T" + ("".join(map(str, v)) or "e") for k, v in WORDS.items()}
T0, T1, T01 = word(0), word(1), word(0, 1)
T1inv = add(T1, {e: -h}) # T1^-1 = T1 - h
V = mul(T0, T1inv)
V2 = mul(V, V); V3 = mul(V2, V)
show = lambda x: {name[k]: str(v) for k, v in x.items()}
eword = list(word(0, 1, 0).keys())[0]
step0 = {"V": show(V), "V^2": show(V2), "V^3": show(V3),
         "coef_electron_in_V": str(V.get(eword, 0)), "coef_electron_in_V2": str(V2.get(eword, 0)),
         "coef_electron_in_V3": str(sp.factor(V3.get(eword, 0))),
         "V_eq_T01_minus_hT0": add(V, add(T01, T0, -h), -1) == {}}

# ---------- Step 3 ----------
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at(); P = q0 + 1 / q0 - 2; two = q0 + 1 / q0
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E; mpv, mnv = mp.mpf(str(MP)), mp.mpf(str(MN))
Qt = mnv - mpv - me; Fr = Qt / Q0
variants = {"scored": mp.mpf(1), "q^-2": q0**-2, "q^-2([2]/2)^2 (kappa 1, product)": q0**-2 * (two / 2)**2,
            "q^-2([2]/2)^3 (kappa 3/2)": q0**-2 * (two / 2)**3, "q^-2(q^2+q^-2)/2 (kappa 2, composed)": q0**-2 * (q0**2 + q0**-2) / 2}
rows = json.load(open(ROOT / "computations/mass-table-comprehensive.witness.json"))["data"]["rows"]
R = {(int(r["Z"]), int(r["N"])): r for r in rows}
ame = json.load(open(ROOT / "computations/data/ame2020.json"))
ame = ame if isinstance(ame, list) else next(v for v in ame.values() if isinstance(v, list))
tr = []
for a in ame:
    z, n = int(a["Z"]), int(a["N"])
    if a.get("beta_decay_energy_estimated") or a.get("beta_decay_energy_keV") is None: continue
    qq = mp.mpf(str(a["beta_decay_energy_keV"])) / 1000
    if qq > mp.mpf("0.01") and (z, n) in R and (z + 1, n - 1) in R and n >= 2 and z >= 1: tr.append((z, n, qq))
def fermi(D):  # no-Coulomb Fermi integral ∫_1^W0 w·p·(W0−w)² dw, closed form (no quadrature)
    W0 = D / me
    p0 = mp.sqrt(W0**2 - 1)
    return p0 * (2 * W0**4 - 9 * W0**2 - 8) / 60 + W0 * mp.log(W0 + p0) / 4
Dexp = mnv - mpv; fexp = fermi(Dexp)
s3 = {}
for k, f in variants.items():
    dm = Q0 * (f - 1); rel = []
    for z, n, qq in tr:
        a, b = R[(z, n)].get("m_ruled_MeV"), R[(z + 1, n - 1)].get("m_ruled_MeV")
        if a in (None, "") or b in (None, ""): continue
        rel.append(abs(mp.mpf(str(a)) - mp.mpf(str(b)) - me + dm - qq) / qq * 100)
    D = mpv + me + Q0 * f - mpv  # Delta = m_n - m_p with m_p pinned
    s3[k] = {"F": mp.nstr(f, 10), "vs_F_req_pct": mp.nstr((f / Fr - 1) * 100, 6),
             "beta_ruled_mean_pct": float(sum(rel) / len(rel)), "beta_ruled_median_pct": float(st.median(rel)), "n": len(rel),
             "Delta_MeV": mp.nstr(D, 10), "tau_n_shift_pct_if_Delta_from_cell": mp.nstr((fexp / fermi(D) - 1) * 100, 6)}
med = [v["beta_ruled_median_pct"] for k, v in s3.items() if k != "scored"]
out = {"step0": step0, "P_at_q0": mp.nstr(P, 12), "F_req": mp.nstr(Fr, 12),
       "kappa_needed": mp.nstr((Fr * q0**2 - 1) / P, 8), "step3": s3,
       "beta_median_spread_pts": max(med) - min(med),
       "dlnf_dlnDelta": mp.nstr(mp.diff(lambda x: mp.log(fermi(x)), Dexp) * Dexp, 6)}
_awj(HERE / "result.json", out, indent=1, default=str)
print(json.dumps(out, indent=1, default=str))

# ---------- Step 0b (added after the run; reported as found): where the electron word sits term by term ----------
raise2 = mul(T01, T01)
mixed = add(mul(T01, T0), mul(T0, T01))
mixed = {k: sp.factor(-h * v) for k, v in mixed.items()}
lower2 = {k: sp.factor(h**2 * v) for k, v in mul(T0, T0).items()}
out["step0b_V2_terms"] = {"raise^2 (T01 T01)": show(raise2), "mixed -h(T01 T0 + T0 T01)": show(mixed),
                          "lower^2 h^2 T0 T0": show(lower2),
                          "electron coef: raise^2, mixed, lower^2": [str(raise2.get(eword, 0)), str(mixed.get(eword, 0)), str(lower2.get(eword, 0))]}
_awj(HERE / "result.json", out, indent=1, default=str)
print(json.dumps(out["step0b_V2_terms"], indent=1, default=_mpfj))
