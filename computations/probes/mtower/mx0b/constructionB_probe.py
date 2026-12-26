"""qou-mx0b Construction B: contact-graph spectral functional, ratios at q0 (B4).

Pre-registration: constructionB_preregistration.md. mpmath at 60 digits; no float64.
F(L) = h sum_m ln det(1 + eps_m L), eps_m = q^-(2m+1); on K_N with shunt s, bond c:
B(K_N) = h sum_m (N-1) ln(1 + N z_m),  z_m = eps_m c / (1 + eps_m s)   (Lean det_level_complete).
Measured AME ratios are a comparison only (never in a proof).
"""
import mpmath as mp
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[4] / "computations" / "substrate"))  # registry
from q_parameter import Q_MP  # noqa: E402  (proton pin, 71 digits)
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)

with mp.workdps(max(60, mp.mp.dps)):
    q = +Q_MP  # proton pin (registry)
    h = q - 1 / q
    m2 = q + 1 / q - 2
    AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry

    def B(N, s, c):
        tot, m = mp.mpf(0), 0
        while True:
            eps = q ** (-(2 * m + 1))
            term = (N - 1) * mp.log(1 + N * eps * c / (1 + eps * s))
            tot += term
            if abs(term) < mp.mpf(10) ** (-70):
                break
            m += 1
        return h * tot

    t = mp.sqrt(m2 / 2)
    cands = [("T normalisation (s, c) = (m^2, 1)", m2, mp.mpf(1)),
             ("Kenyon strip weights (s, c) = (2t, 1/t), 2t^2 = m^2", 2 * t, 1 / t),
             ("ungrounded (s, c) = (0, 1)", mp.mpf(0), mp.mpf(1))]
    print(f"q0 = {mp.nstr(q, 25)}  m^2 = {mp.nstr(m2, 25)}  h = {mp.nstr(h, 25)}")
    print(f"AME ratios: 3H/2H = {mp.nstr(AME['3H']/AME['2H'], 6)}  4He/2H = {mp.nstr(AME['4He']/AME['2H'], 6)}")
    print("Bound (Lean sum_triangle_sub_pairwise / sum_tetra_sub_pairwise): ratios < 3 and < 6 at every (s, c)")
    for name, s, c in cands:
        b2, b3, b4 = B(2, s, c), B(3, s, c), B(4, s, c)
        u3 = b3 - 3 * b2
        u4 = b4 - 6 * b2 - 4 * u3
        print(f"== {name}")
        print(f"   B(K2) = {mp.nstr(b2, 20)}  B(K3)/B(K2) = {mp.nstr(b3/b2, 20)}  B(K4)/B(K2) = {mp.nstr(b4/b2, 20)}")
        print(f"   u3 = {mp.nstr(u3, 15)} (< 0)   u4 = {mp.nstr(u4, 15)} (> 0)")
    # scan the scale: sup of the ratios over c at fixed s (approaches the pairwise bound as c -> 0)
    print("== scale scan, s = m^2: c, B3/B2, B4/B2")
    for e in [-6, -3, 0, 3, 6]:
        c = mp.mpf(10) ** e
        print(f"   c = 1e{e}: {mp.nstr(B(3, m2, c)/B(2, m2, c), 12)}  {mp.nstr(B(4, m2, c)/B(2, m2, c), 12)}")
