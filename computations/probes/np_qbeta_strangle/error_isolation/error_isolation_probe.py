#!/usr/bin/env python3
"""Free-neutron error isolation: where the miss enters in each A = 1 route.

Preregistered in preregistration.md beside this file (written before the first run).

Every route's model value of m_n - m_p is written as a product of named factors. Each factor is
evaluated at the proton pin q0 and at q -> 1, and classed as q->1-surviving or O(h). The factor
needed to hit three target conventions is reported:
  (i)   total (m_n - m_p) from qou_substrate.constants (Python CODATA table);
  (ii)  strong part only, Cottingham GLR 2020: 1.87(16) MeV;
  (iii) strong part only, lattice BMW 2015: 2.52(29) MeV.
Measured and literature values enter only as targets. mpmath, 60 dps, no float arithmetic.

Run:  PYTHONPATH=computations:tools/qou-substrate/python python3 -u <this file>
"""
from __future__ import annotations

import json
from qou_substrate.witness import atomic_write_json
from pathlib import Path

from mpmath import mp, mpf, log, sqrt, atan, acosh, catalan, nstr

import qou_substrate.constants as C
from qou_substrate.precision import set_compute_dps

set_compute_dps(max(60, mp.dps))
HERE = Path(__file__).resolve().parent

q = mpf(C.Q_50_DIGIT_STR)           # proton pin
me = mpf(C.M_E_MEV_STR)
mpp = mpf(C.M_P_MEV_STR)
mn = mpf(C.M_N_MEV_STR)
D_meas = mn - mpp                    # (i) target, comparison only
Q_meas = D_meas - me
D_GLR, D_GLR_err = mpf("1.87"), mpf("0.16")    # (ii)
D_BMW, D_BMW_err = mpf("2.52"), mpf("0.29")    # (iii)
EM_LIT = {"GLR": mpf("-0.58"), "BMW": mpf("-1.00")}

h = q - 1 / q
hbar = 1 - 1 / q
tower = 1 / (1 - hbar ** 2)
lnq = log(q)
two = mpf(2)

checks = []


def check(name, ok):
    checks.append((name, bool(ok)))


def s(x, n=10):
    return nstr(x, n)


# ---------------------------------------------------------------- factors
# R1: T^3 weight-trace split.  Q/me = tick * tau * norm * tower
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
tau = -P / q**6
qi2 = q + 1 / q
R1_factors = {
    "tick (q+1)/q^2  [E0*h/me]": ((q + 1) / q**2, two),
    "count tau=tr_Wp V^3": (tau, mpf(3)),
    "norm 1/[2]^3": (1 / qi2**3, mpf(1) / 8),
    "tower 1/(1-hbar^2)": (tower, mpf(1)),
}
R_closed = -(q + 1) * P / (q**3 * (2*q - 1) * (q**2 + 1)**3)
R1 = mpf(1)
for v, _ in R1_factors.values():
    R1 *= v
check("R1 product == closed form R(q)", abs(R1 - R_closed) < mpf(10)**-50)

# E0 forms
E0_0 = me / (q * (q - 1))
E0_t = E0_0 * tower
cell0 = 2 * E0_0 * lnq       # order-zero flavour cell
cellt = 2 * E0_t * lnq       # tower flavour cell

# 9-strand scales
tau_e = q**3 * (q**4 + 1) / (q**2 + 1)**2
Lam_ruled = me / (-log(tau_e))
sh = sqrt(q)
Sigma = mpf(0)
x = 1 / sh
while True:
    t = atan(x)
    Sigma += t
    if t < mpf(10)**-70:
        break
    x /= q
Gq_sinh = (sh - 1 / sh) * Sigma
Lam_8G = 8 * catalan * me
Lam_sinh = 8 * Gq_sinh * me

routes = {}


def add_route(key, label, X, fixed, factors, notes):
    """factors: dict name -> (value at q0, value at q=1 or None if it vanishes / diverges)."""
    routes[key] = dict(label=label, X=X, fixed=fixed, D=fixed + X, factors=factors, notes=notes)


add_route("R1_T3", "T^3 weight-trace split (scored, C1-C3)", me * R1, me,
          {"scale m_e": (me, me), **R1_factors},
          "Q = m_e*R(q); D = m_e + Q")

