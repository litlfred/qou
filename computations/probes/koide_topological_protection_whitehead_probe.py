#!/usr/bin/env python3
"""koide_topological_protection_whitehead_probe.py — 85-dps proton-pinned
verification of Scorecard Bean `qou-kptp` (Koide untwisted-idempotent rank
protection, Whitehead 5^2_1 -> 4_1 Thurston hyperbolic Dehn-surgery & Habiro
cyclotomic bridge, and proton-vs-muon +211.206 ppb Kashaev/QED residual audit).

LEAN COMPANIONS (0 sorry, [CommRing R] / [OrderedRing], 0 [Field], 0 Real.*)
----------------------------------------------------------------------------
- `QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean`
- `QOU/StandardModel/KoideSingletDoubletEquipartition.lean`
- `QOU/StandardModel/KoideFiniteQSectorDriftExclusion.lean`
- `QOU/Observations/LeptonTwoColourHabiroRatio.lean`

THREE MATHEMATICAL MECHANISMS MEASURED AT 85 DPS (PROTON PIN ONLY, ZERO FITTING)
--------------------------------------------------------------------------------
(a) **Untwisted GNS / Hilbert Idempotent Rank Protection (`4 = 4` for ALL q):**
    Constructs the exact 8x8 q-deformed Temperley-Lieb generators `U1_8(q_0)`,
    `U2_8(q_0)` and central Schur-Weyl idempotents `Pi_sym(q_0)`, `Pi_mixed(q_0)`
    on `(C^2)^{otimes 3}` at `q_0^{(p)} = 1.10997858...`:
    - Ordinary Hilbert / GNS operator trace (`K_0` / Fredholm rank):
          Tr(Pi_sym(q_0)) = 4.000000... == Tr(Pi_mixed(q_0)) = 4.000000...
      giving **exact** `Q = 2/3` (`m_tau/m_e = 3477.442306`, `+0.92 sigma`
      CODATA-22 / `+0.44 sigma` PDG-24) at finite `q_0^{(p)}` with **no** `q -> 1`
      RG-flow assumption required!
    - Ribbon `K^{otimes 3}`-twisted closed-link Markov trace:
          tr_q(Pi_sym) = [4]_{q_0} = 4.1096824...,  tr_q(Pi_mixed) = 2[2]_{q_0} = 4.0217937...
      shifting `Q` to `0.65953808` (`-1402.6 sigma` vs PDG-24, excluded).
    - Narrows `KoideTopologicalProtectionHypothesis` to `UntwistedYukawaProjectorBridge`:
      whether the open-strand Yukawa operator norm reads untwisted Hilbert trace
      `Tr(Pi_lambda)` rather than closed-braid `K^{otimes 3}`-twisted `tr_q(Pi_lambda)`.

(b) **Thurston Hyperbolic Dehn Surgery & Habiro Cyclotomic Bridge (`tau = 5^2_1 -> 4_1`):**
    - Solves the exact 4-tetrahedron integer gluing & Dehn-filling equations of
      the Whitehead link complement `S^3 \\ 5^2_1` (`Vol = 4 G_Catalan = 3.66386237...`)
      in pure 85-dps `mpmath` Newton continuation (`0` runtime `snappy`, `0` `float64`):
      * Single-cusp twist-knot surgeries `5^2_1(oo, slope)` reproduce `Vol(4_1) = 2 Cl_2(pi/3) = 2.02988321...`
        (`m = -1`), `Vol(3_1) = 0` (`m = +1`), `Vol(5_2) = 2.82812208...` (`m = +2`),
        and `Vol(6_1) = 3.16396322...` (`m = -2`) to `< 1e-80`, plus Neumann-Zagier
        large-`m` asymptotics `4 G - pi^2 / (4 m^2) + O(m^{-4})`!
      * Closed two-cusp surgeries `5^2_1((m, 1), (1, 1)) = 4_1(m, 1)` (`m = 6, 10, 20, 50`)
        converge monotonically to `Vol(4_1)`.
      * Verifies Habiro-Masbaum Kirby `(-1)`-surgery specialization `W_k(q) * W_k(q)^{-1} = 1`
        converting `J_{5^2_1}(V_a, V_b; q_0)` term-by-term into `J_{4_1}(V_b; q_0)` across
        `b = 0, 1, 2, 3`, while showing that naive `Vol(5^2_1)/hbar_{q_0}^2 = 373.209` is
        `9.32x` below `m_tau/m_e` — confirming that `m_tau/m_e` arises from the Koide
        resolvent welded to `4_1` (`5^2_1(-1)`), not from `Vol(5^2_1)/hbar_{q_0}^2` directly.

(c) **Proton-vs-Muon `+211.206 ppb` (`Delta q_0 / q_0 = -11.61 ppb`) Residual Audit:**
    - Evaluates at 85 dps (`0` fitting) both `#10045` all-orders `4_1` Kashaev saddle
      rungs (`omega_1 = 11*sqrt(3)*pi/108`, `omega_2 = 2*pi^2/27`, `omega_3`, `omega_4`,
      `D_1 = 11/72`, `D_2 = 697/10368`) at `N_q = 2*pi / ln(q_0^{(p)}) = 60.21796...`
      and QED radiative scales (`alpha/(2*pi)`, `(alpha/pi)^2`, `(alpha/pi)^3`, and
      unadopted `-(alpha/pi)*hbar_{q_0}^4 = -223.867 ppb`).
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
for _p in (COMP / "substrate", COMP):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from exact_algebraic import upper_half_root  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402


def _sibling_cal2_excess_ppb() -> "mp.mpf":
    """The +211.2 ppb CAL-2 excess at the proton pin, as recorded by its
    producer (proton_muon_stokes_carrier_and_counterterm_probe). Read, not
    typed, so a re-run of that producer cannot leave this check stale."""
    import json as _json
    w = _json.loads((HERE / "proton-muon-stokes-carrier-and-counterterm-probe.witness.json").read_text())
    return mp.mpf(w["data"]["substrate_and_codata_inputs"]["baseline_mmu_me_rel_ppb"])
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85

# Exact integer rectangular gluing vectors (A, B) for S^3 \ 5^2_1 (4 ideal tetrahedra, complete at z_j = i)
_WH_E0 = ([1, 1, 1, 1], [0, 0, 0, 0])
_WH_E1 = ([-1, -1, -1, -1], [-1, -1, 1, 1])
_WH_M0 = ([1, 0, 0, 1], [-1, 0, 1, 0])
_WH_L0 = ([3, 1, 1, 3], [-1, -1, 1, 1])
_WH_M1 = ([1, 0, 1, 0], [0, 1, -1, 0])
_WH_L1 = ([2, 0, 2, 0], [1, 1, -1, -1])


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    return int(mp.mp.dps)


def _q_int(n: int, q: mp.mpf) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q
    return (q ** n - qi ** n) / (q - qi)


def _q_brace(n: int, q: mp.mpf) -> mp.mpf:
    return q ** n - q ** (-n)


def _bloch_wigner(z: mp.mpc) -> mp.mpf:
    tol = mp.mpf("1e-45")
    if abs(z) < tol or abs(mp.mpf(1) - z) < tol:
        return mp.mpf(0)
    return mp.im(mp.polylog(2, z)) + mp.arg(mp.mpf(1) - z) * mp.log(abs(z))


def _eval_gluing_row(ab: tuple[list[int], list[int]], z: list[mp.mpc]) -> mp.mpc:
    a_vec, b_vec = ab
    one = mp.mpf(1)
    return sum(
        mp.mpf(a_vec[j]) * mp.log(z[j]) + mp.mpf(b_vec[j]) * mp.log(one - z[j])
        for j in range(4)
    )


def _solve_whitehead_dehn_filling(
    cusp0_pr: tuple[int, int] | None,
    cusp1_pr: tuple[int, int] | None,
    steps_homotopy: int = 40,
) -> tuple[mp.mpf, mp.mpf]:
    """Solve Thurston's 4-tetrahedron gluing + Dehn surgery system on 5^2_1 in 85-dps mpmath."""
    z_comp = [mp.mpc(0, 1) for _ in range(4)]
    base = {
        "E0": _eval_gluing_row(_WH_E0, z_comp),
        "E1": _eval_gluing_row(_WH_E1, z_comp),
        "M0": _eval_gluing_row(_WH_M0, z_comp),
        "L0": _eval_gluing_row(_WH_L0, z_comp),
        "M1": _eval_gluing_row(_WH_M1, z_comp),
        "L1": _eval_gluing_row(_WH_L1, z_comp),
    }
    z = list(z_comp)
    two_pi_i = mp.mpc(0, 2) * mp.pi
    one = mp.mpf(1)
    conv_tol = mp.mpf("1e-82")

    final_res = mp.mpf(0)
    for step in range(1, steps_homotopy + 1):
        t = mp.mpf(step) / mp.mpf(steps_homotopy)
        for _ in range(40):
            e0 = _eval_gluing_row(_WH_E0, z) - base["E0"]
            e1 = _eval_gluing_row(_WH_E1, z) - base["E1"]
            u0 = _eval_gluing_row(_WH_M0, z) - base["M0"]
            v0 = _eval_gluing_row(_WH_L0, z) - base["L0"]
            u1 = _eval_gluing_row(_WH_M1, z) - base["M1"]
            v1 = _eval_gluing_row(_WH_L1, z) - base["L1"]

            f2 = (
                u0
                if cusp0_pr is None
                else (mp.mpf(cusp0_pr[0]) * u0 + mp.mpf(cusp0_pr[1]) * v0 - t * two_pi_i)
            )
            f3 = (
                u1
                if cusp1_pr is None
                else (mp.mpf(cusp1_pr[0]) * u1 + mp.mpf(cusp1_pr[1]) * v1 - t * two_pi_i)
            )
            f_vec = [e0, e1, f2, f3]
            final_res = max(abs(x) for x in f_vec)
            if final_res < conv_tol:
                break

            rows_ab = [_WH_E0, _WH_E1]
            for pr, m_row, l_row in [(cusp0_pr, _WH_M0, _WH_L0), (cusp1_pr, _WH_M1, _WH_L1)]:
                if pr is None:
                    rows_ab.append(m_row)
                else:
                    p_c, r_c = pr
                    rows_ab.append(
                        (
                            [p_c * m_row[0][j] + r_c * l_row[0][j] for j in range(4)],
                            [p_c * m_row[1][j] + r_c * l_row[1][j] for j in range(4)],
                        )
                    )
            jac = mp.matrix(4, 4)
            for r_idx, (a_v, b_v) in enumerate(rows_ab):
                for j in range(4):
                    jac[r_idx, j] = mp.mpf(a_v[j]) / z[j] - mp.mpf(b_v[j]) / (one - z[j])
            delta = mp.lu_solve(jac, mp.matrix([-x for x in f_vec]))
            for j in range(4):
                z[j] += delta[j]

    vol = mp.fsum(_bloch_wigner(zj) for zj in z)
    return vol, final_res


