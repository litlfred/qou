#!/usr/bin/env python3
"""Neutron-mass offset decomposition (preregistered in PREREGISTRATION.md). Scope (a). mpmath only."""
import json, random, sys, warnings
from pathlib import Path
warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import derived_masses as dm
import qbeta.qbeta_e0 as e0
import qou_substrate.constants as C
import m_p_substrate_identity_50dps as ident
from q_parameter import vol_4_1_at

mpf = mp.mpf
q = dm._q_0()
me = mpf(C.M_E_MEV_STR); mn = mpf(C.M_N_MEV_STR); mpr = mpf(C.M_P_MEV_STR)
Qt = mn - mpr - me                       # comparison number only
Qs = dm.q_beta_scored_mev(q, me)
Fr = Qt / Qs
out = {"q0": str(q), "Q_target": mp.nstr(Qt, 15), "Q_scored": mp.nstr(Qs, 15), "F_req": mp.nstr(Fr, 12)}
res = {}

# P0 ------------------------------------------------------------------
mu = me * vol_4_1_at(50) / ((q - 1) / q) ** 2
mp_pred = 2 * mu * ident.F_Bor(q) - 12 * me
mn_pred = mp_pred + Qs + me
d_n = mn_pred - mn
res["P0"] = {"m_p_pred": mp.nstr(mp_pred, 15), "m_p_residual_MeV": mp.nstr(mp_pred - mpr, 5),
             "d_n_MeV": mp.nstr(d_n, 10), "d_n_ppm": mp.nstr(d_n / mn * 1e6, 8),
             "d_n_minus_Qexcess": mp.nstr(d_n - (Qs - Qt), 5), "held": abs(d_n - (Qs - Qt)) < mpf("1e-5")}

# P1 ------------------------------------------------------------------
eps = abs(dm.eps_flavour_v3(q)); ps = dm.eps_flavour_v3_per_state(q) / dm.eps_flavour_v3(q)
E0o = me / (q * (q - 1)); hb = 1 - 1 / q
tower = 1 / (1 - hb ** 2); u = e0.u1_class_factor(q)
terms = {"ln |eps_flavour(V3)|": mp.log(eps), "ln per-state factor [2]^3/3": mp.log(ps),
         "ln order-zero E0/m_e = -ln(q(q-1))": mp.log(E0o / me), "ln tower 1/(1-hbar^2)": mp.log(tower),
         "ln 1/u (class unit)": mp.log(1 / u)}
tot = sum(terms.values())
res["P1"] = {"terms": {k: mp.nstr(v, 10) for k, v in terms.items()}, "sum": mp.nstr(tot, 20),
             "ln(Q/m_e)": mp.nstr(mp.log(Qs / me), 20), "diff": mp.nstr(tot - mp.log(Qs / me), 3),
             "ln F_req": mp.nstr(mp.log(Fr), 10), "held": abs(tot - mp.log(Qs / me)) < mpf("1e-30")}

# step grid ------------------------------------------------------------
def grid(qq):
    Dp, Dm, h = qq - 1, 1 - 1 / qq, qq - 1 / qq
    steps = {"D+ forward": Dp, "D- backward (Planck tick)": Dm, "h two-sided": h,
             "harmonic D+D-/h": Dp * Dm / h, "geometric sqrt(D+D-)": mp.sqrt(Dp * Dm)}
    hbq = 1 - 1 / qq
    t = 1 / (1 - hbq ** 2); uu = qq * (qq + 1) / (qq ** 4 + 1)
    forms = {"order-zero": 1, "tower-summed": t, "class-unit": 1 / uu, "canonical": t / uu}
    return {(f, s): fv * Dp / sv for f, fv in forms.items() for s, sv in steps.items()}
# multiplier relative to canonical E0 = E0(form,step)/E0(canonical,D+)
can = grid(q)[("canonical", "D+ forward")]
mult = {k: v / can for k, v in grid(q).items()}
def within(m, F, tol=mpf("0.01")):  # resulting Q within 1 % of target
    return abs(m * Qs / Qt - 1) < tol
hits = [k for k, m in mult.items() if within(m, Fr)]
rnd = random.Random(1); nhit = 0; N = 20000
for _ in range(N):
    qq = mpf(1.02 + 0.48 * rnd.random())
    g = grid(qq); c = g[("canonical", "D+ forward")]
    # random target factor in the same log-range as F_req neighbourhood: hits vs fixed F_req
    nhit += sum(1 for v in g.values() if abs(v / c * mpf(0)+ (v / c) / Fr - 1) < mpf("0.01"))
res["P2"] = {"n_cells": len(mult), "best": [(mp.nstr(d, 12), k) for d, k in sorted(((abs(m / Fr - 1), k) for k, m in mult.items()))[:4]],
             "hits_within_1pct": [list(h) for h in hits], "null_hits_per_q": nhit / N,
             "multipliers": {f"{a}|{b}": mp.nstr(m, 6) for (a, b), m in mult.items()}}

