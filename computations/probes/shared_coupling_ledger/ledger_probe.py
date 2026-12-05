#!/usr/bin/env python3
"""Shared-coupling ledger (pre-registered in PREREGISTRATION.md). mpmath 50 dps."""
from mpmath import mp, mpf, log
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
set_compute_dps(50)
# Proton-pin q0 recorded in magnetic_moment_definition/result.txt (17 digits). The package import
# `q_parameter.Q_MP` failed in this container (qou_substrate._constants_mp lacks E_CROSS_MP), so
# results here are good to ~1e-16 only. Replace with `from q_parameter import Q_MP` when fixed.
q = mpf(Q_50_DIGIT_STR)
qi = lambda n: (q**n - q**-n) / (q - 1/q)
d = qi(3) / qi(2)**2
G5 = mpf(5)/3
Gq = 3 - 4/qi(3)
GA_PDG, GA_FLAG = mpf("1.2754"), mpf("1.263")
pct = lambda x, r: 100*(x-r)/abs(r)
print(f"q0={mp.nstr(q,17)} d={mp.nstr(d,12)}")
print("Q1: g_A forms")
for n, G in [("5/3 (table row)", G5), ("G(q)=3-4/[3] (shared)", Gq)]:
    g = G*d
    print(f"  {n:24s} g_A={mp.nstr(g,10)} vsPDG {mp.nstr(pct(g,GA_PDG),4)}%  vsFLAG {mp.nstr(pct(g,GA_FLAG),4)}%")
print(f"  difference of forms = {mp.nstr(pct(Gq*d, G5*d),4)} %")
print("Q2: tau_n(f_C) log attribution (comparison side)")
TM, TE = mpf("929.82"), mpf("878.4")
VM, VE = mpf("0.97906"), mpf("0.97373")
gM = G5*d
tot = log(TM/TE)
cV = -2*log(VM/VE)
cG = -log((1+3*gM**2)/(1+3*GA_PDG**2))
rem = tot - cV - cG
for n, c in [("total ln(tau_M/tau_E)", tot), ("V_ud", cV), ("g_A (5/3 form)", cG), ("remainder", rem)]:
    print(f"  {n:24s} {mp.nstr(100*c,5)} %")
gM2 = Gq*d
cG2 = -log((1+3*gM2**2)/(1+3*GA_PDG**2))
print(f"  with shared-G g_A: g_A part {mp.nstr(100*cG2,5)} %, remainder {mp.nstr(100*(tot-cV-cG2),5)} %")
print("Q3: large-N_c band")
r = {"G_mu needed": mpf("1.7829300532"), "G_A needed": GA_PDG/d}
gap = (r["G_mu needed"]-r["G_A needed"])/r["G_A needed"]
print(f"  G gap = {mp.nstr(100*gap,4)} %  vs 1/N_c^2 = {mp.nstr(100*mpf(1)/9,4)} %  inside band: {gap < mpf(1)/9}")
