#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string; interface letters taken as the decimal strings the producer emits.
"""B1-B3 of PREREGISTRATION_BOND_FACTOR.md. Run from computations/ with qou_substrate, pyhecke, mpmath, python-flint available."""
from fractions import Fraction
from mass_at_3A_proper import atom_braid_word_3A
from qou_substrate.constants import Q_50_DIGIT_STR
q = Fraction(Q_50_DIGIT_STR)
zN = lambda N: q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)
zD, z3 = zN(2), zN(3)
print("z_D =", f'{float(zD):.15g}', " z_3 =", f'{float(z3):.15g}')
res = {}
for ZN, name in (((2, 0), "pp"), ((1, 1), "pn"), ((0, 2), "nn")):
    w = atom_braid_word_3A(*ZN, include_inter=True)
    inter = [(c, d, g) for c, d, g in w if g == 2]            # interface generator between nucleons 0 and 1 (A=2)
    inter = [t for t in inter if t[1] != 0] or inter
    d = Fraction(str(inter[0][1])); c = Fraction(str(inter[0][0]))
    rho = (c * z3 + d) / (c * zD + d)
    res[name] = (c, d, rho)
    print(f"{name}: interface letter c={f'{float(c):.6g}'} d={f'{float(d):.12g}'}  (c z_D+d)={f'{float(c*zD+d):.10g}'} (c z_3+d)={f'{float(c*z3+d):.10g}'} rho={f'{float(rho):.10g}'}")
B1 = abs(res["pn"][2] - 1) > Fraction(1,10)
B2 = all(r[0] * zD + r[1] > 0 and r[0] * z3 + r[1] > 0 for r in res.values())
B3 = abs(res["pp"][2] - res["nn"][2]) < Fraction(1,10**30) and abs(res["pp"][2] - res["pn"][2]) > Fraction(1,10**6)
for k, v in {"B1 |rho_pn - 1| > 10%": B1, "B2 factors positive at both z": B2, "B3 pp == nn, != pn": B3}.items():
    print(("HELD  " if v else "FAILED"), k)
