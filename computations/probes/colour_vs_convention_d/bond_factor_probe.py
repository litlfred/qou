#!/usr/bin/env python3
# polynomial_q_not_applicable: mpmath at the proton-pin q0; only inspects interface-letter constants and z values.
"""B1-B3 of PREREGISTRATION_BOND_FACTOR.md. Run from computations/ with qou_substrate, pyhecke, mpmath, python-flint available."""
import mpmath as mp
mp.mp.dps = 40
from mass_at_3A_proper import atom_braid_word_3A
from qou_substrate.constants import Q_50_DIGIT_STR
q = mp.mpf(Q_50_DIGIT_STR)
zN = lambda N: q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)
zD, z3 = zN(2), zN(3)
print("z_D =", mp.nstr(zD, 15), " z_3 =", mp.nstr(z3, 15))
res = {}
for ZN, name in (((2, 0), "pp"), ((1, 1), "pn"), ((0, 2), "nn")):
    w = atom_braid_word_3A(*ZN, include_inter=True)
    inter = [(c, d, g) for c, d, g in w if g == 2]            # interface generator between nucleons 0 and 1 (A=2)
    inter = [t for t in inter if t[1] != 0] or inter
    d = mp.mpf(inter[0][1]); c = mp.mpf(inter[0][0])
    rho = (c * z3 + d) / (c * zD + d)
    res[name] = (c, d, rho)
    print(f"{name}: interface letter c={mp.nstr(c,6)} d={mp.nstr(d,12)}  (c z_D+d)={mp.nstr(c*zD+d,10)} (c z_3+d)={mp.nstr(c*z3+d,10)} rho={mp.nstr(rho,10)}")
B1 = abs(res["pn"][2] - 1) > mp.mpf("0.1")
B2 = all(r[0] * zD + r[1] > 0 and r[0] * z3 + r[1] > 0 for r in res.values())
B3 = abs(res["pp"][2] - res["nn"][2]) < mp.mpf("1e-30") and abs(res["pp"][2] - res["pn"][2]) > mp.mpf("1e-6")
for k, v in {"B1 |rho_pn - 1| > 10%": B1, "B2 factors positive at both z": B2, "B3 pp == nn, != pn": B3}.items():
    print(("HELD  " if v else "FAILED"), k)