# P3 -------------------------------------------------------------------
dQ = Qt - Qs
cands = {}
import canonical_mass as cm
cands["raw all-pairs insertion (derived, comparison-only in corpus)"] = (cm.delta_em_charge_insertion_mev("all_pairs"), "derived")
cands["raw adjacent insertion (not braid covariant)"] = (cm.delta_em_charge_insertion_mev("adjacent"), "derived")
for name, v in {"H-cell + cloud, c-free x measured split (PR 11052)": "-0.551", "contact nucleon (PR 11085)": "-0.609",
                "contact strands (PR 11085)": "-0.648", "contact both (PR 11085)": "-0.716",
                "H-cell pair-only c-free x measured split (PR 10962)": "-0.367"}.items():
    cands[name] = (mpf(v), "EMPIRICAL (uses measured split; recorded in memory, not re-run)")
p3 = {}
for k, (v, tag) in cands.items():
    after = Qs + v
    p3[k] = {"shift_MeV": mp.nstr(v, 6), "tag": tag, "Q_after": mp.nstr(after, 8),
             "vs_target_pct": mp.nstr((after / Qt - 1) * 100, 5), "closes_1pct": abs(after / Qt - 1) < mpf("0.01"),
             "fraction_of_needed": mp.nstr(v / dQ, 5)}
alpha = mpf(1) / mpf("137.035999177")
res["P3"] = {"needed_shift_MeV": mp.nstr(dQ, 8), "needed_over_m_e": mp.nstr(dQ / me, 6), "needed_over_E0": mp.nstr(dQ / e0.canonical(q=q, m_e=me), 6),
             "needed_over_alpha_hbar_c_over_lambda_pi (lambda_pi=1.4 fm, hbar c=197.327)": mp.nstr(dQ / (alpha * mpf("197.3269804") / mpf("1.4")), 5),
             "candidates": p3, "closed_loop_self_energy": "UNQUANTIFIED: needs a core radius, no corpus q-function supplies it (PR 10978)"}

# P4 -------------------------------------------------------------------
gam = (1 + 1 / q) / 2; lam = mp.log(q)
net = {}
for k in range(-4, 5):
    net[f"gamma^{k}"] = gam ** k
net.update({"ln q / pi": lam / mp.pi, "tanh(ln q /2)": mp.tanh(lam / 2), "tanh(ln q)": mp.tanh(lam),
            "1/[2]_q": 1 / (q + 1 / q), "4/[2]_q^2 (=sech^2)": 4 / (q + 1 / q) ** 2, "2/[2]_q": 2 / (q + 1 / q),
            "1/q": 1 / q, "1/q^2": 1 / q ** 2, "1 - hbar_q": 1 / q, "1-hbar_q^2": 1 - hb ** 2, "1 - 2 hbar_q": 1 - 2 * hb})
p4 = {k: {"mult": mp.nstr(v, 6), "Q_after": mp.nstr(v * Qs, 6), "vs_target_pct": mp.nstr((v * Qs / Qt - 1) * 100, 4),
          "hit": abs(v * Qs / Qt - 1) < mpf("0.01")} for k, v in net.items()}
# null: fraction of random log-uniform multipliers in [0.3,3] that land in the 1% window
span = mp.log(3) - mp.log(mpf("0.3"))
null_per_cand = 2 * mpf("0.01") / span
res["P4"] = {"gamma": mp.nstr(gam, 10), "candidates": p4, "n": len(net),
             "hits": [k for k, v in p4.items() if v["hit"]], "null_hits_expected": mp.nstr(len(net) * null_per_cand, 12)}

# P5 -------------------------------------------------------------------
# First-order (closed-form) inverse: d ln Q / d ln q from a log difference, then
# q' = q (Qt/Qs)^(1/slope). No root finder; the second-order error is stated in the audit.
slope = (mp.log(dm.q_beta_scored_mev(q * mpf("1.0001"), me)) - mp.log(Qs)) / mp.log(mpf("1.0001"))
qs = q * (Qt / Qs) ** (1 / slope)
def mp_at(x):
    return 2 * me * vol_4_1_at(50) / ((x - 1) / x) ** 2 * ident.F_Bor(x) - 12 * me
res["P5"] = {"method": "first-order closed form, no root finder", "q_star": mp.nstr(qs, 12), "dq_over_q_pct": mp.nstr((qs / q - 1) * 100, 6),
             "dlnQ_dlnq": mp.nstr(slope, 6),
             "m_p_at_q_star_MeV": mp.nstr(mp_at(qs), 12), "m_p_shift_ppm": mp.nstr((mp_at(qs) / mp_at(q) - 1) * 1e6, 8),
             "pin_can_absorb": abs(mp_at(qs) / mp_at(q) - 1) < mpf("1e-6")}
out["results"] = res
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps(out, indent=1, default=str))
