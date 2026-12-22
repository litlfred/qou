#!/usr/bin/env python3
"""Pass 9B (preregistered): is the q^-2 derivable from V's spectral data or the Dirac weights?
Exact sympy for every identity; mpmath 50 dps only for the F_req comparison."""
import json, sys, itertools
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()

q = sp.symbols("q", positive=True)
qi = 1 / q
h = q - qi
d2 = q + qi
P = d2 - 2
hb = 1 - qi
Z = lambda e: sp.simplify(e) == 0
bar = lambda e: sp.simplify(e.subs(q, 1 / q))
barinv = lambda e: Z(e - bar(e))
res = {}

# --- 2-dim rep of H3(q) ---
T0 = sp.Matrix([[q, 1], [0, -qi]]); T1 = sp.Matrix([[-qi, 0], [1, q]]); I2 = sp.eye(2)
res["rep_hecke_quadratic"] = all(Z(e) for e in (T0**2 - h*T0 - I2).tolist()[0] + (T0**2 - h*T0 - I2).tolist()[1]
                                 + (T1**2 - h*T1 - I2).tolist()[0] + (T1**2 - h*T1 - I2).tolist()[1])
res["rep_braid_relation"] = (T0*T1*T0 - T1*T0*T1).applyfunc(sp.simplify) == sp.zeros(2)
T1inv = T1.inv().applyfunc(sp.simplify)
V = (T0 * T1inv).applyfunc(sp.simplify)
Vbar_word = (T0.inv() * T1).applyfunc(sp.simplify)     # sigma0^-1 sigma1, image under bar of the word
chi2 = sp.simplify(V.trace()); det2 = sp.simplify(V.det())
res["V_matrix"] = str(V)
res["chi2_V"] = str(sp.factor(chi2)); res["chi2_V_eq_-1-h2"] = Z(chi2 - (-1 - h**2))
res["det2_V"] = str(det2)

# --- S0: class functions of V are bar-invariant ---
chars = {"trivial": q * qi, "sign": (-qi) * (-q), "two": chi2}
S0 = {}
for k, c in chars.items():
    S0[k] = {"value": str(sp.simplify(c)), "bar_invariant": barinv(c)}
S0["two_V_inverse_equal"] = Z(V.inv().trace() - chi2)
S0["two_Vbar_word_at_qinv_equal"] = Z(bar(Vbar_word.trace()) - chi2)   # chi(bar V) = bar chi(V)
S0["det_bar_invariant"] = barinv(det2)
d4 = sp.simplify((q**4 - q**-4) / (q - qi))
qtrV = sp.simplify(d4 * 1 + d2 * chi2)
S0["qtr_V"] = str(sp.factor(qtrV)); S0["qtr_V_eq_[2]"] = Z(qtrV - d2); S0["qtr_bar_invariant"] = barinv(qtrV)
lam = sp.symbols("lam")
S0["charpoly_two"] = str(sp.factor(V.charpoly(lam).as_expr()))
res["S0"] = S0

# --- mechanisms ---
M = {}
lp, lm = q, -qi
M["M1_ratio"] = {"value": str(sp.simplify(lm / lp)), "eq_q^-2": Z(lm / lp - qi**2),
                 "eq_-q^-2": Z(lm / lp + qi**2), "squared": str(sp.simplify((lm / lp)**2)),
                 "squared_eq_q^-2": Z((lm / lp)**2 - qi**2), "bar_image": str(bar(lm / lp)),
                 "open": ["c1 orientation (lam-/lam+ vs lam+/lam-)", "c4 sign"]}
# one-sided vertex W_L = qi*J, W_R = q*J with J^2 = 1, on the Hecke letter T0 in the 2-dim rep
Pp = ((T0 + qi * I2) / d2).applyfunc(sp.simplify); Pm = ((q * I2 - T0) / d2).applyfunc(sp.simplify)
J = (Pp - Pm).applyfunc(sp.simplify)
WL = (Pp * T0.inv() * Pp + Pm * T0 * Pm).applyfunc(sp.simplify)
WR = (Pp * T0 * Pp + Pm * T0.inv() * Pm).applyfunc(sp.simplify)
M["M2_one_sided"] = {"J_sq_eq_1": (J * J).applyfunc(sp.simplify) == I2,
                     "WL_eq_qinvJ": (WL - qi * J).applyfunc(sp.simplify) == sp.zeros(2),
                     "WR_eq_qJ": (WR - q * J).applyfunc(sp.simplify) == sp.zeros(2),
                     "WL_sq_eq_q^-2": (WL * WL - qi**2 * I2).applyfunc(sp.simplify) == sp.zeros(2),
                     "WL_WR_eq_1": (WL * WR - I2).applyfunc(sp.simplify) == sp.zeros(2),
                     "WR_sq": "q^2",
                     "open": ["c1 chirality bit L vs R (bar swaps them)",
                              "c3 count 2 = the two vertices of the pass-4 virtual pair (reading)"]}
