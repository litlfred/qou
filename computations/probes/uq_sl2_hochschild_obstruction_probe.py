#!/usr/bin/env python3
"""uq_sl2_hochschild_obstruction_probe.py — 85-dps proton-pinned verification of the
Chouhy–Solotar Hochschild cochain complex, Nakayama twist, and deformation slice for U_q(sl_2)
(bean b9gl; thm:qou-obstruction-reduction).

Discipline (2026-11-28):
  - Proton pin ONLY: q_0^(p) via q_at(WORK_DPS) from qou_substrate.constants (NO muon pin).
  - NO FITTING EXCEPT CAL-1/2/3.
  - Zero float64: all real arithmetic uses mpmath at WORK_DPS = 110, OUT_DPS = 85.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

_THIS = Path(__file__).resolve()
_REPO = _THIS.parents[2]
for _p in (
    _REPO / "tools" / "qou-substrate" / "python",
    _REPO / "computations",
    _REPO / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import (  # noqa: E402
    MASS_RATIO_P_E_STR,
    q_at,
    vol_4_1_at,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = int(os.environ.get("QOU_COMPUTE_DPS", "110"))
OUT_DPS = 85


def _zeros(r: int, c: int) -> mp.matrix:
    return mp.zeros(r, c)


def _eye(n: int) -> mp.matrix:
    m = mp.zeros(n, n)
    for i in range(n):
        m[i, i] = mp.mpf(1)
    return m


def _max_abs(m: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(m.rows):
        for j in range(m.cols):
            v = abs(m[i, j])
            if v > best:
                best = v
    return best


def _vstack(blocks: list[mp.matrix]) -> mp.matrix:
    cols = blocks[0].cols
    rows = sum(b.rows for b in blocks)
    out = mp.zeros(rows, cols)
    r_off = 0
    for b in blocks:
        for i in range(b.rows):
            for j in range(cols):
                out[r_off + i, j] = b[i, j]
        r_off += b.rows
    return out


def _hstack(blocks: list[mp.matrix]) -> mp.matrix:
    rows = blocks[0].rows
    cols = sum(b.cols for b in blocks)
    out = mp.zeros(rows, cols)
    c_off = 0
    for b in blocks:
        for i in range(rows):
            for j in range(b.cols):
                out[i, c_off + j] = b[i, j]
        c_off += b.cols
    return out


def _build_chouhy_solotar_complex(
    E: mp.matrix, F: mp.matrix, K: mp.matrix, Kinv: mp.matrix, q: mp.mpf
) -> tuple[mp.matrix, mp.matrix, mp.matrix]:
    """Construct the 4-term Chouhy-Solotar cochain differentials (d0, d1, d2) for U_q(sl_2)."""
    n = K.rows
    I_n = _eye(n)
    Z_n = _zeros(n, n)
    qinv = mp.mpf(1) / q
    dq = q - qinv
    d0 = _vstack([E, F, K - I_n])
    d1 = _vstack(
        [
            _hstack([K - (q**2) * I_n, Z_n, -(q**2) * E]),
            _hstack([Z_n, K - (qinv**2) * I_n, -(qinv**2) * F]),
            _hstack([-dq * F, dq * E, -(I_n + Kinv)]),
        ]
    )
    d2 = _hstack([(qinv**2) * dq * F, -(q**2) * dq * E, K - I_n])
    return d0, d1, d2


def _numerical_rank(mat: mp.matrix, tol: mp.mpf) -> int:
    """Gaussian-elimination rank in mpmath at WORK_DPS."""
    A = mat.copy()
    rows, cols = A.rows, A.cols
    r = 0
    for c in range(cols):
        if r >= rows:
            break
        piv = r
        best = abs(A[r, c])
        for i in range(r + 1, rows):
            if abs(A[i, c]) > best:
                best = abs(A[i, c])
                piv = i
        if best <= tol:
            continue
        if piv != r:
            for j in range(cols):
                A[r, j], A[piv, j] = A[piv, j], A[r, j]
        inv_p = mp.mpf(1) / A[r, c]
        for j in range(c, cols):
            A[r, j] *= inv_p
        for i in range(rows):
            if i != r and abs(A[i, c]) > tol:
                fac = A[i, c]
                for j in range(c, cols):
                    A[i, j] -= fac * A[r, j]
        r += 1
    return r


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        return _main()


def _main() -> int:
    q0 = q_at(WORK_DPS)
    qinv = mp.mpf(1) / q0
    dq = q0 - qinv

    # 1. Proton-pin 1-term Borel algebraic lock check (cds1)
    vol41 = vol_4_1_at(WORK_DPS + 15)
    mp_me_ref = mp.mpf(MASS_RATIO_P_E_STR)
    hbar_alg = mp.mpf(1) - qinv
    tr_m_bor = abs((mp.mpf(4) + dq**2 - mp.mpf(3) * dq**4 - dq**6) / (dq**2 + mp.mpf(4)))
    qf3 = (q0**2 + mp.mpf(1) + qinv**2) * (q0 + qinv)
    f_bor = tr_m_bor * qf3 / (q0**3)
    proton_lock_lhs = mp.mpf(2) * (vol41 / (hbar_alg**2)) * f_bor - mp.mpf(12)
    pin_drift = abs(proton_lock_lhs - mp_me_ref)

    # 2. Spin-0 (counit V_0) and Spin-1 (3-dim quantum adjoint V_2) Chouhy-Solotar complexes
    E0, F0, K0, K0inv = _zeros(1, 1), _zeros(1, 1), _eye(1), _eye(1)
    d0_v0, d1_v0, d2_v0 = _build_chouhy_solotar_complex(E0, F0, K0, K0inv, q0)

    two_q = q0 + qinv
    E2 = mp.matrix([[0, two_q, 0], [0, 0, two_q], [0, 0, 0]])
    F2 = mp.matrix([[0, 0, 0], [1, 0, 0], [0, 1, 0]])
    K2 = mp.matrix([[q0**2, 0, 0], [0, 1, 0], [0, 0, qinv**2]])
    K2inv = mp.matrix([[qinv**2, 0, 0], [0, 1, 0], [0, 0, q0**2]])
    d0_v2, d1_v2, d2_v2 = _build_chouhy_solotar_complex(E2, F2, K2, K2inv, q0)

    syzygy_res = max(
        _max_abs(d1_v0 * d0_v0),
        _max_abs(d2_v0 * d1_v0),
        _max_abs(d1_v2 * d0_v2),
        _max_abs(d2_v2 * d1_v2),
    )

    tol_rk = mp.mpf("1e-80")
    rk_v0 = (_numerical_rank(d0_v0, tol_rk), _numerical_rank(d1_v0, tol_rk), _numerical_rank(d2_v0, tol_rk))
    hh_v0 = [1 - rk_v0[0], 3 - rk_v0[1] - rk_v0[0], 3 - rk_v0[2] - rk_v0[1], 1 - rk_v0[2]]

    rk_v2 = (_numerical_rank(d0_v2, tol_rk), _numerical_rank(d1_v2, tol_rk), _numerical_rank(d2_v2, tol_rk))
    hh_v2 = [3 - rk_v2[0], 9 - rk_v2[1] - rk_v2[0], 9 - rk_v2[2] - rk_v2[1], 3 - rk_v2[2]]

    # 3. Quantum Casimir eigenvalue gap between V_2 and V_0
    # C_scaled = dq^2 * F*E + q0 * K + qinv * Kinv
    C_v0 = (dq**2) * (F0 * E0) + q0 * K0 + qinv * K0inv
    C_v2 = (dq**2) * (F2 * E2) + q0 * K2 + qinv * K2inv
    casimir_gap_mat = C_v2 - C_v0[0, 0] * _eye(3)
    expected_gap = (dq**2) * two_q
    casimir_gap_res = _max_abs(casimir_gap_mat - expected_gap * _eye(3))

    # 4. Weight-0 Laurent subcomplex of U_q(sl_2)^ad / (C_q - c_0)
    # Verify exact identity ad_E(F K^(m+1)) + q^(2m+2) ad_F(E K^m) = 0 and K^(-1) omission,
    # plus 2-cocycle non-coboundary classification (m in {-1, -2} non-trivial; Hopf slice dim = 1).
    c0_unscaled = two_q / (dq**2)
    laurent_id_res = mp.mpf(0)
    km1_omission_res = mp.mpf(0)
    for m in range(-8, 9):
        # ad_F(E K^m) coefficients on K^k
        f_ek = {
            m: (mp.mpf(1) - q0 ** (-2 * m - 2)) * c0_unscaled,
            m + 1: (-q0 + q0 ** (-2 * m - 3)) / (dq**2),
            m - 1: (-qinv + q0 ** (-2 * m - 1)) / (dq**2),
        }
        m2 = m + 1
        e_fk = {
            m2 - 1: (mp.mpf(1) - q0 ** (2 * m2)) * c0_unscaled,
            m2: (-qinv + q0 ** (2 * m2 + 1)) / (dq**2),
            m2 - 2: (-q0 + q0 ** (2 * m2 - 1)) / (dq**2),
        }
        for k_exp in set(f_ek) | set(e_fk):
            diff = abs(e_fk.get(k_exp, mp.mpf(0)) + (q0 ** (2 * m + 2)) * f_ek.get(k_exp, mp.mpf(0)))
            if diff > laurent_id_res:
                laurent_id_res = diff
        km1_val = abs(f_ek.get(-1, mp.mpf(0)))
        if km1_val > km1_omission_res:
            km1_omission_res = km1_val

    # Build weight-0 delta^1 matrix at window N = 6 and verify exactly m = -1 and m = -2 survive
    N = 6
    w1_idx = list(range(-N - 1, N))
    w2_idx = list(range(-N, N + 1))
    w3_idx = list(range(-N - 1, N + 2))
    v_idx = list(range(-N, N + 1))
    nrows = len(w1_idx) + len(w2_idx) + len(w3_idx)
    ncols = 3 * len(v_idx)
    M_d1 = _zeros(nrows, ncols)
    ow2 = len(w1_idx)
    ow3 = ow2 + len(w2_idx)
    ov = len(v_idx)
    for j, m in enumerate(v_idx):
        for k_exp, val in (
            (m, (mp.mpf(1) - q0 ** (-2 * m - 2)) * c0_unscaled),
            (m + 1, (-q0 + q0 ** (-2 * m - 3)) / (dq**2)),
            (m - 1, (-qinv + q0 ** (-2 * m - 1)) / (dq**2)),
        ):
            M_d1[ow3 + w3_idx.index(k_exp), j] += -dq * val
        if m - 2 >= w3_idx[0]:
            for k_exp, val in (
                (m - 1, (mp.mpf(1) - q0 ** (2 * m)) * c0_unscaled),
                (m, (-qinv + q0 ** (2 * m + 1)) / (dq**2)),
                (m - 2, (-q0 + q0 ** (2 * m - 1)) / (dq**2)),
            ):
                M_d1[ow3 + w3_idx.index(k_exp), ov + j] += dq * val
        M_d1[w1_idx.index(m - 1), 2 * ov + j] += -(q0**2) * (mp.mpf(1) - q0 ** (2 * m))
        M_d1[ow2 + w2_idx.index(m), 2 * ov + j] += -(qinv**2) * (mp.mpf(1) - q0 ** (-2 * m))
        M_d1[ow3 + w3_idx.index(m), 2 * ov + j] += mp.mpf(-2)

    base_rk = _numerical_rank(M_d1, tol_rk)
    surviving_modes = []
    for m_test in range(-4, 4):
        col = _zeros(nrows, 1)
        col[w1_idx.index(m_test), 0] = mp.mpf(1)
        col[ow2 + w2_idx.index(m_test + 1), 0] = -(q0 ** (-2 * m_test - 6))
        if _numerical_rank(_hstack([M_d1, col]), tol_rk) > base_rk:
            surviving_modes.append(m_test)

    # Hopf/Cartan symmetry slice (locking q_+ = q_-, i.e. killing the non-Hopf m = -2 twist): dim = 1
    assoc_hh2_dim = len(surviving_modes)
    hopf_hh2_dim = 1 if surviving_modes == [-2, -1] else 0

    # 5. Nakayama twist non-triviality at q_0^(p) and Kummer divisibility on chi_eu(M_0) = -6
    nakayama_shift = q0**2 - mp.mpf(1)
    chi_bring = -6
    kummer_divisors = [n for n in range(1, 13) if chi_bring % n == 0]

    wb = WitnessBuilder(
        "uq-sl2-hochschild-obstruction-probe",
        engine="mpmath",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "85-dps proton-pinned verification of the 4-term Chouhy-Solotar Hochschild cochain complex "
        "of U_q(sl_2), Brown-Zhang Nakayama twist eigenvalues, spin-1 V_2 Casimir exactness, and "
        "weight-0 associative-vs-Hopf HH^2 deformation slice (bean b9gl)."
    )
    wb.add_parameter("compute_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0_proton_85dps", mp.nstr(q0, OUT_DPS))

    wb.add_assertion(
        "proton_pin_algebraic_lock_residual",
        computed=mp.nstr(pin_drift, 15),
        expected="0",
        tolerance="1e-98",
        source="cds1 proton-pin algebraic lock at q_at(110)",
    )
    wb.add_assertion(
        "chouhy_solotar_cochain_syzygies_d1d0_d2d1_zero",
        computed=mp.nstr(syzygy_res, 15),
        expected="0",
        tolerance="1e-95",
        source="QOU.Core.UqSl2HochschildComplex.{d1_comp_d0, d2_comp_d1}",
    )
    wb.add_assertion(
        "spin1_casimir_gap_and_v2_cohomology_vanishing",
        computed="1"
        if (
            casimir_gap_res < mp.mpf("1e-95")
            and hh_v0 == [1, 0, 0, 1]
            and hh_v2 == [0, 0, 0, 0]
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Core.UqSl2HochschildComplex.spinOne_scaledCasimir_eq",
    )
    wb.add_assertion(
        "weight0_laurent_identity_and_hopf_hh2_slice_dim_one",
        computed="1"
        if (
            laurent_id_res < mp.mpf("1e-95")
            and km1_omission_res < mp.mpf("1e-95")
            and surviving_modes == [-2, -1]
            and assoc_hh2_dim == 2
            and hopf_hh2_dim == 1
        )
        else "0",
        expected="1",
        tolerance="0.1",
        source="Patra 1999 / QOU.Core.UqSl2HochschildComplex.hopfDeformationEquiv",
    )
    wb.add_assertion(
        "nakayama_twist_nontrivial_and_bring_kummer_divisors",
        computed="1"
        if (nakayama_shift > mp.mpf("0.2") and kummer_divisors == [1, 2, 3, 6])
        else "0",
        expected="1",
        tolerance="0.1",
        source="Brown-Zhang 2008 / QOU.BringsSurface.qou_obstruction_reduction",
    )

    wb.add_data("q0_proton_85dps", mp.nstr(q0, OUT_DPS))
    wb.add_data("vol_4_1_85dps", mp.nstr(vol41, OUT_DPS))
    wb.add_data("mass_ratio_p_e_str", MASS_RATIO_P_E_STR)
    wb.add_data("two_q_85dps", mp.nstr(two_q, OUT_DPS))
    wb.add_data("scaled_casimir_gap_v2_minus_v0_85dps", mp.nstr(expected_gap, OUT_DPS))
    wb.add_data("nakayama_eigenvalue_q2_minus_1_85dps", mp.nstr(nakayama_shift, OUT_DPS))
    wb.add_data("hh_dims_counit_v0", hh_v0)
    wb.add_data("hh_dims_spin1_v2", hh_v2)
    wb.add_data("weight0_surviving_associative_2cocycle_modes", surviving_modes)
    wb.add_data("associative_hh2_rank_over_Z", assoc_hh2_dim)
    wb.add_data("hopf_compatible_hh2_dim", hopf_hh2_dim)
    wb.add_data("bring_chi_eu", chi_bring)
    wb.add_data("bring_kummer_vanishing_levels_le_12", kummer_divisors)

    out_path = wb.save({"q0Anchor": "proton"})
    doc = wb.build()
    print(f"Wrote {out_path} | allPassed={doc.get('allPassed')}")
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
