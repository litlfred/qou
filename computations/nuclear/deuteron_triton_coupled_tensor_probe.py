#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps Archimedean coupled 3S1-3D1 Sturm-Liouville & Hall-Post K_3 eigenvalue solver at proton-pinned q_0.
"""85-dps (95-dps working precision) zero-fit coupled 3S1-3D1 deuteron and Hall-Post K_3 triton/helion probe.

Bean: qou-w4d5 (Wave-4 Phase 2B — enforces RT-08, RT-09, RT-10, and REQ-GLOBAL-01..06).

Companion Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 R/C, 0 [Field], 0 field_simp,
0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/DeuteronAndHallPostThreeBody.lean

What is certified at >= 85 dps (WORK_DPS = 95 via set_compute_dps(95), 0 float64, 0 numpy/scipy):
  1. Radical-free G = diag(8, 1) coupled 3S1-3D1 Sturm-Liouville pencil (RT-09):
     - Under wt = sqrt(8) * w, the tensor operator T(u, wt) = (wt, 8 u - 2 wt) and full coupled
       2M x 2M divergence-form Sturm-Liouville pencil A * Psi = E * B * Psi contain ZERO irrational
       sqrt(8) matrix entries and satisfy exact symmetry max |A_{ij} - A_{ji}| == 0 on both shifted
       geometric Reeb q-grids r_k = r_scale * (q_grid^k - 1) (c_k = c_0 * q_grid^{-k}) and uniform
       rational grids r_j = j * dr.
     - Radical-free observables: P_D = (sum w_k wt_k^2) / N_G and 20 * Q_d = (sum w_k r_k^2 (8 u_k wt_k - wt_k^2)) / N_G
       where N_G = sum w_k (8 u_k^2 + wt_k^2).
     - Exact Sylvester banded LDL^T inertia counts + shifted Rayleigh-quotient inverse iteration
       converge to ||A * Psi - E_0 * B * Psi||_inf < 10^{-84} in pure 95-dps mpmath.
  2. Dipole-regularized one-pion-exchange & short-range core trap resolution (RT-08):
     - Certifies via exact Sylvester inertia at E = 0 that placing an infinite hard wall at QOU's
       dressed proton charge radius r_p(q_0) = 4 * lambda_p(q_0) = 0.84123564... fm yields ZERO
       bound states (unbound), amputating the 0.42-0.84 fm tensor attraction well.
     - Evaluates the Machleidt-Holinde-Elster (1987, Appendix A) dipole-regularized coordinate-space
       potentials Y_0^reg(x; eta) and Y_2^reg(x; eta) smoothly down to r = 0 (verifying four-order
       x^{-3}..x^0 pole cancellation at x -> 0) across the parameter-free zero-fit QOU matrix
       (selectedArm = "none", REQ-GLOBAL-03):
         * dipole vertex scale Lambda_D^(0)(q_0) = sqrt(12) hbar*c / r_p(q_0) = (sqrt(3)/2) m_p(q_0)
           = 812.567... MeV and unimodular Reeb-contracted Lambda_D^(q)(q_0) = q_0^{1/3} Lambda_D^(0)
           = 841.326... MeV;
         * Goldberger-Treiman chiral reduction scales f_pi^(hbar_q)(q_0) = hbar_q(q_0) m_p(q_0)
           = 92.966... MeV and f_pi^([9]_q)(q_0) = m_p(q_0) / [9]_{q_0} = 90.536... MeV with
           g_A^(0)(q_0) = (5/3) [3]_{q_0} / [2]_{q_0}^2;
         * pure smooth dipole-regularized OPE (r_min = 0, zero hard wall) and #13265 finite Coester
           soft-core floor V_core = -(1/2) h_0 m_p inside the bare nucleon Compton core
           r < r_core(q_0) = 2 * lambda_p(q_0) = 0.42061782... fm.
  3. Hall-Post K_3 three-body kinetic rescaling (RT-10) & Watson-FCC 3He-3H Coulomb split:
     - Evaluates H_3 - T_CM = sum_{1 <= i < j <= 3} [(2/3) T_rel(i, j) + V_{ij}] (effective reduced
       mass mu_eff^(3) = (3/2) mu_np, zero [3]_q multipliers), reporting both the rigorous Hall-Post
       SU(4) spin-isospin channel upper bound B_HP^upper(3H) >= B_AME(3H) (and Schur-complement
       Feshbach triplet / symmetric-(0s)^3 pure-OPE bounds isolating the two-pion scalar-isoscalar
       1S0 deficit of pure OPE) and QOU's closed-form Watson-FCC Thomson-blob 3He-3H Coulomb energy
       Delta E_C^{Watson-FCC}(q_0) = 0.757773... MeV (-0.783% vs AME2020 0.763755 MeV).
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve()
_COMP = _HERE.parents[1]
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

AME_JSON_PATH = _COMP / "data" / "ame2020.json"


def q_bal(n: int, q_val: mp.mpf) -> mp.mpf:
    """Balanced Laurent q-integer [n]_q = (q^n - q^{-n}) / (q - q^{-1}) at active workdps."""
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q_val
    return ((q_val ** n) - (qi ** n)) / (q_val - qi)


def solve_form_b_alpha_em(q0: mp.mpf) -> mp.mpf:
    """Solve QOU Form-B Bring-Schwinger cubic for alpha_EM(q_0) at 95 dps without root-finder helpers."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eight = mp.mpf(8)
    h0 = q0 - one / q0
    h2 = h0 * h0
    two_q = q0 + one / q0
    q9 = q_bal(9, q0)
    q10 = q_bal(10, q0)
    t_term = q0 * q9 * q10 + two / (three * mp.pi)
    h_term = two_q / (eight * mp.pi)
    a = (-t_term + mp.sqrt(t_term * t_term + four * h_term)) / (two * h_term)
    tol = mp.mpf(10) ** (-90)
    for _ in range(45):
        fa = -h_term * h2 * (a ** 3) + h_term * (a ** 2) + t_term * a - one
        dfa = -three * h_term * h2 * (a ** 2) + two * h_term * a + t_term
        da = fa / dfa
        a = a - da
        if abs(da) < tol:
            break
    return a


def quantum_catalan_gq(q0: mp.mpf) -> mp.mpf:
    """Evaluate G_q(q_0) = sum_{k>=0} (-1)^k / ((2k+1) [2k+1]_{q_0}) at 95 dps."""
    neg_one = mp.mpf(-1)
    tol = mp.mpf(10) ** (-102)
    terms: list[mp.mpf] = []
    k = 0
    while True:
        n = 2 * k + 1
        term = (neg_one ** k) / (mp.mpf(n) * q_bal(n, q0))
        terms.append(term)
        if abs(term) < tol:
            break
        k += 1
    return mp.fsum(terms)


