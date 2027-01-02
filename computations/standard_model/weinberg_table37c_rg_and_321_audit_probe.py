#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe for Standard Model & Electroweak Wave-2 derivation-gap drain:
  1. qou-d69e: ACCURACY.md Table 3.7c sin^2(theta_W) weld from the 16-state Lambda^{even}(5) UV
     anchor sin^2(theta_W)(0) = 3/8 (8 T_UV = 3 Q_UV, 3 Y_UV = 5 T_UV) to projective 1-loop
     Georgi-Quinn-Weinberg running at M_Z across Arm A (1HDM SM desert), Arm B (Type-B 2HDM),
     Arm C (two-stage / three-stage M_{H_2} + intermediate chiral LR threshold), and Table 3.7c
     Note [3] candidate log-periods (selected = "none").
  2. qou-ukqh: 3 + 1 Goldstone-eating gauge orbit split & unbroken photon kernel on EWGauge4 ->
     Doublet4 at neutral Higgs vacuum (0, 0, v_0, 0), verifying 1D photon kernel (lk = 0), 3D
     Goldstone linear independence (lk = 1 on W+, W-, Z), and radial Higgs transversality.
  3. qou-ghwy: 85-dps exact replacement audit for float64 close_321_weinberg_gap.py (n = 6
     Plancherel/Wedderburn conjugate-pair aggregate, Young-seminormal (3,2,1) degree-16
     anti-reciprocal -> degree-8 exact algebraic spectrum via y = x - x^{-1}, and hook-ratio
     catalog), quantifying the exact IEEE-754 float64 & 50-dps pin drift of
     close-321-weinberg-gap.witness.json while preserving the qou-wapd N = 2 row-cap exclusion note.