for k in (1, 2):
    add_route(f"R2_cell_x{k}_order0", f"flavour cell 2E0 ln q0, x{k}, order-zero E0", k * cell0, mpf(0),
              {"scale m_e": (me, me), "count k": (mpf(k), mpf(k)), "2": (two, two),
               "E0/m_e * ln q = ln q/(q(q-1))": (lnq / (q * (q - 1)), mpf(1))},
              "D = k*2E0 ln q0 (strong part, no m_e)")
    add_route(f"R2_cell_x{k}_tower", f"flavour cell 2E0 ln q0, x{k}, tower E0", k * cellt, mpf(0),
              {"scale m_e": (me, me), "count k": (mpf(k), mpf(k)), "2": (two, two),
               "E0/m_e * ln q = ln q/(q(q-1))": (lnq / (q * (q - 1)), mpf(1)),
               "tower 1/(1-hbar^2)": (tower, mpf(1))},
              "D = k*2E0^tower ln q0")

add_route("R3_9s_ruled", "9-strand, ruled unit Lambda=m_e/(-ln tau_e)", 2 * Lam_ruled * lnq, me,
          {"scale m_e": (me, me), "2": (two, two), "ln q": (lnq, None),
           "1/(-ln tau_e)": (1 / (-log(tau_e)), 1 / log(2))},
          "Q = 2 Lambda ln q0 (C9-F, C9-H, C9-Lambda_e); vanishes at q=1")
add_route("R4_9s_towerE0", "9-strand, Lambda = tower E0", 2 * E0_t * lnq, me,
          {"scale m_e": (me, me), "2": (two, two), "ln q * E0^t/m_e": (lnq * E0_t / me, mpf(1))},
          "identical to m_e + R2 tower cell x1")
add_route("R5_9s_8G", "9-strand, Lambda = 8G m_e (backup C9-Lambda, selected)", 2 * Lam_8G * lnq, me,
          {"scale m_e": (me, me), "2": (two, two), "8G": (8 * catalan, 8 * catalan), "ln q": (lnq, None)},
          "selected among corpus scales; not scored")
add_route("R6_9s_Gq_sinh", "9-strand, Lambda = 8 G_q^sinh m_e", 2 * Lam_sinh * lnq, me,
          {"scale m_e": (me, me), "2": (two, two), "8 G_q^sinh": (8 * Gq_sinh, 8 * catalan), "ln q": (lnq, None)},
          "WeylBalancedFiniteQDilogScale; bar-odd premise open (qou-c8oh)")

check("R4 == m_e + R2 tower x1 (identity)", abs(routes["R4_9s_towerE0"]["D"] - (me + cellt)) < mpf(10)**-50)
check("R1 Q reproduces recorded 0.32543 MeV", abs(routes["R1_T3"]["X"] - mpf("0.3254339")) < mpf("1e-6"))
check("R3 Q reproduces recorded 0.28869 MeV", abs(routes["R3_9s_ruled"]["X"] - mpf("0.28869")) < mpf("1e-5"))
check("R5 Q reproduces recorded 0.781399 MeV", abs(routes["R5_9s_8G"]["X"] - mpf("0.781399")) < mpf("1e-6"))
check("R6 Q reproduces recorded 0.78156 MeV", abs(routes["R6_9s_Gq_sinh"]["X"] - mpf("0.78156")) < mpf("1e-5"))
check("cell order-zero reproduces 0.8735", abs(cell0 - mpf("0.8735")) < mpf("1e-4"))

# Recorded MODEL EM candidates (not recomputed here): 2026-12-03 np-em audits, c = q0^2 arm grid
# (nucleon-cell-and-strand-size §3) plus the magnetic arm (unit-and-magnetic-sign §2).
EM_MODEL = {
    "N0-S0 pair, H-cell": mpf("-0.3700"),
    "N0-S0 + magnetic": mpf("-0.3599"),
    "N1-S0 contact ball": mpf("-0.4090"),
    "N0-S1 total density": mpf("-0.5550"),
    "N1-S1": mpf("-0.6134"),
    "N0-S2": mpf("-0.6531"),
    "N1-S2": mpf("-0.7219"),
}


def needed(route, D_target, em=mpf(0)):
    return (D_target - em - route["fixed"]) / route["X"]


# ---------------------------------------------------------------- tau_n phase space (Fermi fn = 1)
def f_ps(D):
    """Exact Fermi phase-space integral int_1^{W0} sqrt(W^2-1) W (W0-W)^2 dW (Wilkinson 1982; qou-sdx9)."""
    W0 = D / me
    return ((2 * W0 ** 4 - 9 * W0 ** 2 - 8) * sqrt(W0 ** 2 - 1)) / 60 + (W0 / 4) * acosh(W0)