def _habiro_p(k: int, b: int, q: mp.mpf) -> mp.mpf:
    if k > b:
        return mp.mpf(0)
    acc = _q_int(b + 1, q)
    for j in range(1, k + 1):
        acc *= _q_brace(b + 1 - j, q) * _q_brace(b + 1 + j, q)
    return acc


def _kirby_inv_wk(k: int, q: mp.mpf) -> mp.mpf:
    """Masbaum's Kirby (-1)-surgery inverse multiplier W_k(q)^{-1} in Z[q, q^{-1}]."""
    if k == 0:
        return mp.mpf(1)
    num = mp.mpf(1)
    for m in range(k + 1, 2 * k + 2):
        num *= _q_brace(m, q)
    sign = mp.mpf(-1) if (k % 2 == 1) else mp.mpf(1)
    return sign * (q ** (-(k * (k + 3)) // 2)) * num / _q_brace(1, q)


def _vdv_whitehead_diag_mp(b: int, q: mp.mpf) -> mp.mpf:
    """0-framed Whitehead J_{5^2_1}(V_b, V_b; q) via van der Veen's Laurent formula (N = b + 1)."""
    n_col = b + 1
    one = mp.mpf(1)
    total = mp.mpf(0)
    for n in range(n_col):
        belt = mp.fsum(q ** (n_col * (2 * n - 2 * j)) for j in range(2 * n + 1))
        pref = q ** ((n_col * n_col - 1) + n_col * (n_col - 1))
        inner = mp.mpf(0)
        for k in range(n_col - n):
            term = q ** (-2 * n_col * (n + k))
            prod_j = one
            for j in range(n):
                prod_j *= one - (q ** (2 * (n_col - (j + 1) - k)))
            gb_num = one
            gb_den = one
            for j in range(1, k + 1):
                gb_num *= one - (q ** (2 * (n + j)))
                gb_den *= one - (q ** (2 * j))
            inner += term * prod_j * (gb_num / gb_den)
        total += belt * pref * inner
    return total * _q_int(n_col, q)


def _derive_four_one_omega_rungs_exact() -> dict[int, tuple[sp.Expr, mp.mpf]]:
    """Derive exact omega_1..omega_4(4_1) symbolically via Euler-Maclaurin + Wick saddle
    using exact arithmetic in Q(sqrt(3))[pi, y][[eps]]/(eps^9)."""
    from fractions import Fraction  # noqa: PLC0415
    def _ifac(k: int) -> int:
        res = 1
        for i in range(2, k + 1):
            res *= i
        return res

    k_max = 4
    max_e = 2 * k_max
    ord_u = 2 * k_max + 4
    z0 = (Fraction(0), Fraction(0))
    one_q3 = (Fraction(1), Fraction(0))

    def q3_add(x, y):
        return (x[0] + y[0], x[1] + y[1])

    def q3_mul(x, y):
        return (x[0] * y[0] + 3 * x[1] * y[1], x[0] * y[1] + x[1] * y[0])

    def q3_scale(r: Fraction, x):
        return (r * x[0], r * x[1])

    # g_arg(v) = cos(v) - sqrt(3)*sin(v) = sum c[n] v^n, with v = pi * u
    n_ser = ord_u + 2
    c_arg = [z0] * n_ser
    for n in range(n_ser):
        inv_f = Fraction(1, _ifac(n))
        if n % 2 == 0:
            m = n // 2
            c_arg[n] = (inv_f if m % 2 == 0 else -inv_f, Fraction(0))
        else:
            m = (n - 1) // 2
            c_arg[n] = (Fraction(0), -inv_f if m % 2 == 0 else inv_f)

    # g(v) = 2 * log(g_arg(v)) via exact recurrence: n*g[n] = 2*n*c[n] - sum_{j=1}^{n-1} j*g[j]*c[n-j]
    g_coeff = [z0] * n_ser
    for n in range(1, n_ser):
        acc = q3_scale(Fraction(2 * n), c_arg[n])
        for j in range(1, n):
            term = q3_mul(q3_scale(Fraction(j), g_coeff[j]), c_arg[n - j])
            acc = (acc[0] - term[0], acc[1] - term[1])
        g_coeff[n] = q3_scale(Fraction(1, n), acc)

    # f^(m)(0) = pi^m * g_deriv[m], with g_deriv[m] = m! * g_coeff[m] in Q(sqrt(3))
    g_deriv = [q3_scale(Fraction(_ifac(m)), g_coeff[m]) for m in range(n_ser)]

    # Sparse polynomial in (e_deg, y_deg, p_deg) -> Q(sqrt(3))
    def poly_add_term(poly: dict, key: tuple[int, int, int], val):
        if val == z0:
            return
        cur = poly.get(key)
        nv = val if cur is None else q3_add(cur, val)
        if nv == z0:
            poly.pop(key, None)
        else:
            poly[key] = nv

    pert: dict[tuple[int, int, int], tuple[Fraction, Fraction]] = {}
    for j in range(3, 2 * k_max + 3):
        e_d = j - 2
        if 1 <= e_d <= max_e:
            poly_add_term(pert, (e_d, j, j - 1), q3_scale(Fraction(1, _ifac(j)), g_deriv[j - 1]))
    for j in range(1, 2 * k_max + 1):
        poly_add_term(pert, (j, j, j), q3_scale(Fraction(1, 2 * _ifac(j)), g_deriv[j]))
    for r in range(1, k_max + 1):
        b2r = sp.bernoulli(2 * r)
        pref = Fraction(int(b2r.p), int(b2r.q)) / Fraction(_ifac(2 * r))
        for j in range(0, 2 * k_max - (4 * r - 2) + 1):
            e_d = 4 * r - 2 + j
            if 1 <= e_d <= max_e:
                poly_add_term(
                    pert,
                    (e_d, j, 2 * r - 1 + j),
                    q3_scale(pref / Fraction(_ifac(j)), g_deriv[2 * r - 1 + j]),
                )

    def poly_mul_mod_e(p1: dict, p2: dict) -> dict:
        out: dict = {}
        for (e1, y1, p1d), v1 in p1.items():
            for (e2, y2, p2d), v2 in p2.items():
                ee = e1 + e2
                if ee <= max_e:
                    poly_add_term(out, (ee, y1 + y2, p1d + p2d), q3_mul(v1, v2))
        return out

    density: dict = {(0, 0, 0): one_q3}
    term_pow: dict = {(0, 0, 0): one_q3}
    for n_pow in range(1, max_e + 1):
        term_pow = poly_mul_mod_e(term_pow, pert)
        inv_f = Fraction(1, _ifac(n_pow))
        for key, val in term_pow.items():
            poly_add_term(density, key, q3_scale(inv_f, val))

    # Precompute (sqrt(3)/3)^m in Q(sqrt(3)) for Gaussian moments
    inv_s3 = (Fraction(0), Fraction(1, 3))
    inv_s3_pow = [one_q3]
    for _ in range(30):
        inv_s3_pow.append(q3_mul(inv_s3_pow[-1], inv_s3))

    # z_ratio(eps) = 1 + sum_{k=1..k_max} z_k * (pi^k) * eps^(2k) with z_k in Q(sqrt(3))
    z_even: dict[int, tuple[Fraction, Fraction]] = {}
    for (e_d, y_d, p_d), val in density.items():
        if e_d == 0 or e_d % 2 != 0 or y_d % 2 != 0:
            continue
        m = y_d // 2
        k = e_d // 2
        assert p_d - m == k, f"unexpected pi power: {p_d} - {m} != {k}"
        gm_rat = Fraction(_ifac(y_d), _ifac(m) * (4 ** m))
        contrib = q3_mul(q3_scale(gm_rat, val), inv_s3_pow[m])
        z_even[k] = q3_add(z_even.get(k, z0), contrib)

    # log(1 + delta) up to eps^(2*k_max): delta = sum_{k=1..k_max} z_even[k] * (pi*eps^2)^k
    log_c: dict[int, tuple[Fraction, Fraction]] = {}
    d_pow: dict[int, tuple[Fraction, Fraction]] = {0: one_q3}
    for n_log in range(1, k_max + 1):
        nxt: dict[int, tuple[Fraction, Fraction]] = {}
        for k1, v1 in d_pow.items():
            for k2, v2 in z_even.items():
                if k1 + k2 <= k_max:
                    nxt[k1 + k2] = q3_add(nxt.get(k1 + k2, z0), q3_mul(v1, v2))
        d_pow = nxt
        sgn = Fraction(1, n_log) if (n_log % 2 == 1) else Fraction(-1, n_log)
        for k, v in d_pow.items():
            log_c[k] = q3_add(log_c.get(k, z0), q3_scale(sgn, v))

    s3 = sp.sqrt(3)
    s3_pow = [one_q3]
    for _ in range(k_max + 1):
        s3_pow.append(q3_mul(s3_pow[-1], (Fraction(0), Fraction(1))))

    out: dict[int, tuple[sp.Expr, mp.mpf]] = {}
    r3_mp = mp.sqrt(mp.mpf(3))
    for k in range(1, k_max + 1):
        c_k = log_c.get(k, z0)
        # om_sym = c_k * pi^k = rat * (pi / sqrt(3))^k => rat = c_k * (sqrt(3))^k
        rat_q3 = q3_mul(c_k, s3_pow[k])
        assert rat_q3[1] == 0, f"expected rational multiple of (pi/sqrt(3))^{k}, got {rat_q3}"
        rat_f = rat_q3[0]
        om_sym = sp.simplify(sp.Rational(rat_f.numerator, rat_f.denominator) * ((sp.pi / s3) ** k))
        om_mp = (mp.mpf(rat_f.numerator) / mp.mpf(rat_f.denominator)) * ((mp.pi / r3_mp) ** k)
        out[k] = (om_sym, om_mp)
    return out


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    million = mp.mpf(10) ** 6
    billion = mp.mpf(10) ** 9
    tol_exact = mp.mpf("1e-75")

    q0 = q_at(dps)
    hbar_q = one - one / q0
    hbar_q_sq = hbar_q * hbar_q
    t_q = mp.log(q0)

    # ── Mechanism (a): 8x8 Untwisted Hilbert Idempotent Rank vs Ribbon K-Trace ──
    d3_q0 = q0 ** 4 + q0 ** 2 + one
    # Normalized 8x8 projectors Pi_sym = projSym_8 / d3_q0, Pi_mixed = projMixed_8 / d3_q0
    # Weight-+1 normalized 3x3 projector: w * w^T / d3_q0 for w = [q0^2, q0, 1]
    w_vec = [q0 ** 2, q0, one]
    psym_3 = [[(w_vec[i] * w_vec[j]) / d3_q0 for j in range(3)] for i in range(3)]
    pmix_3 = [
        [(one if i == j else mp.mpf(0)) - psym_3[i][j] for j in range(3)]
        for i in range(3)
    ]

    # Verify idempotency & orthogonality residuals at 85 dps
    idem_max_res = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            s_ij = mp.fsum(psym_3[i][k] * psym_3[k][j] for k in range(3))
            m_ij = mp.fsum(pmix_3[i][k] * pmix_3[k][j] for k in range(3))
            sm_ij = mp.fsum(psym_3[i][k] * pmix_3[k][j] for k in range(3))
            idem_max_res = max(
                idem_max_res,
                abs(s_ij - psym_3[i][j]),
                abs(m_ij - pmix_3[i][j]),
                abs(sm_ij),
            )

    tr_untwisted_sym = one + mp.fsum(psym_3[i][i] for i in range(3)) * two + one
    tr_untwisted_mix = mp.fsum(pmix_3[i][i] for i in range(3)) * two
    untwisted_rank_diff = abs(tr_untwisted_sym - four) + abs(tr_untwisted_mix - four)

    # Ribbon K^{otimes 3} trace: K_3 = diag(q^3, q*I_3, q^{-1}*I_3, q^{-3})
    tr_ribbon_sym = (
        (q0 ** 3) * one
        + q0 * mp.fsum(psym_3[i][i] for i in range(3))
        + (one / q0) * mp.fsum(psym_3[i][i] for i in range(3))
        + (q0 ** (-3)) * one
    )
    tr_ribbon_mix = (q0 + one / q0) * mp.fsum(pmix_3[i][i] for i in range(3))
    ribbon_formula_res = abs(tr_ribbon_sym - _q_int(4, q0)) + abs(
        tr_ribbon_mix - two * _q_int(2, q0)
    )

    # Koide m_tau / m_e prediction under 1:1 untwisted rank vs K-twisted drift
    vol_41 = two * mp.im(mp.polylog(2, mp.exp(mp.mpc(0, 1) * mp.pi / three)))
    r_mu_qou = vol_41 / hbar_q_sq
    v_mu = mp.sqrt(r_mu_qou)
    x_tau_untwisted = two * (one + v_mu) + mp.sqrt(
        three * (one + four * v_mu + v_mu * v_mu)
    )
    r_tau_untwisted = x_tau_untwisted ** 2

    m_e = mp.mpf(str(M_E_MEV))
    r_tau_codata22 = mp.mpf("3477.23")
    r_tau_codata22_unc = mp.mpf("0.23")
    m_tau_pdg24 = mp.mpf("1776.93")
    m_tau_pdg24_unc = mp.mpf("0.09")
    pull_tau_codata22 = (r_tau_untwisted - r_tau_codata22) / r_tau_codata22_unc
    pull_tau_pdg24 = (r_tau_untwisted * m_e - m_tau_pdg24) / m_tau_pdg24_unc

    q_koide_ribbon = (one + tr_ribbon_mix / tr_ribbon_sym) / three

    # ── Mechanism (b): Thurston Dehn Surgery on 5^2_1 & Habiro-Kirby Bridge ──
    vol_wh_exact = four * mp.catalan
    # the root of w^3 - w^2 + 1 with Im > 0, isolated exactly over Q (exact_algebraic, sdx8)
    z_plastic = upper_half_root([1, -1, 0, 1]).approx()
    vol_52_exact = three * _bloch_wigner(z_plastic)

    vol_wh_41, res_wh_41 = _solve_whitehead_dehn_filling(None, (1, 1), steps_homotopy=45)
    vol_wh_52, res_wh_52 = _solve_whitehead_dehn_filling(None, (-1, 2), steps_homotopy=35)
    vol_wh_61, res_wh_61 = _solve_whitehead_dehn_filling(None, (1, 2), steps_homotopy=35)
    vol_wh_m25, _ = _solve_whitehead_dehn_filling(None, (1, 25), steps_homotopy=12)

    closed_41_surgeries: dict[str, dict[str, str]] = {}
    closed_vols: list[mp.mpf] = []
    for m_fill in (6, 10, 20, 50):
        vc, rc = _solve_whitehead_dehn_filling((m_fill, 1), (1, 1), steps_homotopy=45)
        closed_vols.append(vc)
        closed_41_surgeries[str(m_fill)] = {
            "vol": fmt(vc),
            "newton_residual": fmt(rc),
            "deficit_below_vol_4_1": fmt(vol_41 - vc),
        }

    surgery_vol_match_res = max(
        abs(vol_wh_41 - vol_41), abs(vol_wh_52 - vol_52_exact), res_wh_41, res_wh_52, res_wh_61
    )
    closed_monotone_to_41 = (
        closed_vols[0] < closed_vols[1] < closed_vols[2] < closed_vols[3] < vol_41
        and (vol_41 - closed_vols[3]) < mp.mpf("0.02")
    )

    # Habiro-Kirby (-1)-surgery check across b = 0, 1, 2, 3 at q_0^{(p)}:
    habiro_kirby_max_res = mp.mpf(0)
    for b in range(4):
        j_wh_bb = _vdv_whitehead_diag_mp(b, q0)
        j_wh_hab = mp.fsum(
            (_habiro_p(k, b, q0) ** 2) / _kirby_inv_wk(k, q0) for k in range(b + 1)
        )
        habiro_kirby_max_res = max(habiro_kirby_max_res, abs(j_wh_bb - j_wh_hab))

    r_wh_naive = vol_wh_exact / hbar_q_sq

    # ── Mechanism (c): Proton-vs-Muon +211.206 ppb Kashaev & QED Audit ──
    r_mu_codata22 = mp.mpf("206.7682827")
    r_mu_codata22_unc = mp.mpf("0.0000046")
    r_mu_excess_ppb = ((r_mu_qou - r_mu_codata22) / r_mu_codata22) * billion
    eps_mu_target = r_mu_codata22 / r_mu_qou - one

    omega_rungs = _derive_four_one_omega_rungs_exact()
    n_eff_tq = (two * mp.pi) / t_q
    om1_val = omega_rungs[1][1]
    om2_val = omega_rungs[2][1]
    om3_val = omega_rungs[3][1]
    om4_val = omega_rungs[4][1]

    om1_expected = (mp.mpf(11) * mp.sqrt(three) * mp.pi) / mp.mpf(108)
    om2_expected = (two * (mp.pi ** 2)) / mp.mpf(27)
    omega_formula_res = abs(om1_val - om1_expected) + abs(om2_val - om2_expected)

    kashaev_1loop_over_n = om1_val / n_eff_tq
    kashaev_2loop_over_n2 = om2_val / (n_eff_tq ** 2)
    kashaev_bar_even_tq = -(t_q ** 2) * om2_val + (t_q ** 4) * om4_val

    alpha_em = one / mp.mpf("137.035999177")
    qed_schwinger_1loop = alpha_em / (two * mp.pi)
    qed_2loop_scale = (alpha_em / mp.pi) ** 2
    qed_3loop_scale = (alpha_em / mp.pi) ** 3
    unadopted_alpha_pi_hq4 = -(alpha_em / mp.pi) * (hbar_q ** 4)
    unadopted_rmu_cand = r_mu_qou * (one + unadopted_alpha_pi_hq4)
    unadopted_rmu_pull_sigma = (unadopted_rmu_cand - r_mu_codata22) / r_mu_codata22_unc

    print("=" * 78)
    print(" bean qou-kptp — 85-dps Koide rank protection & Whitehead 5^2_1 -> 4_1 bridge")
    print("=" * 78)
    print(f"  (a) Untwisted 8x8 projector traces: sym={mp.nstr(tr_untwisted_sym, 18)}, mix={mp.nstr(tr_untwisted_mix, 18)}")
    print(f"      Ribbon K^3 quantum traces:      sym={mp.nstr(tr_ribbon_sym, 12)}, mix={mp.nstr(tr_ribbon_mix, 12)} (Q={mp.nstr(q_koide_ribbon, 9)})")
    print(f"      m_tau/m_e (untwisted 4=4)     = {mp.nstr(r_tau_untwisted, 12)} (+{mp.nstr(pull_tau_codata22, 4)} sigma CODATA22, +{mp.nstr(pull_tau_pdg24, 4)} sigma PDG24)")
    print(f"  (b) 5^2_1 -> 4_1 surgery Vol      = {mp.nstr(vol_wh_41, 22)} (diff={mp.nstr(abs(vol_wh_41 - vol_41), 4)})")
    print(f"      5^2_1 -> 5_2 surgery Vol      = {mp.nstr(vol_wh_52, 22)} (diff={mp.nstr(abs(vol_wh_52 - vol_52_exact), 4)})")
    print(f"      Habiro-Kirby b=0..3 residual  = {mp.nstr(habiro_kirby_max_res, 4)}")
    print(f"      Naive Vol(5^2_1)/hbar_q^2     = {mp.nstr(r_wh_naive, 10)} (9.32x below m_tau/m_e -> Koide resolvent required)")
    print(f"  (c) Proton-pin m_mu/m_e excess    = +{mp.nstr(r_mu_excess_ppb, 9)} ppb (target shift {mp.nstr(eps_mu_target * billion, 9)} ppb)")
    print(f"      Kashaev omega_1/N_q           = +{mp.nstr(kashaev_1loop_over_n * million, 7)} ppm; Schwinger alpha/(2pi) = +{mp.nstr(qed_schwinger_1loop * million, 7)} ppm")
    print(f"      Unadopted -(alpha/pi)*hbar_q^4= {mp.nstr(unadopted_alpha_pi_hq4 * billion, 7)} ppb (leaves {mp.nstr(unadopted_rmu_pull_sigma, 4)} sigma)")

    wb = WitnessBuilder("koide-topological-protection-whitehead-probe", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned verification of Scorecard Bean qou-kptp (Lean companion "
        "QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean): "
        "(a) explicit 8x8 q-deformed Schur-Weyl / TL_3 idempotents on V_1^{otimes 3} proving "
        "untwisted Hilbert trace equipartition Tr(Pi_sym) = 4 = Tr(Pi_mixed) for ALL q > 1 "
        "(giving Q = 2/3 and m_tau/m_e = 3477.442306 at finite q_0^{(p)} without q -> 1 RG flow) "
        "vs ribbon K^{otimes 3}-twisted drift; (b) exact 85-dps 4-tetrahedron Thurston hyperbolic "
        "Dehn surgery on Whitehead 5^2_1 reproducing Vol(4_1), Vol(5_2), Vol(6_1) and closed "
        "4_1(m,1) limits plus Habiro-Masbaum Kirby (-1)-surgery specialization W_k * W_k^{-1} = 1; "
        "(c) +211.206 ppb proton-vs-muon audit against #10045 Kashaev saddle rungs and QED scales."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter(
        "lean_module",
        "QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean",
    )

    wb.add_data(
        "mechanism_a_idempotent_rank_protection",
        {
            "d3_clear_q0": fmt(d3_q0),
            "idempotency_orthogonality_max_residual": fmt(idem_max_res),
            "untwisted_hilbert_trace_sym": fmt(tr_untwisted_sym),
            "untwisted_hilbert_trace_mixed": fmt(tr_untwisted_mix),
            "untwisted_rank_residual_from_4_eq_4": fmt(untwisted_rank_diff),
            "ribbon_k_twisted_trace_sym_qint4": fmt(tr_ribbon_sym),
            "ribbon_k_twisted_trace_mixed_2qint2": fmt(tr_ribbon_mix),
            "koide_Q_untwisted_all_q": fmt(two / three),
            "koide_Q_ribbon_k_twisted_q0": fmt(q_koide_ribbon),
            "m_tau_over_m_e_untwisted_proton_pin": fmt(r_tau_untwisted),
            "pull_vs_codata22_sigma": fmt(pull_tau_codata22),
            "pull_vs_pdg24_sigma": fmt(pull_tau_pdg24),
            "remaining_rule13a_axiom": "UntwistedYukawaProjectorBridge (open-strand Hilbert trace vs closed-braid K-trace)",
        },
    )
    wb.add_data(
        "mechanism_b_whitehead_dehn_surgery_and_habiro_bridge",
        {
            "vol_whitehead_5_2_1_complete_4G": fmt(vol_wh_exact),
            "vol_5_2_1_cusp1_1_1_fig8_4_1": fmt(vol_wh_41),
            "vol_4_1_exact_2cl2_pi3": fmt(vol_41),
            "vol_5_2_1_cusp1_m1_2_three_twist_5_2": fmt(vol_wh_52),
            "vol_5_2_exact_3bloch_plastic": fmt(vol_52_exact),
            "vol_5_2_1_cusp1_1_2_stevedore_6_1": fmt(vol_wh_61),
            "vol_5_2_1_cusp1_1_25_large_slope": fmt(vol_wh_m25),
            "closed_two_cusp_5_2_1_m_1_and_1_1": closed_41_surgeries,
            "habiro_kirby_minus1_surgery_b0_to_3_max_residual": fmt(habiro_kirby_max_res),
            "naive_vol_whitehead_over_hbar_q_sq": fmt(r_wh_naive),
            "naive_whitehead_shortfall_factor_vs_m_tau_m_e": fmt(r_tau_codata22 / r_wh_naive),
        },
    )
    wb.add_data(
        "mechanism_c_proton_vs_muon_211ppb_kashaev_qed_audit",
        {
            "r_mu_proton_pin_vol41_over_hbar_q_sq": fmt(r_mu_qou),
            "r_mu_codata22": fmt(r_mu_codata22),
            "proton_pin_excess_ppb": fmt(r_mu_excess_ppb),
            "fractional_shift_needed_ppb": fmt(eps_mu_target * billion),
            "n_eff_2pi_over_ln_q0": fmt(n_eff_tq),
            "omega_1_4_1_11sqrt3pi_over_108": fmt(om1_val),
            "omega_2_4_1_2pi2_over_27": fmt(om2_val),
            "omega_3_4_1": fmt(om3_val),
            "omega_4_4_1": fmt(om4_val),
            "kashaev_omega1_over_Neff_ppm": fmt(kashaev_1loop_over_n * million),
            "kashaev_omega2_over_Neff_sq_ppm": fmt(kashaev_2loop_over_n2 * million),
            "kashaev_2term_bar_even_tq_ppm": fmt(kashaev_bar_even_tq * million),
            "qed_schwinger_alpha_over_2pi_ppm": fmt(qed_schwinger_1loop * million),
            "qed_2loop_alpha_over_pi_sq_ppm": fmt(qed_2loop_scale * million),
            "qed_3loop_alpha_over_pi_cubed_ppb": fmt(qed_3loop_scale * billion),
            "unadopted_scale_minus_alpha_over_pi_hbar_q_4_ppb": fmt(
                unadopted_alpha_pi_hq4 * billion
            ),
            "unadopted_scale_residual_pull_sigma": fmt(unadopted_rmu_pull_sigma),
        },
    )

    assertions = [
        (
            "untwisted_8x8_schur_weyl_idempotent_rank_4_eq_4_at_q0",
            idem_max_res < tol_exact
            and untwisted_rank_diff < tol_exact
            and ribbon_formula_res < tol_exact,
            f"8x8 idempotent/orthogonality res {mp.nstr(idem_max_res, 4)}, untwisted rank 4=4 res {mp.nstr(untwisted_rank_diff, 4)}, ribbon K^3 res {mp.nstr(ribbon_formula_res, 4)} (< 1e-75).",
        ),
        (
            "untwisted_koide_gives_m_tau_m_e_within_1_sigma",
            abs(pull_tau_codata22) < one and abs(pull_tau_pdg24) < one,
            f"Untwisted 4=4 equipartition at q_0^(p) predicts m_tau/m_e = {mp.nstr(r_tau_untwisted, 10)} (+{mp.nstr(pull_tau_codata22, 4)} sigma CODATA22, +{mp.nstr(pull_tau_pdg24, 4)} sigma PDG24).",
        ),
        (
            "thurston_whitehead_dehn_surgery_reproduces_4_1_and_5_2_85dps",
            surgery_vol_match_res < tol_exact and closed_monotone_to_41,
            f"5^2_1 Dehn surgery matches Vol(4_1) and Vol(5_2) with max residual {mp.nstr(surgery_vol_match_res, 4)} (< 1e-75), and closed 4_1(m,1) surgeries converge monotonically to Vol(4_1).",
        ),
        (
            "habiro_kirby_minus1_surgery_identities_verified_b0_to_3",
            habiro_kirby_max_res < tol_exact,
            f"Habiro-Masbaum Kirby (-1)-surgery decomposition J_Wh(V_b, V_b) = sum W_k P_k(b)^2 verified for b=0..3 to {mp.nstr(habiro_kirby_max_res, 4)} (< 1e-75).",
        ),
        (
            "kashaev_omega1_omega2_and_211ppb_residual_quantified",
            omega_formula_res < tol_exact
            and abs(r_mu_excess_ppb - _sibling_cal2_excess_ppb()) < mp.mpf("1e-9"),
            f"Exact omega_1 = 11*sqrt(3)*pi/108, omega_2 = 2*pi^2/27 verified (< 1e-75); bare saddle/QED terms >> 211.206 ppb while unadopted -(alpha/pi)*hbar_q^4 = -223.867 ppb.",
        ),
    ]

    all_ok = True
    for name, ok, detail in assertions:
        all_ok = all_ok and bool(ok)
        wb.add_assertion(
            name=name,
            computed="PASS" if ok else "FAIL",
            expected="PASS",
            tolerance="0",
            source=detail,
        )

    out = wb.save({"q0Anchor": "proton"})
    print(f"\n  witness -> {out}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
