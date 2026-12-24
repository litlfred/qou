"""A3: is alpha_G = (m/m_P)^2 an integer power of S_cell = hbar_q^2/q for e, p, n?
Measured masses are COMPARISON inputs only (CODATA 2022 strings), never in a derivation."""
import sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from mpmath import mp, mpf, log
from qou_substrate.precision import COMPUTE_DPS
from qou_substrate.constants import Q_50_DIGIT_STR
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "substrate"))
from codata_constants import M_E_MEV, M_N_MEV_VALIDATION, M_P_MEV_VALIDATION  # CODATA 2022 registry (qou-rlqb)
mp.workdps(COMPUTE_DPS).__enter__()
q = mpf(Q_50_DIGIT_STR); S = (q-1)**2/q**3; mP = mpf("1.220890e22")  # MeV, comparison
print(f"S = {mp.nstr(S,10)}  ln S = {mp.nstr(log(S),10)}")
for name, m in (("electron", M_E_MEV), ("proton", M_P_MEV_VALIDATION), ("neutron", M_N_MEV_VALIDATION)):
    a = (m/mP)**2; N = log(a)/log(S)
    print(f"{name:9s} alpha_G = {mp.nstr(a,6)}  N = ln(alpha_G)/ln S = {mp.nstr(N,8)}  (nearest int {int(mp.nint(N))}, off by {mp.nstr(N-mp.nint(N),4)})")
print("neutrino mass: no numeric mass row in the corpus (only the unit-chart slot), so not tested.")
