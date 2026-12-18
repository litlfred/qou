"""Two-loop perturbative step of the LR threshold inversion (bean qou-mr0u), in exact arithmetic.

Owner card 2026-12-18, "Exact where possible, hold rest". Every input is read as the exact
rational of its recorded decimal (the 85-digit calibration strings of the two-stage
probe, the upward-RG alpha_s arm of the witness); the one-loop coefficients and the
Machacek-Vaughn two-loop matrices are exact rationals. The one-loop inversion is a 2x2
linear solve, so L_IR, L_UV are exact rationals; the Amaldi-de Boer-Furstenau leading-log
shift is the closed form (b_ij / 4 pi b_j) ln((a_j + b_j L)/a_j), kept as an exact sympy
expression in pi and logs of exact values. Two steps, no root finder, no working precision:
`val` evaluates an expression (60 digits, each shared subexpression once) only to decide
a sign or to print.
"""
import json
import sys

import mpmath as mp
import sympy as sp

sys.path.insert(0, 'computations/standard_model')
import weinberg_threshold_inversion_probe as P  # noqa: E402

base = P.base
R = sp.Rational


def X(s):
    """Exact rational of a recorded decimal string."""
    return R(str(s))


def val(e):
    """60-digit value of an exact expression, for a sign test or for printing only.

    The two-step expressions share large subtrees (each step nests the previous logs), so
    each distinct subexpression is evaluated once (80 digits, memoised by node) and the
    result rounded to 60 digits; the exact expression itself is never rounded.
    """
    memo = {}

    def ev(n):
        if n in memo:
            return memo[n]
        if not n.args:
            v = n.evalf(80)
        else:
            v = n.func(*[ev(c) for c in n.args]).evalf(80)
        memo[n] = v
        return v
    return sp.N(ev(sp.sympify(e)), 60)


def nstr(e, k):
    """Display only: k significant digits of the 60-digit value."""
    return mp.nstr(mp.mpf(str(val(e))), k)


# --- exact coefficient tables (same rationals as weinberg_two_stage_chiral_threshold_probe) ---
def b1_uv(nphi, nchi, nd):
    return [R(120 - 132 + 6 * nphi + 9 * nchi + 48 * nd, 30), R(120 - 220 + 10 * nphi + 5 * nchi + 20 * nd, 30), R(-7)]


def b1_ir(nh):
    return [R(120 + 3 * nh, 30), R(120 - 220 + 5 * nh, 30), R(-7)]


def b2_sm(nh):
    """Machacek-Vaughn 2-loop gauge matrix, N_g = 3 SM with N_H doublets."""
    return [[R(19, 5) + R(9, 50) * nh, R(9, 5) + R(9, 10) * nh, R(44, 5)],
            [R(3, 5) + R(3, 10) * nh, R(11, 3) + R(13, 6) * nh, R(12)],
            [R(11, 10), R(9, 2), R(-26)]]


def b2_lr(nphi, nchi, nd):
    """Effective 3x3 2-loop matrix on (alpha_1^eff, alpha_2L, alpha_3) above M_R under D-parity."""
    bbl = [R(7, 2) + R(9, 8) * nchi + 27 * nd, R(9, 2) + R(9, 4) * nchi + 36 * nd, R(4)]
    b2 = [R(3, 2) + R(3, 4) * nchi + 9 * nd, R(11, 3) + R(22, 3) * nphi + R(13, 6) * nchi + R(56, 3) * nd, R(12)]
    b3 = [R(1, 2), R(9), R(-26)]
    return [[R(2, 5) * bbl[j] + R(3, 5) * b2[j] for j in range(3)], b2, b3]


def shift(inv_hi, b1, b2, L):
    """Closed-form 2-loop leading-log step (Amaldi, de Boer & Furstenau 1991, eq. 6)."""
    one = [inv_hi[i] + b1[i] * L for i in range(3)]
    d = [0, 0, 0]
    for j in range(3):
        if b1[j] == 0:
            f = L / (4 * sp.pi * inv_hi[j])
        else:
            ratio = one[j] / inv_hi[j]
            if val(ratio) <= 0:
                raise ValueError(f"1-loop coupling hit Landau pole in leading-log step (j={j})")
            f = sp.log(ratio, evaluate=False) / (4 * sp.pi * b1[j])
        for i in range(3):
            d[i] += b2[i][j] * f
    return one, [one[i] + d[i] for i in range(3)]


def scale(L):
    """M_Z exp(2 pi L), kept unevaluated (no simplification of exp of logs)."""
    return sp.Mul(mz, sp.exp(sp.Mul(2, sp.pi, L, evaluate=False), evaluate=False), evaluate=False)


def invert(inv_aem, inv_as, inv_au, bu, bi):
    """(5/3) a1 + a2 = inv_aem, a3 = inv_as, solved for (L_IR, L_UV); exact 2x2 solve."""
    c_uv, c_ir = R(5, 3) * bu[0] + bu[1], R(5, 3) * bi[0] + bi[1]
    r1, r2 = inv_aem - R(8, 3) * inv_au, inv_as - inv_au
    det = c_ir * bu[2] - c_uv * bi[2]
    l_ir = (r1 * bu[2] - c_uv * r2) / det
    l_uv = (c_ir * r2 - bi[2] * r1) / det
    return l_ir, l_uv, (inv_au + bu[1] * l_uv + bi[1] * l_ir) / inv_aem


w = json.load(open('computations/standard_model/weinberg-threshold-inversion.witness.json'))
d, _ = base.run_probe()
cal = d['calibration_and_electroweak_scales']
inv_aem = X(cal['inv_alpha_EM_MZ_qou_internal_85dps'])
inv_au = X(cal['inv_alpha_U_kashaev_85dps'])
mz = X(cal['MZ_qou_onshell_GeV_85dps'])
arms = w['data']['meta']['arms'] if 'data' in w else w['meta']['arms']
k = [x for x in arms if x.startswith('type_b_gluon') and 'midpoint' in x][0]
inv_as = 1 / X(arms[k])
for name, (nphi, nchi, nd) in P.LR_MODELS.items():
    for nh in (1, 2):
        bu, bi = b1_uv(nphi, nchi, nd), b1_ir(nh)
        b2u, b2i = b2_lr(nphi, nchi, nd), b2_sm(nh)
        l_ir, l_uv, s2 = invert(inv_aem, inv_as, inv_au, bu, bi)
        # one perturbative step: two-loop shift at the previous scales, then re-solve
        res = []
        li, lu = l_ir, l_uv
        for it in range(2):
            amr1, amr2 = shift([inv_au] * 3, bu, b2u, lu)
            amz1, _ = shift(amr1, bi, b2i, li)
            _, amz2 = shift(amr2, bi, b2i, li)
            dl = [amz2[j] - amz1[j] for j in range(3)]
            li, lu, s2c = invert(inv_aem - (R(5, 3) * dl[0] + dl[1]), inv_as - dl[2], inv_au, bu, bi)
            res.append((nstr(scale(li), 4), nstr(scale(li + lu), 4),
                        nstr(s2c, 5)))
        print(name, nh, '1L s2', nstr(s2, 5), '| pert steps (MR,MU,s2):', res)
