#!/usr/bin/env python3
"""EXPLORATORY probe (see PREREGISTRATION.md): T1, T2 (algebra) and T3 (N47 mechanism B as a function of g_rho).

The measured rho mass appears only in candidate K0, as a comparison row.
"""
import json
import sys
from pathlib import Path

import sympy as sp
from flint import arb, ctx

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations" / "nuclear"))
from n47_fcc_two_pion_and_touching_bag_probe import (  # noqa: E402
    eval_fcc_two_yukawa_arb,
    generate_fcc_shells_exact,
)

ctx.dps = 40


def load(rel):
    return json.loads((ROOT / "computations" / rel).read_text())["data"]


# --- T1: the relations for arbitrary g at fixed f -------------------------------------------------
g, f, P = sp.symbols("g f P", positive=True)  # P stands for pi
s = sp.sqrt(2)
FA, FV, mr, ma = f, s * f, s * g * f, 2 * g * f
t1 = {
    "WSR1": FV**2 - FA**2 - f**2,
    "WSR2": mr**2 * FV**2 - ma**2 * FA**2,
    "split": ma**2 - 2 * mr**2,
    "VMD": g * FV - mr,
    "KSRF": mr**2 - 2 * g**2 * f**2,
}
t1 = {k: str(sp.simplify(v)) for k, v in t1.items()}

# --- T2: sharp-onset duality, N_c = 3. First moment gives s0, third moments give the condensates -----
# V: 2 FV^2 - (4/3) c s0 = 0,  V3: 2 FV^2 mr^4 - (4/9) c s0^3 = -28 X,  A3: 2 FA^2 ma^4 - (4/9) c s0^3 = 44 X
c = sp.Rational(3) / (16 * P**2)
s0 = sp.solve(2 * FV**2 - sp.Rational(4, 3) * c * sp.Symbol("s0"), sp.Symbol("s0"))[0]
V3 = 2 * FV**2 * mr**4 - sp.Rational(4, 9) * c * s0**3
A3 = 2 * FA**2 * ma**4 - sp.Rational(4, 9) * c * s0**3
cond = sp.factor(sp.simplify(44 * V3 + 28 * A3))
g4 = [r for r in sp.solve(cond, g) if r.is_positive]
nda = {"V3/f^6": str(sp.simplify(V3.subs(g, 2 * P) / f**6)), "A3/f^6": str(sp.simplify(A3.subs(g, 2 * P) / f**6)),
       "44*V3+28*A3 (over f^6)": str(sp.simplify(cond.subs(g, 2 * P) / f**6))}
t2 = {"s0": str(sp.simplify(s0)), "g_rho^2 from duality": str(sp.simplify(g4[0] ** 2)),
      "m_rho^2/(4 pi f)^2": str(sp.nsimplify(sp.simplify(2 * g4[0] ** 2 / (16 * P**2)))), "at g = 2 pi": nda}

# --- T3 -----------------------------------------------------------------------------------------
atlas = load("master-atlas-80dps.witness.json")["observables"]
scp = load("standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json")
ga = load("standard_model/nucleon-two-body-pion-cloud-moments.witness.json")
pi = arb.pi()
hc = arb("6.62607015e-34") / (2 * pi) * arb("299792458") / (arb("1.602176634e-19") * arb("1e6")) * arb("1e15")
mpi, mp_ = arb(atlas["m_pi_pm_MeV"]["pred"]), arb(atlas["m_p_MeV"]["pred"])
fpi = arb(scp["u1a_topological_anomaly_and_eta_etap_nonet"]["f_pi_qou_hbar_q_Mp_MeV_85dps"])
gA = arb(ga["headline_before_after_summary"]["protected_g_A_borromean_m3"])
Cpi = ((gA * mpi) / (2 * fpi)) ** 2 / (4 * pi) * hc
lam = hc / mpi
shells = [(arb(m).sqrt(), arb(z)) for m, z in generate_fcc_shells_exact(200)]


def slope(u, gr, sh):
    """E'(d) at d = u*lambda_pi for coupling g_rho = gr."""
    Cw = (3 * gr) ** 2 / (4 * pi) * hc
    mw = arb(2).sqrt() * gr * fpi / hc
    return eval_fcc_two_yukawa_arb(u * lam, Cw, Cpi, mw, mpi / hc, sh)[1]


def minimum(gr, sh):
    """First sign change - to + of E' on a grid in u, refined by bisection. None if there is none."""
    grid = [arb(k) / 20 for k in range(2, 161)]
    prev = grid[0]
    for u in grid[1:]:
        if slope(prev, gr, sh) < 0 and slope(u, gr, sh) > 0:
            a, b = prev, u
            for _ in range(40):
                m = ((a + b) / 2).mid()
                a, b = (m, b) if slope(m, gr, sh) < 0 else (a, m)
            return float(a.mid())
        prev = u
    return None


r2 = arb(2).sqrt()
cands = {
    "K0 measured": arb("775.26") / (r2 * fpi),
    "K1 m_a1=4 pi f": 2 * pi,
    "K2 sqrt(2/3) m_p": (arb(2) / 3).sqrt() * mp_ / (r2 * fpi),
    "K3 g^2=8 pi": (8 * pi).sqrt(),
    "K4 duality": (8 * arb(6).sqrt() / 5).sqrt() * pi,
}
t3 = {k: {"g_rho": round(float(v), 6), "m_rho_MeV": round(float(r2 * v * fpi), 3),
          "u*_200": minimum(v, shells), "u*_4": minimum(v, shells[:4]), "u*_1": minimum(v, shells[:1])}
      for k, v in cands.items()}
scan = {str(x): minimum(arb(str(x)), shells) for x in (1, 1.5, 2, 2.5, 3, 3.5, 4, 4.5, 5, 5.5, 6, 7, 8, 10, 15, 20, 30, 40)}


def g_at(u_target, sh):
    """g_rho where E'(u_target) changes sign, on [1, 40]; every sign change is listed."""
    out, xs = [], [arb(k) / 10 for k in range(10, 401)]
    for a, b in zip(xs, xs[1:]):
        if slope(u_target, a, sh) * slope(u_target, b, sh) < 0:
            neg = slope(u_target, a, sh) < 0
            for _ in range(50):
                m = ((a + b) / 2).mid()
                a, b = (m, b) if (slope(u_target, m, sh) < 0) == neg else (a, m)
            out.append({"g_rho": float(a.mid()), "m_rho_MeV": float((r2 * a * fpi).mid())})
    return out


t3x = {"u*=3/2 at (200 shells)": g_at(arb(3) / 2, shells)}
out = {"T1_residuals_all_g": t1, "T2": t2, "T3_candidates": t3, "T3_scan_u200": scan, "T3_crossing": t3x}
(Path(__file__).parent / "t1_t2_t3.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
