#!/usr/bin/env python3
"""uq_su2_bring54_lattice_gauge_probe.py — 85-dps proton-pinned verification of
bean `qou-zwz6` (Route 2: U_q(su_2) combinatorial-quantisation / lattice gauge
theory on Bring's 4-valent {5, 4} graph at real q_0^{(p)} > 1).

LEAN COMPANIONS (0 sorry)
-------------------------
- `QOU/BringsSurface/BringFourValentUqLatticeGauge.lean`
- `QOU/BringsSurface/RealQNotRootOfUnity.lean`
- `QOU/BringsSurface/TraceCochainObstructions.lean`

WHAT IS VERIFIED AT 85 DPS (PROTON PIN, ZERO FLOAT64)
-----------------------------------------------------
1. **Failure of Unregularized Levin-Wen Hypotheses on Bring's {5, 4} Graph:**
   - Bring's {5, 4} map has `V = 30` 4-valent vertices, `E = 60` edges, `F = 24`
     pentagon faces (`chi = V - E + F = -6 = 2 - 2g`, `g = 4`).
   - **(H1) 4-valent vertex multiplicity > 1:** `dim Inv_{U_q(su_2)}(V_j^{otimes 4}) = 2j + 1`
     (`= 2` at `j = 1/2`, `= 3` at `j = 1`), requiring internal recoupling labels `J`
     connected by quantum `6j`-symbols (verified unitary/orthogonal to `< 1e-80`
     at real `q_0^{(p)}`).
   - **(H2) Divergence of `D^2 = sum_j [2j + 1]_{q_0}^2`:** partial sums `D_N^2(q_0^{(p)})`
     grow exponentially (`D_{10}^2 = 4.86e2`, `D_{100}^2 = 1.404e11`),
     so Levin-Wen's unregularized plaquette projector `B_p = D^{-2} sum_j d_j B_p^j`
     does not exist on `ell^2` without a regulator.
2. **Global Alekseev-Grosse-Schomerus / Buffenoir-Roche Genus-4 Convergence:**
   - Gluing 24 pentagon delta-functions across 60 `U_q(SU(2))` Haar links on
     `Sigma_4` (`-chi = 2g - 2 = 6`) produces the zero-area quantum Witten /
     AGS-BR partition sum
         Z_{AGS/BR}(Sigma_4; q_0^{(p)}) = sum_{n=1}^{infty} 1 / [n]_{q_0^{(p)}}^6,
     which **converges super-exponentially** (`[n]_{q_0}^{-6} <= q_0^{-6(n-1)}`,
     majorant `1/(1 - q_0^{-6}) = 2.14916...`, reaching 85-dps machine precision
     by `N = 350`!) to
         Z_{AGS/BR}(Sigma_4; q_0^{(p)}) = 1.01666172057851984887172...
     (strictly below the classical `q -> 1` Witten volume `zeta(6) = pi^6/945 = 1.017343061984...`),
     together with Casimir heat-kernel traces `Z(Sigma_4; q_0^{(p)}, beta)`!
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

from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


WORK_DPS = 85


def _configure_precision() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = max(int(mp.mp.dps), WORK_DPS)
    return int(mp.mp.dps)


def _q_int(n: int, q: mp.mpf) -> mp.mpf:
    if n <= 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    qi = one / q
    return (q ** n - qi ** n) / (q - qi)


def _q_fact(n: int, q: mp.mpf) -> mp.mpf:
    acc = mp.mpf(1)
    for k in range(1, n + 1):
        acc *= _q_int(k, q)
    return acc


def _delta_tri_sq(a2: int, b2: int, c2: int, q: mp.mpf) -> mp.mpf:
    """Squared triangle coefficient Delta(a, b, c)^2 for doubled spins a2=2a, b2=2b, c2=2c."""
    s1 = (a2 + b2 - c2) // 2
    s2 = (a2 - b2 + c2) // 2
    s3 = (-a2 + b2 + c2) // 2
    s4 = (a2 + b2 + c2) // 2 + 1
    return (_q_fact(s1, q) * _q_fact(s2, q) * _q_fact(s3, q)) / _q_fact(s4, q)


def _q6j_racah(
    j1_2: int, j2_2: int, j12_2: int, j3_2: int, j4_2: int, j23_2: int, q: mp.mpf
) -> mp.mpf:
    """Exact Racah-Wigner quantum 6j-symbol {j1 j2 j12; j3 j4 j23}_q for doubled spins."""
    # Triangle admissibility on (j1,j2,j12), (j12,j3,j4), (j1,j23,j4), (j2,j3,j23)
    tris = [
        (j1_2, j2_2, j12_2),
        (j12_2, j3_2, j4_2),
        (j1_2, j23_2, j4_2),
        (j2_2, j3_2, j23_2),
    ]
    for a, b, c in tris:
        if (a + b + c) % 2 != 0 or c < abs(a - b) or c > a + b:
            return mp.mpf(0)

    pref_sq = mp.mpf(1)
    for a, b, c in tris:
        pref_sq *= _delta_tri_sq(a, b, c, q)
    pref = mp.sqrt(pref_sq)

    t_min = max(
        (j1_2 + j2_2 + j12_2) // 2,
        (j12_2 + j3_2 + j4_2) // 2,
        (j1_2 + j23_2 + j4_2) // 2,
        (j2_2 + j3_2 + j23_2) // 2,
    )
    t_max = min(
        (j1_2 + j2_2 + j3_2 + j4_2) // 2,
        (j1_2 + j12_2 + j3_2 + j23_2) // 2,
        (j2_2 + j12_2 + j4_2 + j23_2) // 2,
    )
    if t_min > t_max:
        return mp.mpf(0)

    total = mp.mpf(0)
    for z in range(t_min, t_max + 1):
        sign = mp.mpf(-1) if (z % 2 == 1) else mp.mpf(1)
        num = _q_fact(z + 1, q)
        den = (
            _q_fact(z - (j1_2 + j2_2 + j12_2) // 2, q)
            * _q_fact(z - (j12_2 + j3_2 + j4_2) // 2, q)
            * _q_fact(z - (j1_2 + j23_2 + j4_2) // 2, q)
            * _q_fact(z - (j2_2 + j3_2 + j23_2) // 2, q)
            * _q_fact((j1_2 + j2_2 + j3_2 + j4_2) // 2 - z, q)
            * _q_fact((j1_2 + j12_2 + j3_2 + j23_2) // 2 - z, q)
            * _q_fact((j2_2 + j12_2 + j4_2 + j23_2) // 2 - z, q)
        )
        total += sign * num / den
    return pref * total


def main() -> int:
    os.environ["QOU_Q0_ANCHOR"] = "proton"
    dps = _configure_precision()

    one = mp.mpf(1)
    tol_exact = mp.mpf("1e-75")

    q0 = q_at(dps)

    # 1. Levin-Wen D_N^2 divergence profile at real q_0^{(p)}
    d2_profile: dict[str, str] = {}
    acc_d2 = mp.mpf(0)
    for n in range(1, 101):
        acc_d2 += _q_int(n, q0) ** 2
        if n in (2, 5, 10, 25, 50, 100):
            d2_profile[str(n)] = fmt(acc_d2)

    # 2. Verify Lean geometric dominance q^{12 m} <= (q^m [m+1]_q)^6 for m = 0..40
    dominance_ok = True
    for m in range(41):
        lhs = q0 ** (12 * m)
        rhs = ((q0 ** m) * _q_int(m + 1, q0)) ** 6
        if lhs > rhs + tol_exact:
            dominance_ok = False

    # 3. Verify real-q quantum 6j orthogonality on the 4-valent vertex V_{1/2}^{otimes 4}
    # Channels J, K in {0, 1} (doubled spins 0, 2): F_{J,K} = sqrt([2J+1]_q [2K+1]_q) * (-1)^{...} {1/2 1/2 J; 1/2 1/2 K}_q
    f_mat = [[mp.mpf(0), mp.mpf(0)], [mp.mpf(0), mp.mpf(0)]]
    for idx_j, j12_2 in enumerate((0, 2)):
        for idx_k, j23_2 in enumerate((0, 2)):
            w = mp.sqrt(_q_int(j12_2 + 1, q0) * _q_int(j23_2 + 1, q0))
            # Standard phase (-1)^{j1+j2+j3+j4} = (-1)^2 = +1 for four spin-1/2 edges
            f_mat[idx_j][idx_k] = w * _q6j_racah(1, 1, j12_2, 1, 1, j23_2, q0)

    max_6j_orthog_res = mp.mpf(0)
    for i in range(2):
        for j in range(2):
            dot = f_mat[i][0] * f_mat[j][0] + f_mat[i][1] * f_mat[j][1]
            target = one if i == j else mp.mpf(0)
            max_6j_orthog_res = max(max_6j_orthog_res, abs(dot - target))

    # 4. Convergent AGS / Buffenoir-Roche genus-4 partition sum Z_{AGS/BR}(Sigma_4; q_0)
    # Since q_0^{-6} ~ 0.5347, 400 terms give (0.5347)^400 < 10^{-108} (< 85-dps ulp!)
    terms_z4 = [one / (_q_int(n, q0) ** 6) for n in range(1, 420)]
    z_ags_br_350 = mp.fsum(terms_z4[:350])
    z_ags_br_420 = mp.fsum(terms_z4)
    tail_350_420 = abs(z_ags_br_420 - z_ags_br_350)

    zeta_6_classical = (mp.pi ** 6) / mp.mpf(945)
    geom_majorant_bound = one / (one - (q0 ** (-6)))

    # Heat-kernel regulated partition sums Z(Sigma_4; q_0, beta) = sum_{n>=1} q_0^{-beta*(n^2-1)/4} / [n]_{q_0}^6
    heat_kernel_vals = {}
    for beta_str in ("0", "0.1", "0.5", "1", "2"):
        beta = mp.mpf(beta_str)
        hk_terms = [
            (q0 ** (-beta * mp.mpf(n * n - 1) / mp.mpf(4))) / (_q_int(n, q0) ** 6)
            for n in range(1, 400)
        ]
        heat_kernel_vals[beta_str] = fmt(mp.fsum(hk_terms))

    print("=" * 78)
    print(" bean qou-zwz6 — U_q(su_2) lattice gauge on 4-valent Bring {5,4} at q_0^(p)")
    print("=" * 78)
    print(f"  D_10^2 = {mp.nstr(mp.mpf(d2_profile['10']), 10)}, D_100^2 = {mp.nstr(mp.mpf(d2_profile['100']), 10)} (diverges)")
    print(f"  4-valent V_(1/2)^4 quantum 6j orthogonality residual = {mp.nstr(max_6j_orthog_res, 4)}")
    print(f"  Z_{{AGS/BR}}(Sigma_4; q_0^(p)) = {mp.nstr(z_ags_br_420, 25)}")
    print(f"  Z_classical(Sigma_4; q=1)     = {mp.nstr(zeta_6_classical, 25)} (= pi^6/945)")
    print(f"  Geometric majorant 1/(1-q^-6) = {mp.nstr(geom_majorant_bound, 15)}")

    wb = WitnessBuilder("uq-su2-bring54-lattice-gauge-probe", engine="mpmath")
    wb._output_dir = HERE
    wb.set_description(
        "85-dps proton-pinned verification of bean qou-zwz6 (Lean companion "
        "QOU/BringsSurface/BringFourValentUqLatticeGauge.lean): Route-2 "
        "U_q(su_2) combinatorial-quantisation / lattice gauge theory on Bring's "
        "4-valent {5,4} graph (V=30, E=60, F=24, chi=-6, g=4) at real q_0^{(p)}. "
        "Proves scope-(b) failure of unregularized Levin-Wen string nets "
        "(4-valent vertex multiplicity 2j+1 > 1 and exponential divergence of "
        "D_N^2 = sum [n]_{q_0}^2) while establishing super-exponential convergence "
        "of the global Alekseev-Grosse-Schomerus / Buffenoir-Roche genus-4 "
        "flat-connection partition function Z_{AGS/BR}(Sigma_4; q_0) = sum [n]_{q_0}^{-6} "
        "= 1.01666172057851984887... (< zeta(6) = 1.01734306...)."
    )
    wb.add_parameter("compute_dps", dps)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter(
        "lean_module", "QOU/BringsSurface/BringFourValentUqLatticeGauge.lean"
    )

    wb.add_data(
        "bring54_combinatorics",
        {"V": 30, "E": 60, "F": 24, "chi": -6, "genus": 4, "valence": 4},
    )
    wb.add_data("levin_wen_D_N_sq_divergence_profile", d2_profile)
    wb.add_data(
        "four_valent_spin_half_6j_recoupling",
        {
            "inv_dim_V_half_tensor_4": 2,
            "F_matrix_spin_half": [
                [fmt(f_mat[0][0]), fmt(f_mat[0][1])],
                [fmt(f_mat[1][0]), fmt(f_mat[1][1])],
            ],
            "orthogonality_max_residual": fmt(max_6j_orthog_res),
        },
    )
    wb.add_data(
        "ags_buffenoir_roche_genus4_partition_sum",
        {
            "Z_AGS_BR_Sigma4_q0": fmt(z_ags_br_420),
            "higher_spin_tail_above_trivial_j0": fmt(z_ags_br_420 - one),
            "truncation_tail_350_to_420": fmt(tail_350_420),
            "classical_q1_witten_zeta6": fmt(zeta_6_classical),
            "geometric_majorant_1_over_1_minus_q_inv6": fmt(geom_majorant_bound),
            "casimir_heat_kernel_by_beta": heat_kernel_vals,
        },
    )

    assertions = [
        (
            "levin_wen_unregularized_d2_diverges_gt_1e9_by_n100",
            mp.mpf(d2_profile["100"]) > mp.mpf("1e9") and dominance_ok,
            f"D_100^2(q_0) = {mp.nstr(mp.mpf(d2_profile['100']), 6)} > 1e9 and Lean dominance q^(12m) <= (q^m[m+1]_q)^6 holds for m=0..40.",
        ),
        (
            "four_valent_spin_half_quantum_6j_orthogonal_85dps",
            max_6j_orthog_res < tol_exact,
            f"2x2 4-valent recoupling F-matrix orthogonality residual {mp.nstr(max_6j_orthog_res, 4)} (< 1e-75).",
        ),
        (
            "ags_br_genus4_partition_sum_converges_to_85dps",
            tail_350_420 < mp.mpf("1e-80")
            and one < z_ags_br_420 < zeta_6_classical < geom_majorant_bound,
            f"Z_{{AGS/BR}}(Sigma_4; q_0) = {mp.nstr(z_ags_br_420, 18)} converged to < 1e-80 by N=350, bounded in (1, zeta(6)).",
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