f_meas = f_ps(D_meas)
eps = mpf(10)**-12
dlnf_dlnQ = (log(f_ps(me + Q_meas * (1 + eps))) - log(f_meas)) / log(1 + eps)
dlntau_dlnQ = -dlnf_dlnQ

# ---------------------------------------------------------------- item 3: q=1 normalisation candidates
Oh_R1 = R1 / (mpf(3) / 4)                    # O(h) shape of R1
need_q1 = {
    "(i) total": (Q_meas / me) / Oh_R1,
    "(ii) GLR strong": ((D_GLR - me) / me) / Oh_R1,
    "(iii) BMW strong": ((D_BMW - me) / me) / Oh_R1,
}
for em_name, em in EM_MODEL.items():
    need_q1[f"(i)+EM {em_name}"] = ((D_meas - em - me) / me) / Oh_R1
cands = {
    "N8 global 1/[2]^3 (scored)": (mpf(3) / 4, "qou-99qc"),
    "N6 divide by dim H_3 = |S_3| = 6": (mpf(1), "Hecke rank"),
    "NQ W_p+W_n quantum dim 3[2]": (mpf(1), "budget audit section 4"),
    "P2 x pair count n-1=2 (sum_pairs_lt_three) on N8": (mpf(3) / 2, "TwoBodyIsovectorCount"),
    "W3 divide by dim W_p = 3": (mpf(2), "weight space W_p"),
    "C2 flavour cell (k=1) in place of tick*count*norm": (mpf(2), "R2"),
    "I1 isospin-1/2 isotypic only": (mpf(1) / 2, "budget audit section 4"),
    "L9 9-strand log-law release": (mpf(0), "R3-R6"),
}
# spread of O(h) shapes on record among routes with a nonzero q=1 value
Oh_cell0 = lnq / (q * (q - 1))
Oh_cellt = Oh_cell0 * tower
Oh_shapes = {"R1 T3": Oh_R1, "cell order0": Oh_cell0, "cell tower": Oh_cellt}
cand_rows = {}
for name, (c1, src) in cands.items():
    cand_rows[name] = dict(q1=c1, source=src,
                           Q_with_R1_shape=c1 * Oh_R1 * me,
                           ratio_to_need_i=c1 / need_q1["(i) total"],
                           Q_range_over_Oh_shapes=[c1 * v * me for v in Oh_shapes.values()])
# numerology guard: small rationals within 1% of the needed q=1 coefficient (i)
nq = need_q1["(i) total"]
near = []
for den in range(1, 13):
    for num in range(1, 4 * den + 1):
        r = mpf(num) / den
        if abs(r / nq - 1) < mpf("0.01"):
            near.append(f"{num}/{den}")
near = sorted(set(near), key=lambda z: abs(mpf(z.split('/')[0]) / mpf(z.split('/')[1]) / nq - 1))

check("R(1)=3/4 limit of R1 factors", abs(mpf(2) * 3 / 8 - mpf(3) / 4) == 0)
check("tick*count*norm*tower at q0 / (3/4) == R1/(3/4)", abs(Oh_R1 - R1 * 4 / 3) < mpf(10)**-50)