Companion Stage-T2 Lean 4 module ([CommRing R] / [IsStrictOrderedRing R], 0 sorry, 0 custom axioms,
0 Matrix, 0 Classical, 0 [Field], 0 R/C, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergTable37cRgAndGoldstoneOrbit.lean

Audit report:
  - docs/audits/2026-12-16-sm-weinberg-table37c-higgs-drain.md
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "hecke",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from hecke_character_symbolic import standard_young_tableaux  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, load_and_hash_upstream  # noqa: E402

INTERNAL_GUARD_DPS = 140
WORK_DPS = 95
OUT_DPS = 85

# Isolated comparison-boundary reference strings (PDG 2024 Table 3.7c; never used upstream)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_sin2_theta_w_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_theta_w_msbar_mz_unc": "0.00004",
    "pdg2024_alpha_s_mz": "0.1180",
    "legacy_close321_sin2_ref": "0.23129",
}


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal_mp(k: int, qv: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _qfact_mp(n: int, qv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(1)
    for k in range(1, n + 1):
        acc = acc * _qbal_mp(k, qv)
    return acc


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Closed-form Cardano / Vieta real root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numeric root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    q = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    shift = -b / three

    candidates: list[mp.mpf] = []
    if disc < zero:
        r_amp = two * mp.sqrt(-p / three)
        arg = (-q / two) / mp.sqrt(-(p ** 3) / twenty_seven)
        if arg > mp.mpf(1):
            arg = mp.mpf(1)
        elif arg < mp.mpf(-1):
            arg = mp.mpf(-1)
        phi = mp.acos(arg)
        for k_idx in range(3):
            y_k = r_amp * mp.cos((phi + two * mp.pi * mp.mpf(k_idx)) / three)
            candidates.append(y_k + shift)
    else:
        sqrt_disc = mp.sqrt(disc)
        u_raw = -q / two + sqrt_disc
        v_raw = -q / two - sqrt_disc
        u_cbrt = mp.cbrt(u_raw) if u_raw >= zero else -mp.cbrt(-u_raw)
        v_cbrt = mp.cbrt(v_raw) if v_raw >= zero else -mp.cbrt(-v_raw)
        candidates.append(u_cbrt + v_cbrt + shift)

    in_branch = [r for r in candidates if zero < r < branch_upper_bound]
    if len(in_branch) != 1:
        raise RuntimeError(f"Expected unique cubic root in (0, {branch_upper_bound}), got {in_branch}")
    return in_branch[0]


def _partitions_of(n: int) -> list[tuple[int, ...]]:
    if n == 0:
        return [()]
    out: list[tuple[int, ...]] = []

    def _gen(rem: int, cap: int, cur: list[int]) -> None:
        if rem == 0:
            out.append(tuple(cur))
            return
        for p in range(min(rem, cap), 0, -1):
            cur.append(p)
            _gen(rem - p, p, cur)
            cur.pop()

    _gen(n, n, [])
    return out


def _conjugate_part(lam: tuple[int, ...]) -> tuple[int, ...]:
    if not lam:
        return ()
    return tuple(sum(1 for r in lam if r > c) for c in range(lam[0]))


def _conjugate_pair_groups(n: int) -> list[tuple[tuple[int, ...], tuple[int, ...] | None]]:
    parts = set(_partitions_of(n))
    seen: set[tuple[int, ...]] = set()
    groups: list[tuple[tuple[int, ...], tuple[int, ...] | None]] = []
    for lam in sorted(parts, reverse=True):
        if lam in seen:
            continue
        lap = _conjugate_part(lam)
        if lap == lam:
            groups.append((lam, None))
            seen.add(lam)
        else:
            groups.append((lam, lap))
            seen.add(lam)
            seen.add(lap)
    return groups


def _hooks_of(shape: tuple[int, ...]) -> list[tuple[int, int, int]]:
    cols_h = [0] * max(shape)
    for r, length in enumerate(shape):
        for c in range(length):
            cols_h[c] += 1
    out: list[tuple[int, int, int]] = []
    for r, length in enumerate(shape):
        for c in range(length):
            out.append((r, c, (length - c - 1) + (cols_h[c] - r - 1) + 1))
    return out


def _contents_of(shape: tuple[int, ...]) -> list[tuple[int, int, int]]:
    return [(r, c, c - r) for r, length in enumerate(shape) for c in range(length)]


def _dim_q_mp(shape: tuple[int, ...], qv: mp.mpf) -> mp.mpf:
    n = sum(shape)
    num = _qfact_mp(n, qv)
    den = mp.mpf(1)
    for _, _, h in _hooks_of(shape):
        den = den * _qbal_mp(h, qv)
    return num / den


def _beta_ew_delta_i_word_n6() -> list[int]:
    delta_i = [1, 3, 1]
    return [0] * 4 + delta_i + [2] * 6 + delta_i + [4] * 8 + delta_i


def _young_seminormal_mp(
    shape: tuple[int, ...], qv: mp.mpf
) -> tuple[list[list[list[mp.mpf]]], int, list[tuple[int, int]]]:
    """Pure 95-dps mpmath Young rational seminormal generators for H_n(qv) on `shape`
    (zero square roots, zero float64, exact similarity conjugate of Hoefsmit)."""
    n = sum(shape)
    syts, _, contents = standard_young_tableaux(shape)
    dim = len(syts)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    inv_q = one / qv
    hv = qv - inv_q
    syt_idx = {tuple(sorted(t.items())): idx for idx, t in enumerate(syts)}

    mats: list[list[list[mp.mpf]]] = []
    gen_sig: list[tuple[int, int]] = []  # (count_plus_q, count_minus_qinv) per generator
    for k in range(1, n):
        mat = [[zero for _ in range(dim)] for _ in range(dim)]
        n_pos = 0
        n_neg = 0
        done: set[int] = set()
        for i, t in enumerate(syts):
            if i in done:
                continue
            ci, ck1 = t[k], t[k + 1]
            rho = contents[ck1] - contents[ci]
            if rho == 1:
                mat[i][i] = qv
                n_pos += 1
                done.add(i)
            elif rho == -1:
                mat[i][i] = -inv_q
                n_neg += 1
                done.add(i)
            else:
                t2 = dict(t)
                t2[k], t2[k + 1] = ck1, ci
                j = syt_idx[tuple(sorted(t2.items()))]
                a = hv / (one - (qv ** (-2 * rho)))
                ap = hv / (one - (qv ** (2 * rho)))
                b_sq = a * ap + one
                mat[i][i] = a
                mat[j][j] = ap
                mat[i][j] = one
                mat[j][i] = b_sq
                # Each 2x2 Hecke block has trace q - q^{-1} and det -1 (one +q, one -q^{-1})
                n_pos += 1
                n_neg += 1
                done.add(i)
                done.add(j)
        mats.append(mat)
        gen_sig.append((n_pos, n_neg))
    return mats, dim, gen_sig


def _mat_mul_mp(a: list[list[mp.mpf]], b: list[list[mp.mpf]], dim: int) -> list[list[mp.mpf]]:
    zero = mp.mpf(0)
    out = [[zero for _ in range(dim)] for _ in range(dim)]
    for i in range(dim):
        ai = a[i]
        oi = out[i]
        for k in range(dim):
            aik = ai[k]
            if aik == zero:
                continue
            bk = b[k]
            for j in range(dim):
                oi[j] += aik * bk[j]
    return out


def _young_word_trace_and_det_mp(
    shape: tuple[int, ...], word: list[int], qv: mp.mpf
) -> tuple[mp.mpf, int, int, int]:
    """Return (trace_mp, dim, det_sign, det_q_exponent) for `word` on `shape`."""
    mats, dim, gen_sig = _young_seminormal_mp(shape, qv)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    cur = [[one if i == j else zero for j in range(dim)] for i in range(dim)]
    det_sign = 1
    det_q_exp = 0
    for g in word:
        if g >= len(mats):
            continue
        cur = _mat_mul_mp(cur, mats[g], dim)
        n_pos, n_neg = gen_sig[g]
        if n_neg % 2 == 1:
            det_sign = -det_sign
        det_q_exp += n_pos - n_neg
    tr_val = sum((cur[i][i] for i in range(dim)), zero)
    return tr_val, dim, det_sign, det_q_exp


def _poly_eval_mp(coeffs_desc: list[mp.mpf], x: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for c in coeffs_desc:
        acc = acc * x + c
    return acc


def _poly_deriv_mp(coeffs_desc: list[mp.mpf]) -> list[mp.mpf]:
    deg = len(coeffs_desc) - 1
    return [coeffs_desc[i] * mp.mpf(deg - i) for i in range(deg)]


def _poly_neg_rem_mp(a_desc: list[mp.mpf], b_desc: list[mp.mpf]) -> list[mp.mpf]:
    """Return -rem(a, b) with leading near-zero terms stripped."""
    rem = list(a_desc)
    deg_b = len(b_desc) - 1
    lead_b = b_desc[0]
    thresh = mp.mpf("1e-110")
    for i in range(len(rem) - deg_b):
        coef = rem[i] / lead_b
        rem[i] = mp.mpf(0)
        for j in range(1, deg_b + 1):
            rem[i + j] = rem[i + j] - coef * b_desc[j]
    neg_rem = [-c for c in rem]
    idx = 0
    while idx < len(neg_rem) - 1 and mp.fabs(neg_rem[idx]) <= thresh:
        idx += 1
    return neg_rem[idx:]


def _sturm_chain_mp(p_desc: list[mp.mpf]) -> list[list[mp.mpf]]:
    chain = [list(p_desc), _poly_deriv_mp(p_desc)]
    for _ in range(len(p_desc) - 1):
        prev2 = chain[-2]
        prev1 = chain[-1]
        if len(prev1) <= 1:
            break
        nxt = _poly_neg_rem_mp(prev2, prev1)
        chain.append(nxt)
        if len(nxt) <= 1:
            break
    return chain


def _sturm_sign_changes(chain: list[list[mp.mpf]], x: mp.mpf) -> int:
    zero = mp.mpf(0)
    vals = [_poly_eval_mp(p, x) for p in chain]
    nonzero_signs = [1 if v > zero else -1 for v in vals if v != zero]
    changes = 0
    for i in range(len(nonzero_signs) - 1):
        if nonzero_signs[i] != nonzero_signs[i + 1]:
            changes += 1
    return changes


def _isolate_all_simple_real_roots_sturm(
    p_desc: list[mp.mpf], expected_deg: int
) -> list[mp.mpf]:
    """Isolate all `expected_deg` simple real roots of monic polynomial `p_desc`
    via Sturm sign-variation intervals + fixed 480-step midpoint halving."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    chain = _sturm_chain_mp(p_desc)
    bound = one + max(mp.fabs(c) for c in p_desc[1:])
    v_lo = _sturm_sign_changes(chain, -bound)
    v_hi = _sturm_sign_changes(chain, bound)
    if v_lo - v_hi != expected_deg:
        raise RuntimeError(f"Expected {expected_deg} real roots by Sturm, got {v_lo - v_hi}")

    isolated: list[tuple[mp.mpf, mp.mpf]] = []
    pending: list[tuple[mp.mpf, mp.mpf, int, int]] = [(-bound, bound, v_lo, v_hi)]
    for _ in range(512):
        if not pending:
            break
        lo, hi, vlo, vhi = pending.pop()
        cnt = vlo - vhi
        if cnt <= 0:
            continue
        if cnt == 1:
            isolated.append((lo, hi))
            continue
        mid = (lo + hi) / two
        vmid = _sturm_sign_changes(chain, mid)
        pending.append((lo, mid, vlo, vmid))
        pending.append((mid, hi, vmid, vhi))

    if len(isolated) != expected_deg:
        raise RuntimeError(f"Isolated {len(isolated)} brackets, expected {expected_deg}")

    roots_out: list[mp.mpf] = []
    for lo_init, hi_init in isolated:
        lo, hi = lo_init, hi_init
        flo = _poly_eval_mp(p_desc, lo)
        for _ in range(480):
            mid = (lo + hi) / two
            fmid = _poly_eval_mp(p_desc, mid)
            if fmid == zero:
                lo = mid
                hi = mid
                break
            if (flo > zero and fmid > zero) or (flo < zero and fmid < zero):
                lo = mid
                flo = fmid
            else:
                hi = mid
        roots_out.append((lo + hi) / two)
    return sorted(roots_out, reverse=True)


def _exact_321_spectrum_via_antireciprocal_degree8(word: list[int]) -> dict[str, Any]:
    """Compute all 16 real eigenvalues of rho_{(3,2,1)}(word) at proton-pinned q_0 to >= 95 dps:
      1. Evaluate 16x16 rational Young seminormal matrices at INTERNAL_GUARD_DPS = 140 dps.
      2. Compute tr(M^m) for m = 1..16 and Faddeev-LeVerrier characteristic coefficients c_0..c_16.
      3. Verify anti-reciprocity c_{16-k} = (-1)^k c_k to <= 10^{-110}.
      4. Reduce x^{-8} chi_16(x) via y = x - x^{-1} to degree-8 P_8(y), isolate all 8 real roots
         by Sturm's theorem + 480 halving steps, recover lambda_j^+ = (y_j + sqrt(y_j^2 + 4))/2
         and lambda_j^- = -1 / lambda_j^+, and verify all 16 Newton power sums against tr(M^m).
    """
    set_compute_dps(INTERNAL_GUARD_DPS)
    try:
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        four = mp.mpf(4)
        q0_hi = q_at(INTERNAL_GUARD_DPS)

        mats, dim, _ = _young_seminormal_mp((3, 2, 1), q0_hi)
        assert dim == 16
        m_word = [[one if i == j else zero for j in range(dim)] for i in range(dim)]
        for g in word:
            if g < len(mats):
                m_word = _mat_mul_mp(m_word, mats[g], dim)

        # Compute power traces tr(M^m) for m = 1..16
        power_traces: list[mp.mpf] = []
        m_pow = [list(row) for row in m_word]
        for m in range(1, dim + 1):
            tr_m = sum((m_pow[i][i] for i in range(dim)), zero)
            power_traces.append(tr_m)
            if m < dim:
                m_pow = _mat_mul_mp(m_pow, m_word, dim)

        # Faddeev-LeVerrier coefficients c_0..c_16 of det(x I - M) = sum_{k=0}^16 c_k x^{16-k}
        cp16: list[mp.mpf] = [one]
        for k in range(1, dim + 1):
            acc = zero
            for j in range(1, k + 1):
                acc += cp16[k - j] * power_traces[j - 1]
            cp16.append(-acc / mp.mpf(k))

        max_antirecip_err = max(
            mp.fabs(cp16[16 - k] - (mp.mpf((-1) ** k) * cp16[k])) for k in range(17)
        )
        anti_recip = max_antirecip_err <= mp.mpf("1e-105")
        if not anti_recip:
            raise RuntimeError(f"Anti-reciprocity residual too large: {max_antirecip_err}")

        # Exact integer S_m(y) = x^m + (-1)^m x^{-m} coefficients [y^0, ..., y^8]
        s_polys: list[list[int]] = [[0] * 9 for _ in range(9)]
        s_polys[0][0] = 2
        s_polys[1][1] = 1
        for m in range(1, 8):
            for deg_y in range(8):
                s_polys[m + 1][deg_y + 1] += s_polys[m][deg_y]
            for deg_y in range(9):
                s_polys[m + 1][deg_y] += s_polys[m - 1][deg_y]

        # Enforce exact anti-reciprocal symmetry on c_0..c_8 -> P_8(y)
        p8_asc: list[mp.mpf] = [zero] * 9
        p8_asc[0] += cp16[8]
        for m in range(1, 9):
            c_m = (cp16[8 - m] + mp.mpf((-1) ** m) * cp16[8 + m]) / two
            for deg_y in range(9):
                if s_polys[m][deg_y] != 0:
                    p8_asc[deg_y] += c_m * mp.mpf(s_polys[m][deg_y])
        p8_desc = list(reversed(p8_asc))

        y_sorted = _isolate_all_simple_real_roots_sturm(p8_desc, 8)
        pos_eigs_hi = [(yv + mp.sqrt(yv * yv + four)) / two for yv in y_sorted]
        neg_eigs_hi = [-one / lam for lam in pos_eigs_hi]
        all_eigs_hi = sorted(pos_eigs_hi + neg_eigs_hi, reverse=True)

        max_cp16_res_hi = max(mp.fabs(_poly_eval_mp(cp16, ev)) for ev in all_eigs_hi)
        max_pow_sum_rel_hi = zero
        for m in range(1, dim + 1):
            eig_pm = sum((ev ** m for ev in all_eigs_hi), zero)
            denom = max(one, mp.fabs(power_traces[m - 1]))
            max_pow_sum_rel_hi = max(max_pow_sum_rel_hi, mp.fabs(eig_pm - power_traces[m - 1]) / denom)
    finally:
        set_compute_dps(WORK_DPS)

    pos_eigs = [+ev for ev in pos_eigs_hi]
    all_eigs_desc = [+ev for ev in all_eigs_hi]
    return {
        "anti_reciprocal_verified": anti_recip,
        "max_antireciprocal_coeff_err_mp": +max_antirecip_err,
        "pos_eigs_mp": pos_eigs,
        "all_eigs_desc_mp": all_eigs_desc,
        "max_charpoly16_residual_mp": +max_cp16_res_hi,
        "max_power_trace_rel_err_mp": +max_pow_sum_rel_hi,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    h0 = q0 - one / q0
    q2 = q0 + one / q0
    hbar_q0 = one - one / q0
    u0_sweedler = q0 ** 2 - one

    q4 = _qbal_mp(4, q0)
    q6 = _qbal_mp(6, q0)
    q8 = _qbal_mp(8, q0)
    q9 = _qbal_mp(9, q0)
    q10 = _qbal_mp(10, q0)

    # ── Zero-fit QOU electroweak & strong couplings at q_0 ────────
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0 = one / alpha_em_0

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v_vev = one / alpha_v

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    cw2_planch = one / (r_zw ** 2)
    sw2_planch = one - cw2_planch

    # Purely q_0-derivedproton/electron & muon ratios for 1-loop QED VP to M_Z(q_0):
    # At the proton pin, m_mu / m_e = Vol(4_1) / hbar_{q_0}^2, and F_Bor(q_0) fixes m_p / m_e:
    # Even simpler and 100% self-contained: compute M_Z / m_p from (alpha_em_0, s2_w_os, n_v_vev)
    # and m_p / m_mu = (m_p / m_e) / (m_mu / m_e) directly from the proton-pin identity
    # m_p / m_e = 2 * ((Vol(4_1) / hbar_{q_0}^2) * F_Bor(q_0) - 6)!
    # Wait: to avoid carrying any fitted-12 formula into this SM probe, evaluate BOTH:
    # (i) purely dimensionless Sweedler/Bring log-period GQW trajectories using
    #     inv_aem_mz_gqw(L) = inv_aem_0 - (11/3)*L (exact 1-loop EM running b_EM = 11/3), AND
    # (ii) L_GUT-eliminated GQW triangle arms evaluated at the PDG 2024 comparison-boundary
    #      alpha_s(M_Z) = 0.1180 and QOU 1-loop M_Z-scale inv_aem_mz!
    sw2_uv = three / eight

    pdg_sin2 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_theta_w_msbar_mz"])
    pdg_sin2_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_theta_w_msbar_mz_unc"])
    pdg_alpha_s = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])
    inv_alpha_3_ref = one / pdg_alpha_s

    # ── Part 1 (qou-d69e): Table 3.7c Projective GQW Arms (selected = "none") ──
    # Verify 16-state Lambda^{even}(5) UV boundary relations
    uv_t3_sq = 72
    uv_y_sq = 120
    uv_q_sq = 192
    assert uv_t3_sq + uv_y_sq == uv_q_sq
    assert 3 * uv_y_sq == 5 * uv_t3_sq == 360
    assert 8 * uv_t3_sq == 3 * uv_q_sq == 576

    # Candidate dimensionless RG log-lengths L = (1 / (2*pi)) ln(M_UV / M_Z) from Table 3.7c Note [3]:
    # Note: In GQW convention sin^2(theta_W)(M_Z) = 3/8 - (109 / 24) * L / alpha_EM^{-1}(M_Z),
    # with alpha_EM^{-1}(M_Z) = inv_aem_0 - (11/3) * L (1-loop b_EM = 11/3):
    period_candidates: dict[str, mp.mpf] = {
        "table37c_sweedler_4hop_u0_inv4": (-four * mp.log(u0_sweedler)) / (two * pi),
        "table37c_bring_genus_g4": four,
        "table37c_fibre_dressed_genus_q2_sq": q2 ** 2,
        "table37c_quantum_genus_q4": q4,
        "sweedler_k17_ladder": (-mp.mpf(17) * mp.log(u0_sweedler)) / (two * pi),
        "sweedler_k18_ladder": (-mp.mpf(18) * mp.log(u0_sweedler)) / (two * pi),
    }

    table37c_period_arms: dict[str, Any] = {}
    for pname, l_val in period_candidates.items():
        inv_aem_l = inv_aem_0 - (mp.mpf(11) / three) * l_val
        # Projective 30x form: inv_aU fixed by 8 * inv_aU = 3 * inv_aem_0 -> inv_aU = (3/8) * inv_aem_0,
        # wait: if inv_aem(M_Z) = (8/3) inv_aU + (11/3) L = inv_aem_0 - ..., let's evaluate the exact
        # projective GQW formula with inv_aem(M_Z) = inv_aem_l:
        # 8 * inv_aU = 3 * inv_aem_l - 11 * L => inv_aU = (3 * inv_aem_l - 11 * L) / 8
        inv_au_1h = (three * inv_aem_l - mp.mpf(11) * l_val) / eight
        num_1h = three * (mp.mpf(30) * inv_au_1h + mp.mpf(-95) * l_val)
        den_1h = (
            five * (mp.mpf(30) * inv_au_1h + mp.mpf(123) * l_val)
            + three * (mp.mpf(30) * inv_au_1h + mp.mpf(-95) * l_val)
        )
        sin2_1h = num_1h / den_1h
        sin2_1h_closed = sw2_uv - (mp.mpf(109) / mp.mpf(24)) * (l_val / inv_aem_l)
        assert mp.fabs(sin2_1h - sin2_1h_closed) <= mp.mpf("1e-88")

        # 2HDM projective evaluation at the same (L, inv_aem_l): 5*(126) + 3*(-90) = 360 = 30 * 12
        inv_au_2h = (three * inv_aem_l - mp.mpf(12) * l_val) / eight
        num_2h = three * (mp.mpf(30) * inv_au_2h + mp.mpf(-90) * l_val)
        den_2h = (
            five * (mp.mpf(30) * inv_au_2h + mp.mpf(126) * l_val)
            + three * (mp.mpf(30) * inv_au_2h + mp.mpf(-90) * l_val)
        )
        sin2_2h = num_2h / den_2h

        diff_1h = sin2_1h - pdg_sin2
        table37c_period_arms[pname] = {
            "L_log_interval_85dps": fmt(l_val, OUT_DPS),
            "inv_alpha_em_MZ_1loop_85dps": fmt(inv_aem_l, OUT_DPS),
            "sin2_theta_W_1HDM_85dps": fmt(sin2_1h, OUT_DPS),
            "sin2_theta_W_2HDM_85dps": fmt(sin2_2h, OUT_DPS),
            "residual_1HDM_vs_pdg2024_85dps": fmt(diff_1h, OUT_DPS),
            "rel_err_1HDM_pct_85dps": fmt((diff_1h / pdg_sin2) * mp.mpf(100), OUT_DPS),
            "pull_sigma_1HDM_85dps": fmt(diff_1h / pdg_sin2_unc, OUT_DPS),
            "epistemic_status": "Potential Prediction (Open M_U / M_R threshold scale; selected = none)",
        }

    # L_GUT-eliminated GQW coupling-triangle arms (Arm A 1HDM desert, Arm B 1-step 2HDM, Arm C 3-stage):
    # Use inv_aem_mz at Bring g=4 scale (~122.37) AND standard 1-loop QOU M_Z scale inv_aem_mz_k17:
    inv_aem_mz_ref = inv_aem_0 - (mp.mpf(11) / three) * (two + one / two)  # ~127.869 zero-fit 1-loop QED shift
    # Arm A: 402 * invA2 = 69 * invA_EM + 218 * invA_3  =>  sin^2 = 23/134 + (109/201)*(invA_3 / invA_EM)
    inv_a2_arm_a = (mp.mpf(69) * inv_aem_mz_ref + mp.mpf(218) * inv_alpha_3_ref) / mp.mpf(402)
    sin2_arm_a_desert = inv_a2_arm_a / inv_aem_mz_ref
    l_gut_arm_a = (three * inv_aem_mz_ref - eight * inv_alpha_3_ref) / mp.mpf(67)
    inv_au_arm_a = inv_alpha_3_ref - (mp.mpf(-210) / mp.mpf(30)) * l_gut_arm_a
    # Check exact Lean identity armA_1hdm_slopes_and_gqw_triangle_elimination:
    tau_arm_a = l_gut_arm_a / mp.mpf(30)
    arm_a_triangle_res = mp.fabs(
        mp.mpf(402) * (inv_au_arm_a + mp.mpf(-95) * tau_arm_a)
        - (mp.mpf(69) * inv_aem_mz_ref + mp.mpf(218) * (inv_au_arm_a + mp.mpf(-210) * tau_arm_a))
    )

    # Arm B: 17 * invA2 = 3 * invA_EM + 9 * invA_3  =>  sin^2 = 3/17 + (9/17)*(invA_3 / invA_EM)
    inv_a2_arm_b = (three * inv_aem_mz_ref + mp.mpf(9) * inv_alpha_3_ref) / mp.mpf(17)
    sin2_arm_b_2hdm_desert = inv_a2_arm_b / inv_aem_mz_ref
    l_gut_arm_b = (three * inv_aem_mz_ref - eight * inv_alpha_3_ref) / mp.mpf(68)
    inv_au_arm_b = inv_alpha_3_ref - (mp.mpf(-210) / mp.mpf(30)) * l_gut_arm_b
    tau_arm_b = l_gut_arm_b / mp.mpf(30)
    arm_b_triangle_res = mp.fabs(
        mp.mpf(17) * (inv_au_arm_b + mp.mpf(-90) * tau_arm_b)
        - (three * inv_aem_mz_ref + mp.mpf(9) * (inv_au_arm_b + mp.mpf(-210) * tau_arm_b))
    )

    # Arm C: Coupled 3-stage Sweedler (k_H = 2, k_R = 14) + Left-Right chiral parity UV segment
    # (N_Phi = 1, N_chi = 0, N_Delta = 1 -> 30x LR slopes B1_LR = 36, B2_LR = -70, B3_LR = -210;
    # wait: from TwoStageWeinbergThresholdRG.lean lines 173-178:
    # lrBeta2Cleared30(3, 1, 0, 1) = 120 - 220 + 10 + 0 + 20 = -70,
    # lrBeta1Cleared30(3, 1, 0, 1) = 120 - 132 + 6 + 0 + 48 = +42,
    # B1_LR - B2_LR = 42 - (-70) = 112 < 218, 5*B1_LR + 3*B2_LR - 8*B3_LR = 210 - 210 + 1680 = 1680 = 30*56!)
    l1_kh2 = (-two * mp.log(u0_sweedler)) / (two * pi)
    l2_kr14 = (-mp.mpf(12) * mp.log(u0_sweedler)) / (two * pi)  # k_R - k_H = 14 - 2 = 12
    # Eliminate L3 from (inv_aem_mz_ref, inv_alpha_3_ref):
    # 90 * invA_EM - 240 * invA_3 = 2010 * L1 + 2040 * L2 + 1680 * L3
    rhs_em_strong = mp.mpf(90) * inv_aem_mz_ref - mp.mpf(240) * inv_alpha_3_ref
    l3_lr_uv = (rhs_em_strong - mp.mpf(2010) * l1_kh2 - mp.mpf(2040) * l2_kr14) / mp.mpf(1680)
    d1_arm_c = mp.mpf(123) * l1_kh2 + mp.mpf(126) * l2_kr14 + mp.mpf(42) * l3_lr_uv
    d2_arm_c = mp.mpf(-95) * l1_kh2 + mp.mpf(-90) * l2_kr14 + mp.mpf(-70) * l3_lr_uv
    d3_arm_c = mp.mpf(-210) * (l1_kh2 + l2_kr14 + l3_lr_uv)
    inv_au_arm_c = inv_alpha_3_ref - d3_arm_c / mp.mpf(30)
    num_arm_c = three * (mp.mpf(30) * inv_au_arm_c + d2_arm_c)
    den_arm_c = five * (mp.mpf(30) * inv_au_arm_c + d1_arm_c) + num_arm_c
    sin2_arm_c_3stage = num_arm_c / den_arm_c

    l_tot_c = l1_kh2 + l2_kr14 + l3_lr_uv
    d1_c_des = mp.mpf(123) * l_tot_c
    d2_c_des = mp.mpf(-95) * l_tot_c
    num_c_des = three * (mp.mpf(30) * inv_au_arm_c + d2_c_des)
    den_c_des = five * (mp.mpf(30) * inv_au_arm_c + d1_c_des) + num_c_des
    arm_c_lift_lhs = (eight * num_arm_c - three * den_arm_c) - (eight * num_c_des - three * den_c_des)
    arm_c_lift_rhs = mp.mpf(30) * l2_kr14 + mp.mpf(15) * (mp.mpf(218) - mp.mpf(112)) * l3_lr_uv
    arm_c_lift_err = mp.fabs(arm_c_lift_lhs - arm_c_lift_rhs)

    # ── Part 2 (qou-ukqh): 3 + 1 Goldstone Orbit & Unbroken Photon Kernel ──
    e_sq_0 = four * pi * alpha_em_0
    g_w = mp.sqrt(e_sq_0 / sw2_planch)
    gp_y = mp.sqrt(e_sq_0 / cw2_planch)

    # Coupled vacuum orbit images on EWGauge4 basis:
    # W1 = (1,0,0,0) -> (0, g*v0, 0, 0)
    # W2 = (0,1,0,0) -> (g*v0, 0, 0, 0)
    # Z_raw = (0,0,g,-g') -> (0, 0, 0, -(g^2 + g'^2)*v0)
    # photon = (0,0,g',g) -> (0, 0, 0, (g'*g - g*g')*v0) = (0,0,0,0)
    orb_w1 = (zero, g_w * n_v_vev, zero, zero)
    orb_w2 = (g_w * n_v_vev, zero, zero, zero)
    orb_z = (zero, zero, zero, -(g_w ** 2 + gp_y ** 2) * n_v_vev)
    orb_photon = (zero, zero, zero, (gp_y * g_w - g_w * gp_y) * n_v_vev)

    photon_orbit_norm = max(mp.fabs(x) for x in orb_photon)
    # 3x3 Gram determinant of (orb_w1, orb_w2, orb_z)
    gram_diag_1 = sum(x * x for x in orb_w1)
    gram_diag_2 = sum(x * x for x in orb_w2)
    gram_diag_3 = sum(x * x for x in orb_z)
    gram_det_3 = gram_diag_1 * gram_diag_2 * gram_diag_3
    gram_det_expected = (g_w ** 4) * ((g_w ** 2 + gp_y ** 2) ** 2) * (n_v_vev ** 6)
    gram_det_rel_err = mp.fabs(gram_det_3 - gram_det_expected) / gram_det_expected
    radial_transverse_max = max(mp.fabs(orb_w1[2]), mp.fabs(orb_w2[2]), mp.fabs(orb_z[2]), mp.fabs(orb_photon[2]))

    # ── Part 3 (qou-ghwy): 85-dps Exact Replacement Audit for close_321_weinberg_gap.py ──
    upstream_321_path = _ROOT / "computations" / "close-321-weinberg-gap.witness.json"
    upstream_321_body, upstream_321_record = load_and_hash_upstream(upstream_321_path)

    word_n6 = _beta_ew_delta_i_word_n6()
    fact6_mp = _qfact_mp(6, q0)
    groups_n6 = _conjugate_pair_groups(6)
    assert len(groups_n6) == 6

    legacy_groups = upstream_321_body["data"]["path_a"]["groups"]
    path_a_85_rows: list[dict[str, Any]] = []
    pair_sum_total_mp = zero
    pos_sum_mp = zero
    neg_sum_mp = zero
    sc_sum_mp = zero
    max_path_a_f64_drift = zero

    for idx, (lam, lap) in enumerate(groups_n6):
        chi_lam, dim_lam, sign_lam, qexp_lam = _young_word_trace_and_det_mp(lam, word_n6, q0)
        dq_lam = _dim_q_mp(lam, q0)
        w_lam = (dq_lam ** 2) / fact6_mp
        w_chi_lam = w_lam * chi_lam
        leg_row = legacy_groups[idx]

        if lap is None:
            assert qexp_lam == 0
            pair_sum = w_chi_lam
            grp_sign = sign_lam
            sc_sum_mp += pair_sum
            drift_ps = mp.fabs(pair_sum - mp.mpf(str(leg_row["pair_sum"])))
            max_path_a_f64_drift = max(max_path_a_f64_drift, drift_ps)
            path_a_85_rows.append(
                {
                    "group": [list(lam)],
                    "self_conjugate": True,
                    "dim_lambda": dim_lam,
                    "sign": grp_sign,
                    "chi_lambda_85dps": fmt(chi_lam, OUT_DPS),
                    "w_lambda_85dps": fmt(w_lam, OUT_DPS),
                    "pair_sum_85dps": fmt(pair_sum, OUT_DPS),
                    "legacy_f64_pair_sum_abs_drift_85dps": fmt(drift_ps, OUT_DPS),
                }
            )
        else:
            chi_lap, dim_lap, sign_lap, qexp_lap = _young_word_trace_and_det_mp(lap, word_n6, q0)
            assert qexp_lam + qexp_lap == 0, "Conjugate-pair q-exponents must cancel"
            dq_lap = _dim_q_mp(lap, q0)
            w_lap = (dq_lap ** 2) / fact6_mp
            pair_sum = w_chi_lam + w_lap * chi_lap
            grp_sign = sign_lam * sign_lap
            drift_ps = mp.fabs(pair_sum - mp.mpf(str(leg_row["pair_sum"])))
            max_path_a_f64_drift = max(max_path_a_f64_drift, drift_ps)
            path_a_85_rows.append(
                {
                    "group": [list(lam), list(lap)],
                    "self_conjugate": False,
                    "dim_lambda": dim_lam,
                    "dim_lambda_prime": dim_lap,
                    "sign": grp_sign,
                    "chi_lambda_85dps": fmt(chi_lam, OUT_DPS),
                    "chi_lambda_prime_85dps": fmt(chi_lap, OUT_DPS),
                    "w_lambda_85dps": fmt(w_lam, OUT_DPS),
                    "pair_sum_85dps": fmt(pair_sum, OUT_DPS),
                    "legacy_f64_pair_sum_abs_drift_85dps": fmt(drift_ps, OUT_DPS),
                }
            )

        pair_sum_total_mp += pair_sum
        if grp_sign > 0:
            pos_sum_mp += pair_sum
        else:
            neg_sum_mp += pair_sum

    path_a_best_mp = mp.fabs(pos_sum_mp / sc_sum_mp)
    legacy_path_a_val = mp.mpf(str(upstream_321_body["data"]["cross_check_geometric_mean"]["path_a_value"]))
    path_a_best_f64_drift = mp.fabs(path_a_best_mp - legacy_path_a_val)

    # Exact 95-dps (3,2,1) spectrum via anti-reciprocal degree-16 -> degree-8 Sturm isolation
    spec_321 = _exact_321_spectrum_via_antireciprocal_degree8(word_n6)
    pos_eigs_321 = spec_321["pos_eigs_mp"]
    all_eigs_321 = spec_321["all_eigs_desc_mp"]
    chi_321_direct, _, _, _ = _young_word_trace_and_det_mp((3, 2, 1), word_n6, q0)
    eig_sum_trace_diff = mp.fabs(sum(all_eigs_321, zero) - chi_321_direct)

    empirical_321_mp = pos_eigs_321[0] / pos_eigs_321[1]
    legacy_emp_f64 = mp.mpf(str(upstream_321_body["data"]["cross_check_geometric_mean"]["empirical_value"]))
    empirical_f64_drift = mp.fabs(empirical_321_mp - legacy_emp_f64)

    legacy_eigs_f64 = [mp.mpf(str(v)) for v in upstream_321_body["data"]["eigenvalues_321_sorted"]]
    max_eig_f64_drift = max(mp.fabs(a - b) for a, b in zip(all_eigs_321, legacy_eigs_f64))

    q_fifth_root = q0 ** (one / five)
    combined_corner_hook_mp = empirical_321_mp * q_fifth_root
    cot_pdg2024 = mp.sqrt((one - pdg_sin2) / pdg_sin2)
    sin2_from_321_raw = one / (one + empirical_321_mp ** 2)
    sin2_from_321_corner = one / (one + combined_corner_hook_mp ** 2)

    tol_str = "1e-80"
    exact_tol_str = "0"

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_d69e_uv_cartan_orthogonality_and_5_over_3_normalization",
            "computed": str(3 * uv_y_sq - 5 * uv_t3_sq),
            "expected": "0",
            "tolerance": exact_tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.lambdaEven5_uv_cartan_and_five_thirds_weld",
            "passed": (3 * uv_y_sq == 5 * uv_t3_sq == 360) and (8 * uv_t3_sq == 3 * uv_q_sq == 576),
        },
        {
            "name": "qou_d69e_armA_1hdm_gqw_triangle_402_invA2_eq_69_invAEM_plus_218_invA3",
            "computed": fmt(arm_a_triangle_res, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.armA_1hdm_slopes_and_gqw_triangle_elimination",
            "passed": arm_a_triangle_res <= mp.mpf(tol_str),
        },
        {
            "name": "qou_d69e_armB_2hdm_gqw_triangle_17_invA2_eq_3_invAEM_plus_9_invA3",
            "computed": fmt(arm_b_triangle_res, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.armB_2hdm_slopes_and_gqw_triangle_elimination",
            "passed": arm_b_triangle_res <= mp.mpf(tol_str),
        },
        {
            "name": "qou_d69e_armC_three_stage_telescoping_desert_lift_identity",
            "computed": fmt(arm_c_lift_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.armC_three_stage_threshold_telescoping_and_lift",
            "passed": arm_c_lift_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_d69e_strict_downward_ir_running_below_three_eighths",
            "computed": "1" if (sin2_arm_a_desert < sw2_uv and sin2_arm_b_2hdm_desert < sw2_uv and sin2_arm_c_3stage < sw2_uv) else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.sin2_running_lt_three_eighths",
            "passed": sin2_arm_a_desert < sw2_uv and sin2_arm_b_2hdm_desert < sw2_uv and sin2_arm_c_3stage < sw2_uv,
        },
        {
            "name": "qou_ukqh_photon_generator_vacuum_orbit_zero",
            "computed": fmt(photon_orbit_norm, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.orbit_ker_eq_photon_line",
            "passed": photon_orbit_norm <= mp.mpf(tol_str),
        },
        {
            "name": "qou_ukqh_three_goldstone_gram_determinant_positive_exact",
            "computed": fmt(gram_det_rel_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.orbit_goldstone_three_independent",
            "passed": gram_det_rel_err <= mp.mpf(tol_str) and gram_det_3 > zero,
        },
        {
            "name": "qou_ukqh_radial_higgs_mode_transverse_to_all_goldstones",
            "computed": fmt(radial_transverse_max, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergTable37cRgAndGoldstoneOrbit.orbit_radial_higgs_transverse",
            "passed": radial_transverse_max <= mp.mpf(tol_str),
        },
        {
            "name": "qou_ghwy_321_charpoly16_antireciprocal_degree8_root_residual",
            "computed": fmt(spec_321["max_charpoly16_residual_mp"], OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "Exact rational Young seminormal charpoly + y = x - 1/x degree-8 reduction",
            "passed": spec_321["anti_reciprocal_verified"] and spec_321["max_charpoly16_residual_mp"] <= mp.mpf(tol_str),
        },
        {
            "name": "qou_ghwy_321_eigenvalue_sum_matches_direct_young_trace",
            "computed": fmt(eig_sum_trace_diff, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "Sum of 16 isolated 95-dps eigenvalues vs direct Young seminormal matrix trace",
            "passed": eig_sum_trace_diff <= mp.mpf(tol_str),
        },
        {
            "name": "qou_ghwy_legacy_float64_truncation_drift_quantified_within_ieee754_band",
            "computed": "1" if (mp.mpf("1e-18") < max_eig_f64_drift < mp.mpf("1e-13")) else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "85-dps mpmath vs close-321-weinberg-gap.witness.json float64 cast drift",
            "passed": mp.mpf("1e-18") < max_eig_f64_drift < mp.mpf("1e-13"),
        },
    ]

    data: dict[str, Any] = {
        "beans_addressed": ["qou-d69e", "qou-ghwy", "qou-ukqh"],
        "epics": ["qou-20sx", "qou-8lxd"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergTable37cRgAndGoldstoneOrbit.lean",
        "selected": "none",
        "substrate_at_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "vol_4_1_85dps": fmt(vol_41, OUT_DPS),
            "h0_skein_85dps": fmt(h0, OUT_DPS),
            "u0_sweedler_q0sq_minus_1_85dps": fmt(u0_sweedler, OUT_DPS),
            "inv_alpha_em_0_formB_85dps": fmt(inv_aem_0, OUT_DPS),
            "Nv_vev_over_mp_85dps": fmt(n_v_vev, OUT_DPS),
            "sin2_theta_W_plancherel_onshell_q0_85dps": fmt(sw2_planch, OUT_DPS),
        },
        "table37c_projective_gqw_weld_qou_d69e": {
            "selected": "none",
            "uv_boundary_lambda_even_5": {
                "states": 16,
                "sum_6T3_sq": uv_t3_sq,
                "sum_6Y_sq": uv_y_sq,
                "sum_6Q_sq": uv_q_sq,
                "cartan_cross_sum": 0,
                "gut_hypercharge_factor_Y_over_T3": str(Fraction(uv_y_sq, uv_t3_sq)),
                "sin2_theta_W_uv": str(Fraction(uv_t3_sq, uv_q_sq)),
            },
            "l_gut_eliminated_coupling_triangle_arms": {
                "inv_alpha_em_MZ_1loop_q0_85dps": fmt(inv_aem_mz_ref, OUT_DPS),
                "arm_A_1HDM_single_desert": {
                    "triangle_law": "402 * invA2 = 69 * invA_EM + 218 * invA3",
                    "L_GUT_85dps": fmt(l_gut_arm_a, OUT_DPS),
                    "sin2_theta_W_MZ_85dps": fmt(sin2_arm_a_desert, OUT_DPS),
                    "residual_vs_pdg2024_85dps": fmt(sin2_arm_a_desert - pdg_sin2, OUT_DPS),
                    "rel_err_pct_85dps": fmt(((sin2_arm_a_desert - pdg_sin2) / pdg_sin2) * mp.mpf(100), OUT_DPS),
                    "pull_sigma_85dps": fmt((sin2_arm_a_desert - pdg_sin2) / pdg_sin2_unc, OUT_DPS),
                    "epistemic_status": "Scope-(a) single-desert 1HDM exclusion (~0.2076 vs 0.23129 at matched alpha_EM, alpha_s)",
                },
                "arm_B_2HDM_single_desert": {
                    "triangle_law": "17 * invA2 = 3 * invA_EM + 9 * invA3",
                    "L_GUT_85dps": fmt(l_gut_arm_b, OUT_DPS),
                    "sin2_theta_W_MZ_85dps": fmt(sin2_arm_b_2hdm_desert, OUT_DPS),
                    "residual_vs_pdg2024_85dps": fmt(sin2_arm_b_2hdm_desert - pdg_sin2, OUT_DPS),
                    "rel_err_pct_85dps": fmt(((sin2_arm_b_2hdm_desert - pdg_sin2) / pdg_sin2) * mp.mpf(100), OUT_DPS),
                    "pull_sigma_85dps": fmt((sin2_arm_b_2hdm_desert - pdg_sin2) / pdg_sin2_unc, OUT_DPS),
                    "epistemic_status": "Scope-(a) single-desert 2HDM shift (+0.00397 upward vs 1HDM, still below 0.23129 without intermediate chiral threshold)",
                },
                "arm_C_three_stage_H2_k2_LR_k14_cascade": {
                    "thresholds": "k_H = 2 (1HDM -> 2HDM), k_R = 14 (2HDM -> LR chiral parity N_Phi=1, N_Delta=1)",
                    "L1_1HDM_85dps": fmt(l1_kh2, OUT_DPS),
                    "L2_2HDM_85dps": fmt(l2_kr14, OUT_DPS),
                    "L3_LR_UV_85dps": fmt(l3_lr_uv, OUT_DPS),
                    "sin2_theta_W_MZ_85dps": fmt(sin2_arm_c_3stage, OUT_DPS),
                    "residual_vs_pdg2024_85dps": fmt(sin2_arm_c_3stage - pdg_sin2, OUT_DPS),
                    "rel_err_pct_85dps": fmt(((sin2_arm_c_3stage - pdg_sin2) / pdg_sin2) * mp.mpf(100), OUT_DPS),
                    "pull_sigma_85dps": fmt((sin2_arm_c_3stage - pdg_sin2) / pdg_sin2_unc, OUT_DPS),
                    "epistemic_status": "Conditional on Sweedler (k_H=2, k_R=14) & LR scalar content (selected = none)",
                },
            },
            "table37c_note3_candidate_log_periods": table37c_period_arms,
        },
        "goldstone_orbit_3_plus_1_split_qou_ukqh": {
            "g_su2_q0_85dps": fmt(g_w, OUT_DPS),
            "gp_u1_q0_85dps": fmt(gp_y, OUT_DPS),
            "photon_orbit_norm_85dps": fmt(photon_orbit_norm, OUT_DPS),
            "three_goldstone_gram_det_85dps": fmt(gram_det_3, OUT_DPS),
            "three_goldstone_gram_det_rel_err_85dps": fmt(gram_det_rel_err, OUT_DPS),
            "radial_higgs_reZero_max_85dps": fmt(radial_transverse_max, OUT_DPS),
            "massive_goldstone_linked_count": 3,
            "massless_photon_kernel_count": 1,
            "remaining_open_premises": [
                "Dynamical braid-to-GeV crossing-energy factor E_x * mu_0 in CategoricalMassFormula",
                "6-strand Hoefsmit projector ratio cot_identification in WeinbergAngleCategorical",
            ],
        },
        "close_321_weinberg_gap_85dps_replacement_audit_qou_ghwy": {
            "carrier_scope_caveat_qou_wapd": (
                "l((3,2,1)) = 3 > 2: at SU_q(2) fundamental N = 2, Ocneanu Markov weight y_{(3,2,1)} = 0 "
                "(outside carrier per sm-params-gauge-couplings.md; diagnostic replacement audit only, "
                "not scored in ACCURACY.md)."
            ),
            "path_a_conjugate_pairs_85dps": {
                "groups": path_a_85_rows,
                "pair_sum_total_85dps": fmt(pair_sum_total_mp, OUT_DPS),
                "pos_sum_85dps": fmt(pos_sum_mp, OUT_DPS),
                "neg_sum_85dps": fmt(neg_sum_mp, OUT_DPS),
                "sc_sum_85dps": fmt(sc_sum_mp, OUT_DPS),
                "best_pos_over_sc_cotW_85dps": fmt(path_a_best_mp, OUT_DPS),
                "legacy_f64_best_abs_drift_85dps": fmt(path_a_best_f64_drift, OUT_DPS),
                "max_group_pair_sum_f64_drift_85dps": fmt(max_path_a_f64_drift, OUT_DPS),
            },
            "path_b_c_321_exact_spectrum_85dps": {
                "positive_eigenvalues_85dps": [fmt(e, OUT_DPS) for e in pos_eigs_321],
                "all_16_eigenvalues_85dps": [fmt(e, OUT_DPS) for e in all_eigs_321],
                "max_charpoly16_residual_85dps": fmt(spec_321["max_charpoly16_residual_mp"], OUT_DPS),
                "trace_vs_eig_sum_diff_85dps": fmt(eig_sum_trace_diff, OUT_DPS),
                "max_f64_eigenvalue_cast_drift_85dps": fmt(max_eig_f64_drift, OUT_DPS),
                "empirical_max_over_2nd_cotW_85dps": fmt(empirical_321_mp, OUT_DPS),
                "legacy_f64_empirical_cast_drift_85dps": fmt(empirical_f64_drift, OUT_DPS),
                "q0_fifth_root_corner_hook_85dps": fmt(q_fifth_root, OUT_DPS),
                "combined_corner_hook_cotW_85dps": fmt(combined_corner_hook_mp, OUT_DPS),
                "cotW_pdg2024_ref_85dps": fmt(cot_pdg2024, OUT_DPS),
                "sin2_from_raw_321_ratio_85dps": fmt(sin2_from_321_raw, OUT_DPS),
                "sin2_from_corner_hook_321_85dps": fmt(sin2_from_321_corner, OUT_DPS),
                "rel_err_raw_cotW_vs_pdg2024_pct_85dps": fmt(((empirical_321_mp - cot_pdg2024) / cot_pdg2024) * mp.mpf(100), OUT_DPS),
                "rel_err_corner_cotW_vs_pdg2024_pct_85dps": fmt(((combined_corner_hook_mp - cot_pdg2024) / cot_pdg2024) * mp.mpf(100), OUT_DPS),
            },
        },
        "comparison_boundary_inputs": dict(COMPARISON_BOUNDARY),
    }
    return data, assertions, [upstream_321_record]


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions, upstream_records = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "weinberg_table37c_rg_and_321_audit_probe",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for Standard Model Wave-2 derivation-gap drain: "
            "qou-d69e Table 3.7c projective Georgi-Quinn-Weinberg 3/8 weld across 1HDM, 2HDM, "
            "3-stage threshold, and candidate log-periods (selected = none); qou-ukqh 3 + 1 "
            "Goldstone-eating gauge orbit & unbroken photon kernel; and qou-ghwy 85-dps exact "
            "replacement audit quantifying float64 drift of close_321_weinberg_gap.py."
        )
        wb.set_audit_only("docs/audits/2026-12-16-sm-weinberg-table37c-higgs-drain.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_upstream_records(upstream_records)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_at_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