nP = d2; nV2 = sp.sqrt(sp.expand(chi2**2 - 4))
M["M3_projector_norms"] = {"hecke_normaliser": str(nP), "hecke_bar_invariant": barinv(nP),
                           "V_gap_sq": str(sp.factor(chi2**2 - 4)), "V_gap_sq_bar_invariant": barinv(chi2**2 - 4),
                           "contains_q^-2": False, "verdict": "fails"}
M4 = {"det": str(det2), "trace": str(sp.factor(chi2)), "det_over_trace": str(sp.factor(det2 / chi2)),
      "trace_over_[2]": str(sp.factor(chi2 / d2)), "trace_over_qdim_block": str(sp.factor(d2 * chi2 / d2))}
M4["all_bar_invariant"] = all(barinv(e) for e in (det2, chi2, det2 / chi2, chi2 / d2))
M4["any_eq_q^-2"] = any(Z(e - qi**2) for e in (det2, chi2, det2 / chi2, chi2 / d2))
M["M4_spin_half_block"] = M4
M["M5_closure_framing"] = {"writhe_V": 0, "factor": "a^0 = 1", "eq_q^-2": False,
                           "note": "framing correction of the closure of V is trivial; qtr(V) = [2] (unknot)"}
c = sp.symbols("c")
sol = sp.solve([c * 1 - qi, c * (-h) - hb], c, dict=True)
M["M6_dirac"] = {"X2_weight": str(qi**2), "weights_sum_1": Z(qi**2 + 2 * qi * hb + hb**2 - 1),
                 "Y2_weight": str(sp.factor(hb**2)), "bar_X2": str(bar(qi**2)),
                 "V_split_matches_dirac_split_by_one_scalar": bool(sol),
                 "residual_if_c=q^-1": str(sp.factor(-h * qi - hb)),
                 "open": ["c2 component X^2 (vs full D^2 = 1 or Y^2)", "c1 handedness (bar D has q)"]}
ev2 = [sp.simplify(e) for e in V.eigenvals()]
M["M7_block_eigenvalues"] = {"spin_3/2": "1", "spin_1/2": [str(e) for e in ev2],
                             "product": str(sp.simplify(ev2[0] * ev2[1])),
                             "ratio_bar_check": barinv(sp.simplify(ev2[0] / ev2[1] + ev2[1] / ev2[0])),
                             "eq_q^-2_any": any(Z(e - qi**2) for e in ev2 + [1])}
M["C_control_sigma0sigma1_sign_char"] = {"value": str(sp.simplify((-qi) ** 2)),
                                          "note": "excluded by the photon ruling; not a candidate"}
res["mechanisms"] = M

# --- decoy family (comparison only) ---
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = mp.mpf(str(q_at()))
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Freq = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
strand = ((q0 + 1 / q0) / 2) ** 3
hb0 = 1 - 1 / q0; d20 = q0 + 1 / q0
seen = {}
for a, b, cc, d in itertools.product(range(-4, 5), range(-2, 3), range(-1, 2), range(-2, 3)):
    key = sp.simplify(q**a * d2**b * hb**cc * (1 + hb)**d)
    if key in seen: continue
    val = q0**a * d20**b * hb0**cc * (1 + hb0)**d * strand
    seen[key] = ((a, b, cc, d), val / Freq - 1)
hits = [(str(k), v[0], mp.nstr(100 * v[1], 6)) for k, v in seen.items() if abs(v[1]) <= mp.mpf("1e-4")]
near10 = sum(1 for v in seen.values() if abs(v[1]) <= mp.mpf("0.1"))
near1 = sorted(((abs(v[1]), str(k)) for k, v in seen.items()))[:8]
res["decoy"] = {"N_raw": 9 * 5 * 3 * 5, "N_distinct": len(seen), "hits_0.01pct": hits,
                "other_hits": len([x for x in hits if x[1] != (-2, 0, 0, 0)]),
                "within_10pct": near10, "chance_estimate": float(near10 * 1e-3),
                "nearest8": [(k, mp.nstr(100 * r, 5) + " %") for r, k in near1]}
res["F_req"] = mp.nstr(Freq, 12); res["q0"] = mp.nstr(q0, 15)
res["kappa_needed"] = mp.nstr((Freq * q0**2 - 1) / (d20 - 2), 10)
res["qinv2_strand_residual_pct"] = mp.nstr(100 * (q0**-2 * strand / Freq - 1), 6)
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
