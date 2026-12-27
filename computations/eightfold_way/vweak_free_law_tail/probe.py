"""Free-cumulant tail of the v_weak fixed point (bean qou-vewd). See PREREGISTRATION.md.

Arm A: N = T*D + 1/pi - (1/N) H (1 - c/N)          (premise as stated, cumulants kappa_2, kappa_3)
Arm B: N = T*D + 1/pi - (1/N) H / (1 + c/N)        (single-jump free compound Poisson completion)
mpmath at 60 digits; no float64; no measured value enters a root.
"""
import json
from pathlib import Path
from mpmath import mp, mpf, pi, findroot, nstr

mp.dps = 60
q = mpf("1.10997858275138080759")  # proton pin, same as vweak_bring_zero_mode/probe.py


def qi(n):
    return (q**n - q**(-n)) / (q - 1 / q)


T = q * qi(4) * qi(6) * qi(8)
D = qi(2) / 2
H = qi(2) / (8 * pi)
c = (q - 1 / q) ** 2
Z = 1 / pi
C0 = T * D + Z


def fA(N):
    return N - C0 + (H / N) * (1 - c / N)


def fB(N):
    return N - C0 + (H / N) / (1 + c / N)


NA = findroot(fA, C0)
NB = findroot(fB, C0)
rel = abs(NB - NA) / NA
first_dropped = H * c**2 / NA**3  # |sigma H c^2 w^3|
window = mpf(267) / 10**9

# root count above T*D: both maps are increasing in N for N > T*D (derivative 1 + O(H/N^2)).
res = {
    "N_A": nstr(NA, 30), "N_B": nstr(NB, 30),
    "relative_difference": nstr(rel, 10),
    "first_dropped_term_abs": nstr(first_dropped, 10),
    "c_over_N": nstr(c / NA, 10),
    "window_1sigma_rel": "2.67e-7",
    "orders_below_window": nstr(mp.log10(window / rel), 6),
    "P1_one_root_each_near_262": bool(abs(NA - 262) < 1 and abs(NB - 262) < 1),
    "P2_rel_lt_1e-12": bool(rel < mpf("1e-12")),
    "P3_at_least_4_orders_below_window": bool(rel * 10**4 < window),
}
print(json.dumps(res, indent=1))
Path(__file__).with_name("result.json").write_text(json.dumps(res, indent=1) + "\n")