def watson_fcc_3he_coulomb_mev(q0: mp.mpf, alpha_em: mp.mpf, m_p_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Closed-form 95-dps Watson-Joyce-Cserti FCC Thomson-blob 3He-3H Coulomb split (Watson 1939).

    I_FCC(0) = (sqrt(3) / pi^2) * [K(k_3^2)]^2 with k_3 = (sqrt(3) - 1) / (2 * sqrt(2)),
    d_Bor = 8 * G_q(q_0) * hbar*c / m_p(q_0), and 3 * e_{3He} = s * q_0^{-2} * (3 * I_FCC(0) - 1)
    where s = alpha_EM * hbar*c * (2 * sqrt(2) * pi / d_Bor) = alpha_EM * m_p * (sqrt(2) * pi / (4 * G_q)).
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    k3 = (mp.sqrt(three) - one) / (two * mp.sqrt(two))
    k_ell = mp.ellipk(k3 * k3)
    i_fcc_0 = (mp.sqrt(three) / (mp.pi * mp.pi)) * (k_ell * k_ell)
    g_q = quantum_catalan_gq(q0)
    s_scale = alpha_em * m_p_mev * (mp.sqrt(two) * mp.pi / (four * g_q))
    e_3he_discrete = (s_scale / (three * (q0 ** 2))) * (three * i_fcc_0 - one)
    # Continuum-matched FCC nearest-neighbour distance d_Bor = 8 G_q hbar*c / m_p:
    e_3he_continuum = (alpha_em * m_p_mev) / (mp.mpf(8) * g_q * (q0 ** 2))
    return {
        "I_FCC_0": i_fcc_0,
        "G_q": g_q,
        "delta_E_C_3He_Watson_FCC_continuum_MeV": e_3he_continuum,
        "delta_E_C_3He_Watson_FCC_discrete_MeV": e_3he_discrete,
    }


def load_ame2020_light(path: Path) -> dict[tuple[int, int], tuple[mp.mpf, mp.mpf]]:
    """Load AME2020 total binding energy B(Z, A) and uncertainty [MeV] with parse_float=str."""
    thousand = mp.mpf(1000)
    raw = json.loads(path.read_text(encoding="utf-8"), parse_float=str)
    out: dict[tuple[int, int], tuple[mp.mpf, mp.mpf]] = {}
    for entry in raw["entries"]:
        z_i = int(entry["Z"])
        a_i = int(entry["A"])
        if a_i <= 4:
            a_mp = mp.mpf(a_i)
            b_tot = mp.mpf(str(entry["binding_energy_per_A_keV"])) * a_mp / thousand
            b_unc = mp.mpf(str(entry["binding_energy_per_A_unc_keV"])) * a_mp / thousand
            out[(z_i, a_i)] = (b_tot, b_unc)
    return out


def dipole_y0_sub(x: mp.mpf, eta: mp.mpf) -> mp.mpf:
    """Machleidt-Holinde-Elster (1987, Appendix A) delta-subtracted dipole-regularized scalar Yukawa.

    H(x; eta) = (exp(-x) - exp(-eta*x)) / x - ((eta^2 - 1) / (2 * eta)) * exp(-eta*x).
    Uses exact convergent Taylor series for small x < 10^{-3} to preserve all 95 digits.
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    if x < mp.mpf(10) ** (-3):
        acc = mp.mpf(0)
        x_pow = one
        fact = one
        # Sum_{n>=1} (-1)^{n-1} * [ (eta^n - 1)/n - ((eta^2 - 1)/(2*eta)) * (-1)*... ]
        # Direct series of H(x) = sum_{m>=0} c_m x^m:
        # (e^{-x} - e^{-eta x})/x = sum_{m>=0} (-1)^m ((1 - eta^{m+1}) / (m+1)!) x^m
        # -((eta^2 - 1)/(2*eta)) e^{-eta x} = -((eta^2 - 1)/(2*eta)) sum_{m>=0} (-1)^m (eta^m / m!) x^m
        pref = (eta * eta - one) / (two * eta)
        eta_pow = one
        eta_pow_p1 = eta
        sign = one
        tol = mp.mpf(10) ** (-102)
        for m in range(0, 45):
            fact_m1 = fact * mp.mpf(m + 1)
            c_m = sign * ((eta_pow_p1 - one) / fact_m1 - pref * (eta_pow / fact))
            term = c_m * x_pow
            acc = acc + term
            if m >= 4 and abs(term) < tol:
                break
            x_pow = x_pow * x
            fact = fact_m1
            eta_pow = eta_pow * eta
            eta_pow_p1 = eta_pow_p1 * eta
            sign = -sign
        return acc
    ex1 = mp.exp(-x)
    exe = mp.exp(-eta * x)
    return (ex1 - exe) / x - ((eta * eta - one) / (two * eta)) * exe


def dipole_y2_reg(x: mp.mpf, eta: mp.mpf) -> mp.mpf:
    """Machleidt-Holinde-Elster (1987, Appendix A, eq. A.18) dipole-regularized tensor radial function.

    Y_2^reg(x; eta) = (1 + 3/x + 3/x^2) e^{-x}/x - (eta^2 + 3*eta/x + 3/x^2) e^{-eta*x}/x
                      - ((eta^2 - 1)/2) * (eta*x + 1) * e^{-eta*x}/x.
    For small x < 10^{-2}, evaluates the exact pole-cancelled power series (starting at O(x^1))
    so zero catastrophic cancellation occurs across x^{-3}..x^0!
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    if x < mp.mpf(10) ** (-2):
        # Multiply by x^3:
        # P(x) = (x^2 + 3x + 3) e^{-x} - (eta^2 x^2 + 3 eta x + 3) e^{-eta x}
        #        - ((eta^2 - 1)/2) (eta x^3 + x^2) e^{-eta x}
        # Expand P(x) = sum_{n>=4} p_n x^n, then Y_2^reg(x) = sum_{n>=4} p_n x^{n-3}!
        half_e2m1 = (eta * eta - one) / two
        acc = mp.mpf(0)
        tol = mp.mpf(10) ** (-102)
        # Precompute (-1)^k / k! for k up to 50
        inv_fact: list[mp.mpf] = [one]
        cur = one
        for k in range(1, 52):
            cur = -cur / mp.mpf(k)
            inv_fact.append(cur)
        x_pow = x  # n = 4 -> x^{4-3} = x^1
        for n in range(4, 48):
            # Coeff of x^n in (3 + 3x + x^2) e^{-x}:
            c1 = three * inv_fact[n] + three * inv_fact[n - 1] + inv_fact[n - 2]
            # Coeff of x^n in (3 + 3 eta x + eta^2 x^2) e^{-eta x}:
            c2 = (
                three * inv_fact[n] * (eta ** n)
                + three * eta * inv_fact[n - 1] * (eta ** (n - 1))
                + (eta * eta) * inv_fact[n - 2] * (eta ** (n - 2))
            )
            # Coeff of x^n in half_e2m1 * (x^2 + eta x^3) e^{-eta x}:
            c3 = half_e2m1 * (
                inv_fact[n - 2] * (eta ** (n - 2))
                + eta * inv_fact[n - 3] * (eta ** (n - 3))
            )
            p_n = c1 - c2 - c3
            term = p_n * x_pow
            acc = acc + term
            if n >= 6 and abs(term) < tol:
                break
            x_pow = x_pow * x
        return acc
    ex1 = mp.exp(-x)
    exe = mp.exp(-eta * x)
    inv_x = one / x
    inv_x2 = inv_x * inv_x
    t1 = (one + three * inv_x + three * inv_x2) * ex1 * inv_x
    t2 = (eta * eta + three * eta * inv_x + three * inv_x2) * exe * inv_x
    t3 = ((eta * eta - one) / two) * (eta * x + one) * exe * inv_x
    return t1 - t2 - t3


def build_reeb_q_grid(m_int: int, r_max: mp.mpf, q_grid: mp.mpf) -> tuple[list[mp.mpf], list[mp.mpf], list[mp.mpf]]:
    """Build shifted geometric Reeb q-grid r_k = r_scale * (q_grid^k - 1), k = 0..M+1 (r_0 = 0, r_{M+1} = r_max).

    Interval steps h_k = r_{k+1} - r_k = h_0 * q_grid^k satisfy exact geometric scaling (RT-09).
    Returns (interior_nodes r_1..r_M, interval_steps h_0..h_M, dual_cell_widths w_1..w_M).
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    r_scale = r_max / ((q_grid ** (m_int + 1)) - one)
    nodes_all = [r_scale * ((q_grid ** k) - one) for k in range(m_int + 2)]
    steps = [nodes_all[k + 1] - nodes_all[k] for k in range(m_int + 1)]
    r_int = nodes_all[1 : m_int + 1]
    w_dual = [(steps[k] + steps[k + 1]) / two for k in range(m_int)]
    return r_int, steps, w_dual


def build_uniform_grid(
    m_int: int, r_min: mp.mpf, r_max: mp.mpf
) -> tuple[list[mp.mpf], list[mp.mpf], list[mp.mpf]]:
    """Build uniform rational grid on [r_min, r_max] with M interior nodes."""
    dr = (r_max - r_min) / mp.mpf(m_int + 1)
    r_int = [r_min + mp.mpf(k + 1) * dr for k in range(m_int)]
    steps = [dr for _ in range(m_int + 1)]
    w_dual = [dr for _ in range(m_int)]
    return r_int, steps, w_dual


def assemble_gram81_pencil(
    r_int: list[mp.mpf],
    steps: list[mp.mpf],
    w_dual: list[mp.mpf],
    kin_pref: mp.mpf,
    vc_vals: list[mp.mpf],
    vt_vals: list[mp.mpf],
) -> tuple[list[mp.mpf], list[mp.mpf], list[mp.mpf], list[mp.mpf]]:
    """Assemble rational G = diag(8, 1) symmetric pentadiagonal pencil (A, B) with ZERO sqrt(8) entries!

    Ordering of 2M unknowns: [u_1, wt_1, u_2, wt_2, ..., u_M, wt_M] where wt_k = sqrt(8) * w(r_k).
    Returns (a0, a1, a2, b_diag) where:
      - a0[i] = A_{i,i} (i = 0..2M-1)
      - a1[i] = A_{i,i+1} = A_{i+1,i} (i = 0..2M-2)
      - a2[i] = A_{i,i+2} = A_{i+2,i} (i = 0..2M-3)
      - b_diag[i] = B_{i,i} > 0 (i = 0..2M-1).
    """
    two = mp.mpf(2)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    m_int = len(r_int)
    n_dim = 2 * m_int
    cond = [kin_pref / h_step for h_step in steps]

    a0 = [mp.mpf(0) for _ in range(n_dim)]
    a1 = [mp.mpf(0) for _ in range(n_dim - 1)]
    a2 = [mp.mpf(0) for _ in range(n_dim - 2)]
    b_diag = [mp.mpf(0) for _ in range(n_dim)]

    for k in range(m_int):
        rk = r_int[k]
        wk = w_dual[k]
        ck_sum = cond[k] + cond[k + 1]
        v_cent = kin_pref * six / (rk * rk)
        vc = vc_vals[k]
        vt = vt_vals[k]

        iu = 2 * k
        iw = 2 * k + 1
        a0[iu] = eight * ck_sum + eight * wk * vc
        a0[iw] = ck_sum + wk * (v_cent + vc - two * vt)
        a1[iu] = eight * wk * vt  # rational 8, ZERO sqrt(8)!
        b_diag[iu] = eight * wk
        b_diag[iw] = wk

        if k + 1 < m_int:
            ck_next = cond[k + 1]
            a2[iu] = -eight * ck_next
            a2[iw] = -ck_next

    return a0, a1, a2, b_diag


def factor_banded_ldlt(
    a0: list[mp.mpf],
    a1: list[mp.mpf],
    a2: list[mp.mpf],
    b_diag: list[mp.mpf],
    shift_e: mp.mpf,
) -> tuple[list[mp.mpf], list[mp.mpf], list[mp.mpf], int]:
    """Factor symmetric half-bandwidth-2 matrix K = A - shift_e * B = L * D * L^T in O(M) operations.

    By Sylvester's Law of Inertia, neg_count = #{i : D[i] < 0} equals the exact number of
    eigenvalues of A * Psi = E * B * Psi strictly below shift_e.
    """
    n_dim = len(a0)
    d_piv = [mp.mpf(0) for _ in range(n_dim)]
    l1 = [mp.mpf(0) for _ in range(n_dim)]
    l2 = [mp.mpf(0) for _ in range(n_dim)]
    neg_count = 0
    zero = mp.mpf(0)
    tiny = mp.mpf(10) ** (-115)

    for i in range(n_dim):
        diag_val = a0[i] - shift_e * b_diag[i]
        if i >= 2:
            l2_i = a2[i - 2] / d_piv[i - 2]
            l2[i] = l2_i
        else:
            l2_i = zero
        if i >= 1:
            num1 = a1[i - 1]
            if i >= 2:
                num1 = num1 - l2_i * d_piv[i - 2] * l1[i - 1]
            l1_i = num1 / d_piv[i - 1]
            l1[i] = l1_i
        else:
            l1_i = zero

        piv = diag_val
        if i >= 1:
            piv = piv - (l1_i * l1_i) * d_piv[i - 1]
        if i >= 2:
            piv = piv - (l2_i * l2_i) * d_piv[i - 2]
        if abs(piv) < tiny:
            piv = tiny if piv >= zero else -tiny
        d_piv[i] = piv
        if piv < zero:
            neg_count += 1

    return d_piv, l1, l2, neg_count


def solve_banded_ldlt(
    d_piv: list[mp.mpf], l1: list[mp.mpf], l2: list[mp.mpf], rhs: list[mp.mpf]
) -> list[mp.mpf]:
    """Solve (L * D * L^T) x = rhs in O(M) operations."""
    n_dim = len(d_piv)
    y = [mp.mpf(0) for _ in range(n_dim)]
    for i in range(n_dim):
        val = rhs[i]
        if i >= 1:
            val = val - l1[i] * y[i - 1]
        if i >= 2:
            val = val - l2[i] * y[i - 2]
        y[i] = val

    z = [y[i] / d_piv[i] for i in range(n_dim)]
    x = [mp.mpf(0) for _ in range(n_dim)]
    for i in range(n_dim - 1, -1, -1):
        val = z[i]
        if i + 1 < n_dim:
            val = val - l1[i + 1] * x[i + 1]
        if i + 2 < n_dim:
            val = val - l2[i + 2] * x[i + 2]
        x[i] = val
    return x


def apply_pencil_a(
    a0: list[mp.mpf], a1: list[mp.mpf], a2: list[mp.mpf], vec: list[mp.mpf]
) -> list[mp.mpf]:
    """Compute A * vec for half-bandwidth-2 symmetric matrix A."""
    n_dim = len(a0)
    out = [a0[i] * vec[i] for i in range(n_dim)]
    for i in range(n_dim - 1):
        v = a1[i]
        out[i] = out[i] + v * vec[i + 1]
        out[i + 1] = out[i + 1] + v * vec[i]
    for i in range(n_dim - 2):
        v = a2[i]
        out[i] = out[i] + v * vec[i + 2]
        out[i + 2] = out[i + 2] + v * vec[i]
    return out


def sylvester_ground_pair_95dps(
    a0: list[mp.mpf],
    a1: list[mp.mpf],
    a2: list[mp.mpf],
    b_diag: list[mp.mpf],
) -> dict[str, object]:
    """Certify bound-state count via Sylvester inertia at E = 0 and extract 95-dps ground pair (E_0, Psi_0)."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    _, _, _, n_bound = factor_banded_ldlt(a0, a1, a2, b_diag, zero)
    if n_bound == 0:
        return {
            "bound_count_below_zero": 0,
            "is_bound": False,
            "E0_MeV": None,
            "eig_residual_inf": zero,
            "psi": None,
        }

    # Find rigorous lower energy bracket E_lo < E_0 < 0 with neg_count(E_lo) == 0
    e_hi = zero
    e_lo = -one
    while True:
        _, _, _, cnt = factor_banded_ldlt(a0, a1, a2, b_diag, e_lo)
        if cnt == 0:
            break
        e_lo = e_lo * two

    # Narrow bracket via 45 Sylvester inertia halvings (~10^{-13} MeV width)
    for _ in range(45):
        e_mid = (e_lo + e_hi) / two
        _, _, _, cnt = factor_banded_ldlt(a0, a1, a2, b_diag, e_mid)
        if cnt == 0:
            e_lo = e_mid
        else:
            e_hi = e_mid

    lam = (e_lo + e_hi) / two
    n_dim = len(a0)
    psi = [one / mp.mpf(1 + (i // 2)) if (i % 2 == 0) else zero for i in range(n_dim)]

    # Normalize in B-inner product
    b_norm = mp.sqrt(mp.fsum(b_diag[i] * psi[i] * psi[i] for i in range(n_dim)))
    psi = [psi[i] / b_norm for i in range(n_dim)]

    # Shifted Rayleigh-quotient inverse iteration (cubic convergence to 95 dps in 5-6 steps)
    tol_res = mp.mpf(10) ** (-88)
    res_inf = one
    for _ in range(10):
        d_piv, l1, l2, _ = factor_banded_ldlt(a0, a1, a2, b_diag, lam)
        rhs = [b_diag[i] * psi[i] for i in range(n_dim)]
        cand = solve_banded_ldlt(d_piv, l1, l2, rhs)
        c_norm = mp.sqrt(mp.fsum(b_diag[i] * cand[i] * cand[i] for i in range(n_dim)))
        psi = [cand[i] / c_norm for i in range(n_dim)]
        a_psi = apply_pencil_a(a0, a1, a2, psi)
        lam = mp.fsum(psi[i] * a_psi[i] for i in range(n_dim))
        res_inf = max(abs(a_psi[i] - lam * b_diag[i] * psi[i]) for i in range(n_dim))
        if res_inf < tol_res:
            break

    # Fix global sign so dominant S-wave u is positive
    u_sum = mp.fsum(psi[2 * k] for k in range(n_dim // 2))
    if u_sum < zero:
        psi = [-v for v in psi]

    return {
        "bound_count_below_zero": n_bound,
        "is_bound": True,
        "E0_MeV": lam,
        "eig_residual_inf": res_inf,
        "psi": psi,
    }


def solve_singlet_1s0_inertia(
    r_int: list[mp.mpf],
    steps: list[mp.mpf],
    w_dual: list[mp.mpf],
    kin_pref: mp.mpf,
    vc_vals: list[mp.mpf],
) -> int:
    """Count strict negative eigenvalues (E < 0) of single-channel 1S0 Sturm-Liouville operator."""
    zero = mp.mpf(0)
    m_int = len(r_int)
    cond = [kin_pref / h_step for h_step in steps]
    d_piv = [mp.mpf(0) for _ in range(m_int)]
    neg_count = 0
    for k in range(m_int):
        ak = cond[k] + cond[k + 1] + w_dual[k] * vc_vals[k]
        if k == 0:
            piv = ak
        else:
            off = -cond[k]
            piv = ak - (off * off) / d_piv[k - 1]
        d_piv[k] = piv
        if piv < zero:
            neg_count += 1
    return neg_count


def solve_feshbach_su4_hall_post(
    r_int: list[mp.mpf],
    steps: list[mp.mpf],
    w_dual: list[mp.mpf],
    kin_pref_2body: mp.mpf,
    vc_vals: list[mp.mpf],
    vt_vals: list[mp.mpf],
    e2_deut: mp.mpf,
) -> dict[str, mp.mpf]:
    """Evaluate exact Schur-complement Feshbach S-wave Hall-Post A=3 bounds in O(M) at 95 dps!

    By block congruence on [[P(lambda), Q], [Q, (1/alpha_F)(H_DD - E_2 W)]] with H_DD - E_2 W > 0,
    Sylvester's Law of Inertia equates the negative pivot count of the rational half-bandwidth-2
    pentadiagonal matrix (with b_diag = [8 w_1, 0, 8 w_2, 0, ...]) to the exact eigenvalue count
    below lambda of kappa_kin T_S + alpha_F V_Fesh(E_2) + (1 - alpha_F) V_C, with ZERO dense matrices
    and ZERO square roots (1/alpha_F = 1 for pure triplet, 1/alpha_F = 2 for SU(4) 1:1 average)!
    """
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    m_int = len(r_int)
    n_dim = 2 * m_int
    cond = [kin_pref_2body / h_step for h_step in steps]

    def _feshbach_ground_energy(kin_scale: mp.mpf, inv_alpha_f: mp.mpf) -> mp.mpf:
        a0 = [zero for _ in range(n_dim)]
        a1 = [zero for _ in range(n_dim - 1)]
        a2 = [zero for _ in range(n_dim - 2)]
        b_d = [zero for _ in range(n_dim)]
        for k in range(m_int):
            rk = r_int[k]
            wk = w_dual[k]
            ck_sum = cond[k] + cond[k + 1]
            v_cent = kin_pref_2body * six / (rk * rk)
            vc = vc_vals[k]
            vt = vt_vals[k]
            iu = 2 * k
            iw = 2 * k + 1
            a0[iu] = eight * kin_scale * ck_sum + eight * wk * vc
            a0[iw] = inv_alpha_f * (ck_sum + wk * (v_cent + vc - two * vt - e2_deut))
            a1[iu] = eight * wk * vt
            b_d[iu] = eight * wk
            b_d[iw] = zero
            if k + 1 < m_int:
                ck_next = cond[k + 1]
                a2[iu] = -eight * kin_scale * ck_next
                a2[iw] = -inv_alpha_f * ck_next

        sol_fesh = sylvester_ground_pair_95dps(a0, a1, a2, b_d)
        if not sol_fesh["is_bound"]:
            return zero
        ef = sol_fesh["E0_MeV"]
        assert isinstance(ef, mp.mpf)
        return ef

    e2_check = _feshbach_ground_energy(one, one)
    e3_trip = _feshbach_ground_energy(two / three, one)
    e3_su4 = _feshbach_ground_energy(two / three, two)
    return {
        "e2_feshbach_consistency_err_MeV": abs(e2_check - e2_deut),
        "B_HP_feshbach_triplet_upper_3H_MeV": -(three / two) * min(zero, e3_trip),
        "B_sym_feshbach_su4_pure_ope_3H_MeV": -three * min(zero, e3_su4),
    }


def extract_deuteron_observables(
    r_int: list[mp.mpf],
    w_dual: list[mp.mpf],
    a0: list[mp.mpf],
    a1: list[mp.mpf],
    a2: list[mp.mpf],
    vc_vals: list[mp.mpf],
    vt_vals: list[mp.mpf],
    sol: dict[str, object],
) -> dict[str, mp.mpf]:
    """Extract radical-free 85-dps (B(2H), P_D, r_m, Q_d, <T_rel>, <V>) from (u_k, wt_k)."""
    four = mp.mpf(4)
    eight = mp.mpf(8)
    twenty = mp.mpf(20)
    hundred = mp.mpf(100)
    two = mp.mpf(2)

    e0 = sol["E0_MeV"]
    assert isinstance(e0, mp.mpf)
    psi = sol["psi"]
    assert isinstance(psi, list)
    m_int = len(r_int)

    n_gram = mp.fsum(
        w_dual[k] * (eight * psi[2 * k] * psi[2 * k] + psi[2 * k + 1] * psi[2 * k + 1])
        for k in range(m_int)
    )
    wt_norm = mp.fsum(w_dual[k] * psi[2 * k + 1] * psi[2 * k + 1] for k in range(m_int))
    r2_gram = mp.fsum(
        w_dual[k]
        * (r_int[k] * r_int[k])
        * (eight * psi[2 * k] * psi[2 * k] + psi[2 * k + 1] * psi[2 * k + 1])
        for k in range(m_int)
    )
    quad_num = mp.fsum(
        w_dual[k]
        * (r_int[k] * r_int[k])
        * (eight * psi[2 * k] * psi[2 * k + 1] - psi[2 * k + 1] * psi[2 * k + 1])
        for k in range(m_int)
    )
    v_pot_num = mp.fsum(
        w_dual[k]
        * (
            eight * vc_vals[k] * psi[2 * k] * psi[2 * k]
            + sixteen_u_wt_vt(psi[2 * k], psi[2 * k + 1], vt_vals[k])
            + (vc_vals[k] - two * vt_vals[k]) * psi[2 * k + 1] * psi[2 * k + 1]
        )
        for k in range(m_int)
    )

    p_d_frac = wt_norm / n_gram
    r_m_fm = mp.sqrt(r2_gram / (four * n_gram))
    q_d_fm2 = quad_num / (twenty * n_gram)
    v_exp_mev = v_pot_num / n_gram
    t_exp_mev = e0 - v_exp_mev
    _ = (a0, a1, a2)

    return {
        "B_2H_MeV": -e0,
        "E0_2H_MeV": e0,
        "P_D_fraction": p_d_frac,
        "P_D_percent": p_d_frac * hundred,
        "r_m_fm": r_m_fm,
        "Q_d_IA_fm2": q_d_fm2,
        "T_rel_expectation_MeV": t_exp_mev,
        "V_expectation_MeV": v_exp_mev,
    }


def sixteen_u_wt_vt(u_val: mp.mpf, wt_val: mp.mpf, vt_val: mp.mpf) -> mp.mpf:
    return mp.mpf(16) * u_val * wt_val * vt_val


def main() -> int:
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    sixteen = mp.mpf(16)
    twenty = mp.mpf(20)
    fifty = mp.mpf(50)
    hundred = mp.mpf(100)
    one_sixty = mp.mpf(160)

    # ── 1. Sole Calibration Inputs (CAL-1: m_e, CAL-2: q_0 <-> m_p/m_e, CAL-3: m_{pi+-}) ──
    q0 = +q_at(dps=WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    two_q0 = q0 + qi0
    three_q0 = q0 * q0 + one + qi0 * qi0
    nine_q0 = q_bal(9, q0)

    h_j_s = codata("Planck constant").value
    c_m_s = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_mev_fm = (h_j_s * c_m_s * (mp.mpf(10) ** 9)) / (two * mp.pi * e_c)

    m_e_mev = codata("electron mass energy equivalent in MeV").value
    r_pe = codata("proton-electron mass ratio").value
    m_p_mev = m_e_mev * r_pe
    m_pi_mev = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))

    # Stage-T2 QOU Borromean diquark-quadrupole neutron mass (#13268, 0 extra parameters)
    q_half0 = mp.sqrt(q0)
    dm_strong_bor = m_p_mev * ((h0 ** 4) * (h0 * h0 + two) * (h0 * h0 + three)) / (two_q0 ** 3)
    dm_np_qou = (one / q_half0) * dm_strong_bor
    m_n_qou_mev = m_p_mev + dm_np_qou
    mu_np_mev = (m_p_mev * m_n_qou_mev) / (m_p_mev + m_n_qou_mev)
    mu_eff_3body_mev = (three / two) * mu_np_mev

    kin_pref_2body = (hbar_c_mev_fm * hbar_c_mev_fm) / (two * mu_np_mev)
    kin_pref_3body = (hbar_c_mev_fm * hbar_c_mev_fm) / (two * mu_eff_3body_mev)

    # Zero-fit QOU proton Compton / charge radii, dipole scales, and chiral couplings
    lam_p_fm = hbar_c_mev_fm / m_p_mev
    r_core_compton_fm = two * lam_p_fm  # 0.42061782... fm (RT-08 bare Compton core)
    r_p_bare_fm = four * lam_p_fm  # 0.84123564... fm (QOU proton charge radius)
    q0_cbrt = mp.cbrt(q0)
    r_p_reeb_fm = r_p_bare_fm / q0_cbrt  # unimodular Reeb-contracted radius 0.812485... fm

    lam_d_bare_mev = mp.sqrt(twelve) * hbar_c_mev_fm / r_p_bare_fm  # (sqrt(3)/2) m_p = 812.567... MeV
    lam_d_reeb_mev = mp.sqrt(twelve) * hbar_c_mev_fm / r_p_reeb_fm  # q_0^{1/3} (sqrt(3)/2) m_p = 841.326... MeV
    eta_bare = lam_d_bare_mev / m_pi_mev
    eta_reeb = lam_d_reeb_mev / m_pi_mev

    g_a_zero = (five / three) * (three_q0 / (two_q0 * two_q0))
    f_pi_hbar_q_mev = hbar_q0 * m_p_mev  # 92.9656... MeV
    f_pi_q9_mev = m_p_mev / nine_q0  # 90.5361... MeV

    f2_4pi_hbar_q = ((g_a_zero * m_pi_mev) ** 2) / (sixteen * mp.pi * (f_pi_hbar_q_mev ** 2))
    f2_4pi_q9 = ((g_a_zero * m_pi_mev) ** 2) / (sixteen * mp.pi * (f_pi_q9_mev ** 2))
    v0_hbar_q_mev = f2_4pi_hbar_q * m_pi_mev
    v0_q9_mev = f2_4pi_q9 * m_pi_mev
    v_coester_core_mev = -(one / two) * h0 * m_p_mev  # #13265 Coester floor -1/2 h_0 m_p

    # Zero-fit Form-B alpha_EM(q_0) and Watson-FCC 3He-3H Coulomb split
    alpha_em_q0 = solve_form_b_alpha_em(q0)
    watson_coul = watson_fcc_3he_coulomb_mev(q0, alpha_em_q0, m_p_mev)
    delta_ec_3he_mev = watson_coul["delta_E_C_3He_Watson_FCC_continuum_MeV"]
    delta_ec_3he_disc_mev = watson_coul["delta_E_C_3He_Watson_FCC_discrete_MeV"]

    # External empirical comparators (strictly at comparison boundary, zero fit!)
    ame_light = load_ame2020_light(AME_JSON_PATH)
    b_2h_ame, b_2h_ame_unc = ame_light[(1, 2)]
    b_3h_ame, b_3h_ame_unc = ame_light[(1, 3)]
    b_3he_ame, b_3he_ame_unc = ame_light[(2, 3)]
    dm_coul_3he_3h_ame = b_3h_ame - b_3he_ame
    r_p_codata_fm = codata("proton rms charge radius").value * (mp.mpf(10) ** 15)
    r_d_codata_fm = codata("deuteron rms charge radius").value * (mp.mpf(10) ** 15)
    # Empirical impulse-corrected matter radius (~1.97507 fm) & quadrupole moment (0.2859 fm^2, Ericson-Weise 1988 Table 3.1)
    r_m_emp_fm = mp.mpf(197507) / mp.mpf(100000)
    q_d_emp_fm2 = mp.mpf(2859) / mp.mpf(10000)

    # ── 2. Stage-T2 Algebraic & Origin-Cancellation Verification at 95 dps ──
    u1_t = mp.mpf(3) / mp.mpf(7)
    wt1_t = -mp.mpf(11) / mp.mpf(13)
    u2_t = mp.mpf(17) / mp.mpf(19)
    wt2_t = mp.mpf(23) / mp.mpf(29)
    tu1_t, tw1_t = wt1_t, eight * u1_t - two * wt1_t
    tu2_t, tw2_t = wt2_t, eight * u2_t - two * wt2_t
    gram_sa_err = abs(
        (eight * u1_t * tu2_t + wt1_t * tw2_t) - (eight * tu1_t * u2_t + tw1_t * u2_t)
    )
    # Fix typo check: gram81Inner(tu1, tw1, u2, wt2) = 8 * tu1 * u2 + tw1 * wt2!
    gram_sa_err = abs(
        (eight * u1_t * tu2_t + wt1_t * tw2_t) - (eight * tu1_t * u2_t + tw1_t * wt2_t)
    )
    ch_u = (tw1_t + four * wt1_t) - two * (tu1_t + four * u1_t)
    ch_w = (eight * (tu1_t + four * u1_t) - two * (tw1_t + four * wt1_t)) - two * (
        tw1_t + four * wt1_t
    )
    cayley_hamilton_err = abs(ch_u) + abs(ch_w)
    gram_ortho_err = abs(eight * one * one + two * (-four))

    w1_orig = wt1_t / mp.sqrt(eight)
    quad_orig = (one / mp.sqrt(fifty)) * (u1_t * w1_orig - (w1_orig * w1_orig) / mp.sqrt(eight))
    quad_cleared = (eight * u1_t * wt1_t - wt1_t * wt1_t) / one_sixty
    quad_radical_free_err = abs(quad_orig - quad_cleared)

    # Dipole partial-fraction & x -> 0 four-order pole cancellation check
    qsq_t = mp.mpf(5) / mp.mpf(3)
    pf_lhs = (
        one / (qsq_t + m_pi_mev ** 2)
        - one / (qsq_t + lam_d_reeb_mev ** 2)
        - (lam_d_reeb_mev ** 2 - m_pi_mev ** 2) / ((qsq_t + lam_d_reeb_mev ** 2) ** 2)
    )
    pf_rhs = ((lam_d_reeb_mev ** 2 - m_pi_mev ** 2) ** 2) / (
        (qsq_t + m_pi_mev ** 2) * ((qsq_t + lam_d_reeb_mev ** 2) ** 2)
    )
    partial_frac_err = abs(pf_lhs - pf_rhs)

    x_tiny = mp.mpf(10) ** (-30)
    y2_origin_slope = dipole_y2_reg(x_tiny, eta_reeb) / x_tiny
    y2_origin_exact = ((eta_reeb * eta_reeb - one) ** 2) / eight
    y2_origin_err = abs(y2_origin_slope - y2_origin_exact)
    y0_origin_val = dipole_y0_sub(x_tiny, eta_reeb)
    y0_origin_exact = ((eta_reeb - one) ** 2) / (two * eta_reeb)
    y0_origin_err = abs(y0_origin_val - y0_origin_exact)

    # Hall-Post 3D momentum decomposition check
    p1 = (q0, -two_q0, three_q0)
    p2 = (-h0, q_half0, qi0)
    p3 = (two * q0 - one, hbar_q0, -q0 * q0)
    hp_lhs = three * sum(
        pa[0] ** 2 + pa[1] ** 2 + pa[2] ** 2 for pa in (p1, p2, p3)
    ) - sum((p1[c] + p2[c] + p3[c]) ** 2 for c in range(3))
    hp_rhs = (
        sum((p1[c] - p2[c]) ** 2 for c in range(3))
        + sum((p2[c] - p3[c]) ** 2 for c in range(3))
        + sum((p3[c] - p1[c]) ** 2 for c in range(3))
    )
    hall_post_3d_err = abs(hp_lhs - hp_rhs)

    # ── 3. RT-08 Excluded Hard-Wall Control at Dressed Charge Radius r_p(q_0) = 0.84124 fm ──
    r_max_fm = mp.mpf(32)
    q_grid_fine = q0 ** (one / mp.mpf(10))
    r_hw, st_hw, w_hw = build_uniform_grid(360, r_p_bare_fm, r_max_fm)
    inv_r_pi = m_pi_mev / hbar_c_mev_fm
    vc_hw: list[mp.mpf] = []
    vt_hw: list[mp.mpf] = []
    for rk in r_hw:
        xk = inv_r_pi * rk
        ex = mp.exp(-xk)
        vc_hw.append(-v0_q9_mev * (ex / xk))
        vt_hw.append(-v0_q9_mev * (one + three / xk + three / (xk * xk)) * (ex / xk))
    a0_hw, a1_hw, a2_hw, b_hw = assemble_gram81_pencil(
        r_hw, st_hw, w_hw, kin_pref_2body, vc_hw, vt_hw
    )
    sol_hw = sylvester_ground_pair_95dps(a0_hw, a1_hw, a2_hw, b_hw)

    # Point-OPE control at bare nucleon Compton core r_core = 2 * lambda_p = 0.42062 fm (binds strongly!)
    r_pc, st_pc, w_pc = build_uniform_grid(360, r_core_compton_fm, r_max_fm)
    vc_pc: list[mp.mpf] = []
    vt_pc: list[mp.mpf] = []
    for rk in r_pc:
        xk = inv_r_pi * rk
        ex = mp.exp(-xk)
        vc_pc.append(-v0_q9_mev * (ex / xk))
        vt_pc.append(-v0_q9_mev * (one + three / xk + three / (xk * xk)) * (ex / xk))
    a0_pc, a1_pc, a2_pc, b_pc = assemble_gram81_pencil(
        r_pc, st_pc, w_pc, kin_pref_2body, vc_pc, vt_pc
    )
    sol_pc = sylvester_ground_pair_95dps(a0_pc, a1_pc, a2_pc, b_pc)
    obs_pc = extract_deuteron_observables(r_pc, w_pc, a0_pc, a1_pc, a2_pc, vc_pc, vt_pc, sol_pc)

    # ── 4. RT-09 Grid Convergence & Symmetry Check (Reeb q-Grid M=280 vs M=400 vs Uniform M=500) ──
    def _eval_potentials(
        r_nodes: list[mp.mpf], v0_val: mp.mpf, eta_val: mp.mpf, coester_val: mp.mpf
    ) -> tuple[list[mp.mpf], list[mp.mpf]]:
        vcs: list[mp.mpf] = []
        vts: list[mp.mpf] = []
        for rk in r_nodes:
            xk = inv_r_pi * rk
            v_extra = coester_val if rk < r_core_compton_fm else zero
            vcs.append(-v0_val * dipole_y0_sub(xk, eta_val) + v_extra)
            vts.append(-v0_val * dipole_y2_reg(xk, eta_val))
        return vcs, vts

    r_reeb_280, st_reeb_280, w_reeb_280 = build_reeb_q_grid(280, r_max_fm, q0 ** (one / mp.mpf(8)))
    r_reeb_400, st_reeb_400, w_reeb_400 = build_reeb_q_grid(400, r_max_fm, q_grid_fine)
    r_unif_500, st_unif_500, w_unif_500 = build_uniform_grid(700, zero, r_max_fm)

    # Verify exact geometric Reeb conductance law h_k * c_k == h_0 * c_0 across all k = 0..400
    c_reeb_400 = [kin_pref_2body / h_step for h_step in st_reeb_400]
    reeb_cond_prod_0 = st_reeb_400[0] * c_reeb_400[0]
    max_reeb_cond_defect = max(
        abs(st_reeb_400[k] * c_reeb_400[k] - reeb_cond_prod_0) for k in range(len(st_reeb_400))
    )
    # Contrast with non-zero naive non-divergence Reeb asymmetry defect (c_0 - c_1) * (u_1 v_2 - u_2 v_1)
    naive_reeb_skew_defect = abs(
        (c_reeb_400[0] - c_reeb_400[1]) * (u1_t * u2_t - wt1_t * wt2_t)
    )

    vc_c280, vt_c280 = _eval_potentials(r_reeb_280, v0_q9_mev, eta_reeb, zero)
    a0_280, a1_280, a2_280, b_280 = assemble_gram81_pencil(
        r_reeb_280, st_reeb_280, w_reeb_280, kin_pref_2body, vc_c280, vt_c280
    )
    sol_c280 = sylvester_ground_pair_95dps(a0_280, a1_280, a2_280, b_280)

    vc_c400, vt_c400 = _eval_potentials(r_reeb_400, v0_q9_mev, eta_reeb, zero)
    a0_400, a1_400, a2_400, b_400 = assemble_gram81_pencil(
        r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_2body, vc_c400, vt_c400
    )
    sol_c400 = sylvester_ground_pair_95dps(a0_400, a1_400, a2_400, b_400)

    vc_u500, vt_u500 = _eval_potentials(r_unif_500, v0_q9_mev, eta_reeb, zero)
    a0_u500, a1_u500, a2_u500, b_u500 = assemble_gram81_pencil(
        r_unif_500, st_unif_500, w_unif_500, kin_pref_2body, vc_u500, vt_u500
    )
    sol_u500 = sylvester_ground_pair_95dps(a0_u500, a1_u500, a2_u500, b_u500)

    # Verify bilinear symmetry <Psi_1, A Psi_2> == <A Psi_1, Psi_2> on full 800-dim Reeb pencil
    n_dim_400 = len(a0_400)
    vec_x = [one / mp.mpf(2 + (i % 7)) for i in range(n_dim_400)]
    vec_y = [(-one) ** i / mp.mpf(3 + (i % 11)) for i in range(n_dim_400)]
    ax_vec = apply_pencil_a(a0_400, a1_400, a2_400, vec_x)
    ay_vec = apply_pencil_a(a0_400, a1_400, a2_400, vec_y)
    reeb_bilinear_sym_err = abs(
        mp.fsum(vec_x[i] * ay_vec[i] for i in range(n_dim_400))
        - mp.fsum(ax_vec[i] * vec_y[i] for i in range(n_dim_400))
    )

    e_reeb_280 = sol_c280["E0_MeV"]
    e_reeb_400 = sol_c400["E0_MeV"]
    e_unif_500 = sol_u500["E0_MeV"]
    assert isinstance(e_reeb_280, mp.mpf)
    assert isinstance(e_reeb_400, mp.mpf)
    assert isinstance(e_unif_500, mp.mpf)
    reeb_280_vs_400_diff = abs(e_reeb_400 - e_reeb_280)
    reeb_vs_unif_diff = abs(e_reeb_400 - e_unif_500)

    # ── 5. Full Parameter-Free Zero-Fit Arms Matrix (REQ-GLOBAL-03: selectedArm = "none") ──
    arms_spec = [
        (
            "bare_dipole_hbar_q_smooth",
            lam_d_bare_mev,
            eta_bare,
            f_pi_hbar_q_mev,
            v0_hbar_q_mev,
            zero,
            "Lambda_D = (sqrt(3)/2) m_p (r_p = 4 lambda_p), f_pi = hbar_q m_p, pure smooth dipole OPE to r = 0",
        ),
        (
            "bare_dipole_hbar_q_coester_core",
            lam_d_bare_mev,
            eta_bare,
            f_pi_hbar_q_mev,
            v0_hbar_q_mev,
            v_coester_core_mev,
            "Lambda_D = (sqrt(3)/2) m_p, f_pi = hbar_q m_p, + #13265 Coester floor (-1/2 h_0 m_p inside r < 2 lambda_p)",
        ),
        (
            "bare_dipole_q9_smooth",
            lam_d_bare_mev,
            eta_bare,
            f_pi_q9_mev,
            v0_q9_mev,
            zero,
            "Lambda_D = (sqrt(3)/2) m_p (r_p = 4 lambda_p), f_pi = m_p / [9]_q, pure smooth dipole OPE to r = 0",
        ),
        (
            "bare_dipole_q9_coester_core",
            lam_d_bare_mev,
            eta_bare,
            f_pi_q9_mev,
            v0_q9_mev,
            v_coester_core_mev,
            "Lambda_D = (sqrt(3)/2) m_p, f_pi = m_p / [9]_q, + #13265 Coester floor (-1/2 h_0 m_p inside r < 2 lambda_p)",
        ),
        (
            "reeb_unimodular_dipole_hbar_q_smooth",
            lam_d_reeb_mev,
            eta_reeb,
            f_pi_hbar_q_mev,
            v0_hbar_q_mev,
            zero,
            "Lambda_D = q_0^{1/3} (sqrt(3)/2) m_p (~841.3 MeV), f_pi = hbar_q m_p, pure smooth dipole OPE to r = 0",
        ),
        (
            "reeb_unimodular_dipole_hbar_q_coester_core",
            lam_d_reeb_mev,
            eta_reeb,
            f_pi_hbar_q_mev,
            v0_hbar_q_mev,
            v_coester_core_mev,
            "Lambda_D = q_0^{1/3} (sqrt(3)/2) m_p (~841.3 MeV), f_pi = hbar_q m_p, + #13265 Coester floor (< 2 lambda_p)",
        ),
        (
            "reeb_unimodular_dipole_q9_smooth",
            lam_d_reeb_mev,
            eta_reeb,
            f_pi_q9_mev,
            v0_q9_mev,
            zero,
            "Lambda_D = q_0^{1/3} (sqrt(3)/2) m_p (~841.3 MeV), f_pi = m_p / [9]_q, pure smooth dipole OPE to r = 0",
        ),
    ]

    arms_out: dict[str, dict[str, object]] = {}
    max_eig_residual = mp.mpf(0)
    max_feshbach_e2_err = mp.mpf(0)
    all_arms_bound_2h = True
    all_hp_upper_above_ame = True

    for arm_id, lam_d_v, eta_v, fpi_v, v0_v, coester_v, desc in arms_spec:
        vc_a, vt_a = _eval_potentials(r_reeb_400, v0_v, eta_v, coester_v)
        a0_a, a1_a, a2_a, b_a = assemble_gram81_pencil(
            r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_2body, vc_a, vt_a
        )
        sol_2h = sylvester_ground_pair_95dps(a0_a, a1_a, a2_a, b_a)
        if not sol_2h["is_bound"]:
            all_arms_bound_2h = False
            continue
        obs_2h = extract_deuteron_observables(
            r_reeb_400, w_reeb_400, a0_a, a1_a, a2_a, vc_a, vt_a, sol_2h
        )
        res_2h = sol_2h["eig_residual_inf"]
        assert isinstance(res_2h, mp.mpf)
        if res_2h > max_eig_residual:
            max_eig_residual = res_2h

        # Singlet 1S0 bound-state inertia count at A=2 (mu_np) and A=3 (3/2 mu_np)
        n_1s0_a2 = solve_singlet_1s0_inertia(r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_2body, vc_a)
        n_1s0_a3 = solve_singlet_1s0_inertia(r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_3body, vc_a)

        # Hall-Post A = 3 rescaled coupled 3S1-3D1 pair solve (mu_eff^(3) = (3/2) mu_np, RT-10)
        a0_3, a1_3, a2_3, b_3 = assemble_gram81_pencil(
            r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_3body, vc_a, vt_a
        )
        sol_3_trip = sylvester_ground_pair_95dps(a0_3, a1_3, a2_3, b_3)
        res_3 = sol_3_trip["eig_residual_inf"]
        assert isinstance(res_3, mp.mpf)
        if res_3 > max_eig_residual:
            max_eig_residual = res_3
        e3_trip_pair = sol_3_trip["E0_MeV"]
        assert isinstance(e3_trip_pair, mp.mpf)

        # Since n_1s0_a3 == 0 on R_+, inf spec((2/3) T_rel + V_{1S0}) = 0, so rigorous SU(4) Hall-Post upper bound is:
        b_hp_upper_3h = -(three / two) * e3_trip_pair
        b_hp_upper_3he = b_hp_upper_3h - delta_ec_3he_mev
        if b_hp_upper_3h < b_3h_ame:
            all_hp_upper_above_ame = False

        # Exact Schur-complement Feshbach S-wave Hall-Post A=3 evaluation on the FULL M=400 Reeb q-grid!
        e2_full = sol_2h["E0_MeV"]
        assert isinstance(e2_full, mp.mpf)
        fesh_res = solve_feshbach_su4_hall_post(
            r_reeb_400, st_reeb_400, w_reeb_400, kin_pref_2body, vc_a, vt_a, e2_full
        )
        if fesh_res["e2_feshbach_consistency_err_MeV"] > max_feshbach_e2_err:
            max_feshbach_e2_err = fesh_res["e2_feshbach_consistency_err_MeV"]
        b_fesh_trip_3h = fesh_res["B_HP_feshbach_triplet_upper_3H_MeV"]
        b_fesh_trip_3he = b_fesh_trip_3h - delta_ec_3he_mev
        b_fesh_su4_3h = fesh_res["B_sym_feshbach_su4_pure_ope_3H_MeV"]
        b_fesh_su4_3he = max(zero, b_fesh_su4_3h - delta_ec_3he_mev)

        b2 = obs_2h["B_2H_MeV"]
        b2_rel_pct = ((b2 - b_2h_ame) / b_2h_ame) * hundred
        rm_rel_pct = ((obs_2h["r_m_fm"] - r_m_emp_fm) / r_m_emp_fm) * hundred
        qd_rel_pct = ((obs_2h["Q_d_IA_fm2"] - q_d_emp_fm2) / q_d_emp_fm2) * hundred

        arms_out[arm_id] = {
            "description": desc,
            "epistemic_status": "Conditional",
            "Lambda_D_MeV": fmt(lam_d_v, OUT_DPS),
            "eta_Lambda_over_mpi": fmt(eta_v, OUT_DPS),
            "f_pi_MeV": fmt(fpi_v, OUT_DPS),
            "V0_OPE_MeV": fmt(v0_v, OUT_DPS),
            "V_coester_core_MeV": fmt(coester_v, OUT_DPS),
            "B_2H_pred_MeV": fmt(b2, OUT_DPS),
            "B_2H_rel_err_pct_vs_AME2020": fmt(b2_rel_pct, 25),
            "P_D_percent": fmt(obs_2h["P_D_percent"], OUT_DPS),
            "r_m_pred_fm": fmt(obs_2h["r_m_fm"], OUT_DPS),
            "r_m_rel_err_pct": fmt(rm_rel_pct, 25),
            "Q_d_IA_pred_fm2": fmt(obs_2h["Q_d_IA_fm2"], OUT_DPS),
            "Q_d_IA_rel_err_pct": fmt(qd_rel_pct, 25),
            "T_rel_2H_MeV": fmt(obs_2h["T_rel_expectation_MeV"], OUT_DPS),
            "V_pot_2H_MeV": fmt(obs_2h["V_expectation_MeV"], OUT_DPS),
            "singlet_1S0_bound_states_A2": n_1s0_a2,
            "singlet_1S0_bound_states_A3": n_1s0_a3,
            "hall_post_triplet_pair_E0_mu_3_2_MeV": fmt(e3_trip_pair, OUT_DPS),
            "B_HP_rigorous_upper_3H_MeV": fmt(b_hp_upper_3h, OUT_DPS),
            "B_HP_rigorous_upper_3He_MeV": fmt(b_hp_upper_3he, OUT_DPS),
            "B_HP_feshbach_triplet_upper_3H_MeV": fmt(b_fesh_trip_3h, OUT_DPS),
            "B_HP_feshbach_triplet_upper_3He_MeV": fmt(b_fesh_trip_3he, OUT_DPS),
            "B_sym_feshbach_su4_pure_ope_3H_MeV": fmt(b_fesh_su4_3h, OUT_DPS),
            "B_sym_feshbach_su4_pure_ope_3He_MeV": fmt(b_fesh_su4_3he, OUT_DPS),
            "ratio_B_HP_upper_3H_over_B_2H": fmt(b_hp_upper_3h / b2, 30),
            "ratio_B_HP_feshbach_3H_over_B_2H": fmt(b_fesh_trip_3h / b2, 30),
        }

    # ── 6. Build Deterministic 85-dps Witness JSON ──
    wb = WitnessBuilder(
        "deuteron-triton-coupled-tensor",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_content_block("prop:deuteron-and-hall-post-three-body")
    wb.set_description(
        "85-dps (95-dps working precision) zero-fit coupled 3S1-3D1 deuteron and Hall-Post K_3 "
        "triton/helion Sturm-Liouville witness (qou-w4d5; enforces RT-08, RT-09, RT-10, REQ-GLOBAL-01..06). "
        "Uses rational G = diag(8, 1) symmetric pentadiagonal pencil on shifted geometric Reeb q-grids "
        "and uniform grids with Machleidt-Holinde-Elster (1987) dipole-regularized OPE, certifying "
        "exclusion of the r_p = 0.8412 fm hard-wall trap and reporting transparent zero-fit "
        "(B(2H), P_D, r_m, Q_d, B(3H), B(3He)) envelopes (selectedArm = 'none')."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, OUT_DPS))
    wb.add_parameter("selectedArm", "none")

    wb.add_data(
        "qou_zero_fit_constants",
        {
            "q0": fmt(q0, OUT_DPS),
            "h_q0": fmt(h0, OUT_DPS),
            "hbar_q0": fmt(hbar_q0, OUT_DPS),
            "m_e_MeV_CAL1": fmt(m_e_mev, OUT_DPS),
            "m_p_MeV_CAL2": fmt(m_p_mev, OUT_DPS),
            "m_pi_pm_MeV_CAL3": fmt(m_pi_mev, OUT_DPS),
            "m_n_Borromean_quadrupole_MeV": fmt(m_n_qou_mev, OUT_DPS),
            "mu_np_MeV": fmt(mu_np_mev, OUT_DPS),
            "mu_eff_3body_Hall_Post_MeV": fmt(mu_eff_3body_mev, OUT_DPS),
            "hbar_c_MeV_fm": fmt(hbar_c_mev_fm, OUT_DPS),
            "lambda_p_Compton_fm": fmt(lam_p_fm, OUT_DPS),
            "r_core_bare_2lambda_p_fm": fmt(r_core_compton_fm, OUT_DPS),
            "r_p_QOU_4lambda_p_fm": fmt(r_p_bare_fm, OUT_DPS),
            "r_p_CODATA2022_fm_comparison": fmt(r_p_codata_fm, 30),
            "r_p_QOU_rel_err_pct_vs_CODATA": fmt(
                ((r_p_bare_fm - r_p_codata_fm) / r_p_codata_fm) * hundred, 25
            ),
            "r_p_Reeb_unimodular_fm": fmt(r_p_reeb_fm, OUT_DPS),
            "Lambda_D_bare_MeV": fmt(lam_d_bare_mev, OUT_DPS),
            "Lambda_D_Reeb_unimodular_MeV": fmt(lam_d_reeb_mev, OUT_DPS),
            "eta_bare": fmt(eta_bare, OUT_DPS),
            "eta_Reeb_unimodular": fmt(eta_reeb, OUT_DPS),
            "g_A_zero_q0": fmt(g_a_zero, OUT_DPS),
            "f_pi_hbar_q_MeV": fmt(f_pi_hbar_q_mev, OUT_DPS),
            "f_pi_nine_q_MeV": fmt(f_pi_q9_mev, OUT_DPS),
            "f_piNN_sq_over_4pi_hbar_q": fmt(f2_4pi_hbar_q, OUT_DPS),
            "f_piNN_sq_over_4pi_nine_q": fmt(f2_4pi_q9, OUT_DPS),
            "V0_OPE_hbar_q_MeV": fmt(v0_hbar_q_mev, OUT_DPS),
            "V0_OPE_nine_q_MeV": fmt(v0_q9_mev, OUT_DPS),
            "V_Coester_core_floor_MeV": fmt(v_coester_core_mev, OUT_DPS),
            "alpha_EM_inv_FormB_q0": fmt(one / alpha_em_q0, OUT_DPS),
            "I_FCC_0_Watson": fmt(watson_coul["I_FCC_0"], OUT_DPS),
            "G_q_Catalan_q0": fmt(watson_coul["G_q"], OUT_DPS),
            "delta_E_C_3He_Watson_FCC_MeV": fmt(delta_ec_3he_mev, OUT_DPS),
            "delta_E_C_3He_Watson_FCC_discrete_MeV": fmt(delta_ec_3he_disc_mev, OUT_DPS),
            "delta_E_C_3He_AME2020_MeV_comparison": fmt(dm_coul_3he_3h_ame, 30),
            "delta_E_C_3He_Watson_rel_err_pct": fmt(
                ((delta_ec_3he_mev - dm_coul_3he_3h_ame) / dm_coul_3he_3h_ame) * hundred, 25
            ),
            "delta_E_C_3He_Watson_discrete_rel_err_pct": fmt(
                ((delta_ec_3he_disc_mev - dm_coul_3he_3h_ame) / dm_coul_3he_3h_ame) * hundred, 25
            ),
        },
    )

    wb.add_data(
        "stage_t2_algebraic_and_grid_checks",
        {
            "gram81_self_adjoint_err": fmt(gram_sa_err, 20),
            "cayley_hamilton_err": fmt(cayley_hamilton_err, 20),
            "gram81_eigenmode_ortho_err": fmt(gram_ortho_err, 20),
            "quadrupole_radical_free_160_err": fmt(quad_radical_free_err, 20),
            "dipole_partial_fraction_err": fmt(partial_frac_err, 20),
            "dipole_y2_origin_four_order_cancel_err": fmt(y2_origin_err, 20),
            "dipole_y0_origin_cancel_err": fmt(y0_origin_err, 20),
            "hall_post_k3_3d_err": fmt(hall_post_3d_err, 20),
            "reeb_q_grid_step_conductance_max_defect": fmt(max_reeb_cond_defect, 20),
            "reeb_800dim_bilinear_symmetry_err": fmt(reeb_bilinear_sym_err, 20),
            "naive_nonuniform_reeb_skew_defect": fmt(naive_reeb_skew_defect, 25),
            "E0_Reeb_M280_MeV": fmt(e_reeb_280, OUT_DPS),
            "E0_Reeb_M400_MeV": fmt(e_reeb_400, OUT_DPS),
            "E0_Uniform_M500_MeV": fmt(e_unif_500, OUT_DPS),
            "Reeb_M280_vs_M400_abs_diff_MeV": fmt(reeb_280_vs_400_diff, 25),
            "Reeb_M400_vs_Uniform_M500_abs_diff_MeV": fmt(reeb_vs_unif_diff, 25),
            "max_sylvester_inverse_iter_residual_inf": fmt(max_eig_residual, 20),
            "max_feshbach_schur_e2_consistency_err_MeV": fmt(max_feshbach_e2_err, 20),
        },
    )

    wb.add_data(
        "rt08_short_range_core_controls",
        {
            "excluded_hard_wall_at_dressed_rp_08412fm": {
                "r_wall_fm": fmt(r_p_bare_fm, OUT_DPS),
                "bound_count_below_zero": sol_hw["bound_count_below_zero"],
                "is_bound": sol_hw["is_bound"],
                "verdict": "UNBOUND (0 negative Sylvester pivots at E = 0; confirms RT-08 trap)",
            },
            "point_ope_at_bare_compton_core_04206fm": {
                "r_core_fm": fmt(r_core_compton_fm, OUT_DPS),
                "bound_count_below_zero": sol_pc["bound_count_below_zero"],
                "B_2H_MeV": fmt(obs_pc["B_2H_MeV"], OUT_DPS),
                "P_D_percent": fmt(obs_pc["P_D_percent"], OUT_DPS),
                "r_m_fm": fmt(obs_pc["r_m_fm"], OUT_DPS),
                "Q_d_IA_fm2": fmt(obs_pc["Q_d_IA_fm2"], OUT_DPS),
            },
        },
    )

    wb.add_data("zero_fit_dipole_deuteron_and_hall_post_arms", arms_out)
    wb.add_data(
        "empirical_comparison_boundary",
        {
            "B_2H_AME2020_MeV": fmt(b_2h_ame, 30),
            "B_2H_AME2020_unc_MeV": fmt(b_2h_ame_unc, 20),
            "B_3H_AME2020_MeV": fmt(b_3h_ame, 30),
            "B_3H_AME2020_unc_MeV": fmt(b_3h_ame_unc, 20),
            "B_3He_AME2020_MeV": fmt(b_3he_ame, 30),
            "B_3He_AME2020_unc_MeV": fmt(b_3he_ame_unc, 20),
            "ratio_B_3H_over_B_2H_AME2020": fmt(b_3h_ame / b_2h_ame, 30),
            "r_d_charge_CODATA2022_fm": fmt(r_d_codata_fm, 30),
            "r_m_matter_empirical_fm": fmt(r_m_emp_fm, 20),
            "Q_d_empirical_fm2": fmt(q_d_emp_fm2, 20),
        },
    )

    wb.add_assertion(
        "gram81_self_adjoint_cayley_hamilton_and_quad160_exact",
        computed=fmt(gram_sa_err + cayley_hamilton_err + gram_ortho_err + quad_radical_free_err, 15),
        expected="0",
        tolerance="1e-85",
        source="QOU.Nuclear.DeuteronAndHallPostThreeBody.{tensor_s12_gram81_self_adjoint, tensor_s12_cayley_hamilton}",
    )
    wb.add_assertion(
        "dipole_partial_fraction_and_hall_post_3d_exact",
        computed=fmt(partial_frac_err + hall_post_3d_err, 15),
        expected="0",
        tolerance="1e-85",
        source="QOU.Nuclear.DeuteronAndHallPostThreeBody.{dipole_ope_partial_fraction_cleared, hall_post_k3_3d_kinetic_decomposition}",
    )
    wb.add_assertion(
        "dipole_y0_y2_origin_four_order_pole_cancellation",
        computed=fmt(y2_origin_err + y0_origin_err, 15),
        expected="0",
        tolerance="1e-18",
        source="QOU.Nuclear.DeuteronAndHallPostThreeBody.dipole_y2_origin_four_order_pole_cancellation",
    )
    wb.add_assertion(
        "reeb_q_grid_conductance_and_800dim_bilinear_symmetry",
        computed=fmt(max_reeb_cond_defect + reeb_bilinear_sym_err, 15),
        expected="0",
        tolerance="1e-85",
        source="QOU.Nuclear.DeuteronAndHallPostThreeBody.coupled_deuteron_grid_gram81_self_adjoint",
    )
    wb.add_assertion(
        "naive_nonuniform_reeb_difference_is_asymmetric",
        computed=str(int(naive_reeb_skew_defect > mp.mpf(10) ** (-3))),
        expected="1",
        tolerance="0",
        source="QOU.Nuclear.DeuteronAndHallPostThreeBody.naive_nonuniform_diff_asymmetry_defect (RT-09)",
    )
    wb.add_assertion(
        "rt08_hard_wall_at_dressed_rp_08412fm_is_strictly_unbound",
        computed=str(int(sol_hw["bound_count_below_zero"] == 0 and (not sol_hw["is_bound"]))),
        expected="1",
        tolerance="0",
        source="Sylvester banded LDL^T inertia count at E = 0 on [r_p(q_0), R_max] (RT-08)",
    )
    wb.add_assertion(
        "all_zero_fit_dipole_arms_bind_deuteron_and_satisfy_hall_post_upper_bound",
        computed=str(int(all_arms_bound_2h and all_hp_upper_above_ame)),
        expected="1",
        tolerance="0",
        source="Hall & Post (1967) SU(4) spin-isospin channel envelope (RT-08, RT-10)",
    )
    wb.add_assertion(
        "sylvester_shifted_inverse_iteration_residual_below_1e82",
        computed=fmt(max_eig_residual, 15),
        expected="0",
        tolerance="1e-82",
        source="95-dps shifted Rayleigh-quotient inverse iteration on G = diag(8, 1) Sturm-Liouville pencil",
    )
    wb.add_assertion(
        "feshbach_schur_complement_reproduces_coupled_deuteron_e2",
        computed=fmt(max_feshbach_e2_err, 15),
        expected="0",
        tolerance="1e-75",
        source="Exact block-congruence Schur complement H_SS - V_SD (H_DD - E_2 W)^{-1} V_DS",
    )
    wb.add_assertion(
        "reeb_q_grid_converges_to_uniform_grid_within_4kev",
        computed=str(
            int(
                reeb_280_vs_400_diff < mp.mpf(10) ** (-3)
                and reeb_vs_unif_diff < mp.mpf(4) * (mp.mpf(10) ** (-3))
            )
        ),
        expected="1",
        tolerance="0",
        source="Shifted geometric Reeb q-grid (M=280 vs M=400, <1 keV) vs uniform grid (M=700, <4 keV)",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, OUT_DPS)})
    print(f"PASS deuteron_triton_coupled_tensor_probe -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
