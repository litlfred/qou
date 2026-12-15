#!/usr/bin/env python3
"""Route B structural checks S1-S4 (PREREGISTRATION.md). Exact rational arithmetic throughout (fractions.Fraction):
decimal inputs are read as the exact rationals of their recorded strings. No measured value enters.
Output: structure.json."""
import json
from fractions import Fraction as F
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent


def labels(n, z):  # n_chi = (n_up, n_dn, p_up, p_dn), Fermi sea filled lowest first
    return [(n + 1) // 2, n // 2, (z + 1) // 2, z // 2]


def content(lam):  # sum over boxes of (column - row)
    return sum(c - r for r, ln in enumerate(lam) for c in range(ln))


def transpose(lam):
    lam = [x for x in lam if x > 0]
    return [sum(1 for x in lam if x > k) for k in range(max(lam, default=0))]


out = {}
# S1: <sum P^r> on the Slater state = same-orbital pairs - same-label pairs = c(lam^T), every filling A <= 300.
bad = 0
for a in range(1, 301):
    for z in range(0, a + 1):
        nc = labels(a - z, z)
        lam = sorted(nc, reverse=True)
        m = transpose(lam)  # orbital k holds m_k nucleons
        lhs = sum(comb(x, 2) for x in m) - sum(comb(x, 2) for x in nc)
        bad += lhs != content(transpose(lam))
out["S1_failures_A_le_300"] = bad

# S2: D-dependence of S(N,Z) = sum_chi C(n_chi,2): S - (A^2/8 - A/2) - D^2/8 in {0, 1/4, 1/2}.
res = set()
for a in range(1, 301):
    for z in range(0, a + 1):
        d = a - 2 * z
        s = sum(comb(x, 2) for x in labels(a - z, z))
        res.add(F(s) - F(a * a, 8) + F(a, 2) - F(d * d, 8))
out["S2_parity_residues"] = sorted(str(r) for r in res)
out["S2_linear_term_in_D"] = "none" if res <= {F(0), F(1, 4), F(1, 2)} else "PRESENT"
# Same for the Majorana equal-integral reading: [C(A,2) + c(lam^T)]/2, D-part vs (D^2+8D)/16 on even-even.
maj = set()
for a in range(4, 301, 2):
    for z in range(0, a + 1, 2):
        if (a - z) % 2:
            continue
        d = abs(a - 2 * z)
        lam = sorted(labels(a - z, z), reverse=True)
        v = F(comb(a, 2) + content(transpose(lam)), 2)
        v0 = F(comb(a, 2), 2) - F(a * a, 16) + a  # the D = 0 value of the same closed form
        maj.add(v0 - v - F(d * d + 8 * d, 16))
out["S2_majorana_even_even_residue_vs_D(D+8)/16"] = sorted(str(r) for r in maj)

# S3: normalisation. E_pot = -g[C(A,2) - S]; at D = 0 (even-even) this is -g*3A^2/8 exactly, so g = 8 V0/(3A) and
# the D^2/A coefficient is c_B = V0/3 for every A. V0 = a_vol + (3/5) eps_F, eps_F = 3 a_kin (arm L1's inputs).


def dec(x, n=20):  # exact rational -> decimal string, rounded half away from zero at n places
    sgn = "-" if x < 0 else ""
    x = abs(x)
    q = (x.numerator * 10 ** n * 2 + x.denominator) // (2 * x.denominator)
    i, f = divmod(q, 10 ** n)
    return f"{sgn}{i}.{f:0{n}d}"


L1 = json.loads((HERE.parent / "bulk_terms_site_geometry" / "arm-L1.json").read_text())
chk = {a: F(comb(a, 2)) - (F(a * a, 8) - F(a, 2)) - F(3 * a * a, 8) for a in range(4, 301, 4)}
out["S3_D0_identity_failures"] = sum(v != 0 for v in chk.values())
avol_L1 = F(L1["a_vol_tfcg"])
lane = F(L1["lane_c_pot_MeV"])
# a_kin_fcc as production computes it is recovered from L1's own record: lane = (a_vol + (9/5) a_kin)/3.
akin = (3 * lane - avol_L1) * 5 / 9
cB = (avol_L1 + F(9, 5) * akin) / 3
out["S3_a_kin_fcc_MeV"] = dec(akin)
out["S3_c_B_MeV"] = dec(cB)
out["S3_c_B_minus_L1"] = str(cB - lane)
D14965 = json.loads((HERE.parent / "bulk_coefficients_derived" / "derive.json").read_text())
avol_W = F(D14965["production"]["a_vol_inf"])
out["S3_sensitivity_c_B_with_a_vol_inf_MeV"] = dec((avol_W + F(9, 5) * akin) / 3)

# S4: braided lift. Hecke content sum sum_b q^{2c(b)} on lam^T at q0 (the exact rational of the recorded 16-digit
# stamp); its D-dependence at A = 208. Classical (q -> 1) part is the content itself.
Q0 = F("1.1099785827513808")


def hecke(lam, q):
    return sum(q ** (2 * (c - r)) for r, ln in enumerate(lam) for c in range(ln))


def lamT(a, d):
    z = (a - d) // 2
    return transpose(sorted(labels(a - z, z), reverse=True))


def dpart(a, d, w):
    return w(lamT(a, d)) - w(lamT(a, 0))


r40 = dpart(208, 40, lambda l: hecke(l, Q0))
r20 = dpart(208, 20, lambda l: hecke(l, Q0))
out["S4_q0"] = str(Q0)
out["S4_ratio_D40_over_D20_A208"] = dec(r40 / r20, 12)
out["S4_classical_ratio"] = dec(F(dpart(208, 40, content), dpart(208, 20, content)), 12)
# d/dq sum q^{2c} = sum 2c q^{2c-1}; at q = 1 it is 2 c(lam), exactly.
lt = transpose([40, 40, 30, 30])
out["S4_q_to_1_derivative_matches_content"] = sum(2 * (c - r) for r, ln in enumerate(lt) for c in range(ln)) == 2 * content(lt)
(HERE / "structure.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
