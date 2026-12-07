#!/usr/bin/env python3
"""Pre-registered probe (PREREGISTRATION.md): strange-to-light breaking r = m_s/m̂.

P1 (Vol(4_1)/hbar_q^2)/9, P2 (Vol(4_1)/hbar_q^2)/[3]_q^2, P3 2[3]_q[4]_q - 1.
Proton-pinned q0, mpmath at 70 dps, no floats. Literature values are printed as
diagnostics only; they enter no candidate.
"""
import sys
from pathlib import Path
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
set_compute_dps(70)
from qou_substrate.constants import Q_50_DIGIT_STR  # proton pin

q = mp.mpf(Q_50_DIGIT_STR)
qi = lambda n: (q**n - q**(-n)) / (q - 1/q)
vol41 = 2 * mp.clsin(2, mp.pi / 3)          # Vol(4_1) = 2 Cl2(pi/3)
hbar = 1 - 1/q
R_lep = vol41 / hbar**2                     # m_mu/m_e in the corpus (CAL-2 proxy)

P = {
    "P1 R/9": R_lep / 9,
    "P2 R/[3]^2": R_lep / qi(3)**2,
    "P3 2[3][4]-1": 2*qi(3)*qi(4) - 1,
}
print("q0 =", mp.nstr(q, 20))
print("Vol/hbar^2 =", mp.nstr(R_lep, 15), " [3] =", mp.nstr(qi(3), 15), " [4] =", mp.nstr(qi(4), 15))
for k, v in P.items():
    print(f"{k:14s} r = {mp.nstr(v, 15)}   GMOR m_K/m_pi = sqrt((r+1)/2) = {mp.nstr(mp.sqrt((v+1)/2), 12)}")
d = P["P1 R/9"] / P["P3 2[3][4]-1"] - 1
print("P1 vs P3 relative:", mp.nstr(d, 6))
print("P2 vs P3 relative:", mp.nstr(P["P2 R/[3]^2"] / P["P3 2[3][4]-1"] - 1, 6))
# q = 1 values (classical): P3 -> 23, P1 = P2 -> R/9 (R unchanged by the q=1 colour count)
print("P3 at q=1:", 2*3*4 - 1)
# diagnostics only (literature, never inputs)
for name, ref in [("Leutwyler 1996 m_s/mhat", mp.mpf("24.4")), ("FLAG 2024 m_s/m_ud (context)", mp.mpf("27.2"))]:
    print(f"diag {name}: {ref}; P1 {mp.nstr(P['P1 R/9']/ref-1,4)}, P2 {mp.nstr(P['P2 R/[3]^2']/ref-1,4)}, P3 {mp.nstr(P['P3 2[3][4]-1']/ref-1,4)}")