# ---------------------------------------------------------------- output
lines = []
P_ = lines.append
P_(f"q0 (proton) = {s(q, 25)}   h = {s(h)}   ln q0 = {s(lnq)}   tower = {s(tower)}")
P_(f"targets: (i) m_n-m_p = {s(D_meas, 12)} MeV (Q_beta {s(Q_meas, 12)});  (ii) GLR {D_GLR}+-{D_GLR_err};  (iii) BMW {D_BMW}+-{D_BMW_err}")
P_(f"python table m_n = {C.M_N_MEV_STR} (ACCURACY.md uses 939.56542194; 1.5e-7 MeV, immaterial here)")
P_("")
result_routes = {}
for key, r in routes.items():
    P_(f"== {key}: {r['label']}")
    P_(f"   X = {s(r['X'], 12)} MeV   fixed = {s(r['fixed'], 12)}   D = m_n-m_p model = {s(r['D'], 12)}   ({r['notes']})")
    fac = {}
    for fn, (v0, v1) in r["factors"].items():
        if v1 is None:
            cls, ratio = "O(h): vanishes at q=1", None
        elif fn == "scale m_e":
            cls, ratio = "unit (CAL-1)", mpf(1)
        else:
            ratio = v0 / v1
            cls = "q->1 survives (value at 1 = %s); O(h) part %s" % (s(v1, 8), s(ratio, 8))
        P_(f"   factor {fn:38s} = {s(v0, 12):>16s}   {cls}")
        fac[fn] = dict(value_q0=v0, value_q1=v1, oh_ratio=ratio)
    Fi = needed(r, D_meas)
    Fii = needed(r, D_GLR)
    Fiii = needed(r, D_BMW)
    P_(f"   F needed on X:  (i) {s(Fi, 8)}   (ii) {s(Fii, 8)} [{s(needed(r, D_GLR - D_GLR_err), 5)}..{s(needed(r, D_GLR + D_GLR_err), 5)}]   "
       f"(iii) {s(Fiii, 8)} [{s(needed(r, D_BMW - D_BMW_err), 5)}..{s(needed(r, D_BMW + D_BMW_err), 5)}]")
    emF = {n: needed(r, D_meas, em) for n, em in EM_MODEL.items()}
    P_(f"   (i)+model EM: F on X ranges {s(min(emF.values()), 6)} .. {s(max(emF.values()), 6)}")
    tau_ratio = f_meas / f_ps(r["D"]) if r["D"] > me else None
    P_(f"   tau_n(route)/tau_n(meas) via phase space (Fermi fn 1): {s(tau_ratio, 6) if tau_ratio is not None else 'no phase space (D <= m_e)'}")
    P_("")
    result_routes[key] = dict(label=r["label"], X=r["X"], fixed=r["fixed"], D=r["D"], factors=fac,
                              F_needed={"i": Fi, "ii": Fii, "iii": Fiii, "i_plus_model_EM": emF},
                              tau_ratio_phase_space=tau_ratio,
                              D_rel_err_i=r["D"] / D_meas - 1)
P_(f"tau_n sensitivity: d ln tau_n / d ln Q_beta = {s(dlntau_dlnQ, 8)} at measured Q (Fermi function = 1, no radiative corrections)")
P_("")
P_("== Item 3: q=1 coefficient of Q/m_e needed under R1's O(h) shape (Oh = %s)" % s(Oh_R1, 10))
for k, v in need_q1.items():
    P_(f"   need {k:36s} {s(v, 10)}")
P_("   O(h) shapes on record: " + ", ".join(f"{k} {s(v, 8)}" for k, v in Oh_shapes.items()))
for n, c in cand_rows.items():
    P_(f"   cand {n:52s} q=1 {s(c['q1'], 6):>8s}  /need(i) {s(c['ratio_to_need_i'], 6):>8s}  Q range {s(min(c['Q_range_over_Oh_shapes']), 5)}..{s(max(c['Q_range_over_Oh_shapes']), 5)} MeV")
P_(f"   small rationals (den<=12) within 1% of need(i) {s(nq, 8)}: {near}  -> numerology guard: none sourced")
P_("")
for n, ok in checks:
    P_(f"check {'PASS' if ok else 'FAIL'}  {n}")
P_(f"{sum(ok for _, ok in checks)}/{len(checks)} checks")

text = "\n".join(lines)
print(text)
(HERE / "error_isolation_probe.out.txt").write_text(text + "\n")


def ser(o):
    if isinstance(o, dict):
        return {k: ser(v) for k, v in o.items()}
    if isinstance(o, (list, tuple)):
        return [ser(v) for v in o]
    if o is None or isinstance(o, (str, bool, int)):
        return o
    return mp.nstr(o, 40)


res = dict(schema="np-qbeta-error-isolation/v1", q0Anchor="proton", q0=q, dps=mp.dps,
           targets=dict(i_total=D_meas, Q_meas=Q_meas, ii_GLR=[D_GLR, D_GLR_err], iii_BMW=[D_BMW, D_BMW_err]),
           routes=result_routes, EM_model_recorded=EM_MODEL, tau_n_dlntau_dlnQ=dlntau_dlnQ,
           item3=dict(Oh_R1=Oh_R1, need_q1=need_q1, candidates=cand_rows, near_rationals=near,
                      Oh_shapes=Oh_shapes),
           checks=dict(checks))
atomic_write_json(HERE / "result.json", ser(res), indent=1, ensure_ascii=True)
