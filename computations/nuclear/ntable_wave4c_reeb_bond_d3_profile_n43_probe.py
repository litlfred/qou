#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying N-Table Wave 4C (Closes #15395, trap-fixed N43 Lean formalization ReebBondSpinOrbitD3ProfileN43.lean): (1) Z^3 K_4-centroid mod-8 shell quantization (k=0: 4 sites at 3/8 d_FCC^2; k=1: 12 C_{2v} sites at 11/8 d_FCC^2 with [1,1,2,3] d_FCC^2 core distances; k=2: 12 sites at 19/8 d_FCC^2), N48 FCC-vs-HCP face-cap non-existence (3x = 4 has no integer solution, 4/3 not in Z), and Galilean A-body recoil cancellation; (2) O_h vector gradient cancellation == (0,0,0) across the first 6 D_3 interior coordination shells (12 + 6 + 24 + 12 + 24 + 8 = 86 neighbours), Hartree spin-paired core reduction to shared D_3 Yukawa gradient, Arm-L1 Reeb + scalar Thomas additivity (+2.20% at 133Sn, R_{5/133}^{tot} = 0.46344 vs Arm-L3 +12.59% double-counting overshoot), and TUNL 5He 1.20 MeV vs 1.27 +- 0.05 MeV extended R-matrix S-matrix pole Gamow-halo boundary comparison; and (3) 2x2 Pauli-Dirac off-diagonal Reeb kinetic doubling paired with forward-orientation projector P = (1 + beta)/2 keeping kinetic C = -(q - 1) and raw Nilsson D_Thomas(q) = (q - 1)/(4 q^2) strictly separate.
"""95/85-dps zero-free-parameter probe for N-Table Wave 4C (`Closes #15395`: Trap-Fixed `N43`
Lean Formalization — Options 1 + 2 + 3).

Companion pure ring-first Lean 4 module (`[CommRing R]`, `[IsStrictOrderedRing R]`, non-commutative
`[Ring A]`, `Z`, and `N`; `0` unproved goals, `0` custom axioms, `0` `R`/`C` or analytic imports,
`0` `[Field]` binders, `0` coordinate-matrix or module-category imports, `0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/Nuclear/ReebBondSpinOrbitD3ProfileN43.lean`

Zero-free-parameter calibration discipline (`fitted_parameters = 0`, `selected = "none"`):
  - Operates strictly under `(Cal_e, Cal_q, Cal_pi)` with zero fitted parameters.
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`) is solely our local ambient
    solar/galactic patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` safe (`0` float64 literals,
    `0` `import math`, `0` numerical quadratures, root-finders, or grid scans).
"""

from __future__ import annotations

from fractions import Fraction
from pathlib import Path
import sys
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations" / "nuclear",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import sympy as sp  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)

PDG2024_PION_MASS_MEV_STR = "139.57039"

# Empirical comparison-boundary benchmarks (strictly isolated at comparison boundary; never fitted)
TUNL_5HE_PHASE_SHIFT_BENCHMARK_MEV_STR = "1.20"
TUNL_5HE_EXTENDED_RMATRIX_POLE_MEV_STR = "1.27"
TUNL_5HE_EXTENDED_RMATRIX_UNC_MEV_STR = "0.05"
EMPIRICAL_133SN_1H_SPLITTING_MEV_STR = "6.20"

VALENCE_BENCHMARKS: tuple[tuple[int, int, str], ...] = (
    (4, 1, "5He_1p"),
    (16, 2, "17O_1d"),
    (40, 3, "41Ca_1f"),
    (78, 4, "79Ni_1g"),
    (90, 4, "91Zr_1g"),
    (132, 5, "133Sn_1h"),
)


def _exact_hbar_c_mev_fm() -> mp.mpf:
    """Exact 95-dps hbar * c in MeV * fm from the 3 exact SI defining rationals (h, c, e)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    hc_rat = (h_frac * c_frac * Fraction(10**9, 1)) / e_frac
    hc_mp = mp.mpf(hc_rat.numerator) / mp.mpf(hc_rat.denominator)
    return hc_mp / (mp.mpf(2) * mp.pi)


def _k_fcc_touching_shell(
    mu: mp.mpf, r_val: mp.mpf, r_shell: mp.mpf, d_fcc: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Closed-form spherical l = 0 average of `(d_fcc / rho) * exp(-mu * (rho - d_fcc))` and its
    exact radial derivative `d/dr` under N47 hard-core touching exclusion `rho >= d_fcc`."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    tol = mp.mpf(10) ** (-75)

    if r_shell < tol:
        if r_val <= d_fcc:
            return one, zero
        ex = mp.exp(-mu * (r_val - d_fcc))
        val = (d_fcc / r_val) * ex
        der = -d_fcc * (one + mu * r_val) * ex / (r_val**2)
        return val, der

    if r_val + r_shell <= d_fcc:
        return zero, zero

    hi = r_val + r_shell
    e_hi = mp.exp(-mu * (hi - d_fcc))
    if abs(r_val - r_shell) >= d_fcc:
        if r_val > r_shell:
            e_lo = mp.exp(-mu * (r_val - r_shell - d_fcc))
            diff = e_lo - e_hi
            val = d_fcc * diff / (two * mu * r_val * r_shell)
            der = (d_fcc / (two * mu * r_shell)) * (
                (-mu * diff) / r_val - diff / (r_val**2)
            )
            return val, der
        e_lo = mp.exp(-mu * (r_shell - r_val - d_fcc))
        diff = e_lo - e_hi
        val = d_fcc * diff / (two * mu * r_val * r_shell)
        der = (d_fcc / (two * mu * r_shell)) * (
            (mu * (e_lo + e_hi)) / r_val - diff / (r_val**2)
        )
        return val, der

    one_minus = one - e_hi
    val = d_fcc * one_minus / (two * mu * r_val * r_shell)
    der = (d_fcc / (two * mu * r_shell)) * (
        (mu * e_hi) / r_val - one_minus / (r_val**2)
    )
    return val, der


def _verify_option1_d3_mod8_pocket_hcp_and_recoil() -> dict[str, Any]:
    """Option 1:
    - K_4-centroid mod-8 quantization k4OddSq(v) == 8k + 3 across Z^3;
    - k = 0 (4 sites at 3/8 d_FCC^2 = K_4), k = 1 (12 C_{2v} sites at 11/8 d_FCC^2, every site
      having sorted squared distances [2, 2, 4, 6] = [1, 1, 2, 3] d_FCC^2 to K_4), k = 2 (12 sites
      at 19/8 d_FCC^2 with [2, 6, 6, 8] = [1, 3, 3, 4] d_FCC^2);
    - N48 FCC-vs-HCP face-cap non-existence: rational solution (4/3, 4/3, 4/3) not in Z^3;
    - Symbolic Galilean A-body recoil cancellation (A_c M_N)(A_c (v_v - v_core)) = (A A_c)(M_N v_v).
    """
    k4_set = [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]
    # Exhaustive box [-4, 5]^3 covers all k4OddSq(v) <= 81 (so k = 0, 1, 2, 3, 4 are 100% complete)
    mod8_all_three = True
    shells: dict[int, list[tuple[int, int, int]]] = {3: [], 11: [], 19: [], 27: []}

    for x in range(-4, 6):
        for y in range(-4, 6):
            for z in range(-4, 6):
                odd_sq = (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2
                if odd_sq % 8 != 3:
                    mod8_all_three = False
                if (x + y + z) % 2 == 0 and odd_sq in shells:
                    shells[odd_sq].append((x, y, z))

    k0_pts = shells[3]
    k1_pts = shells[11]
    k2_pts = shells[19]
    k3_pts = shells[27]

    k0_matches_k4 = set(k0_pts) == set(k4_set) and len(k0_pts) == 4
    k4_pairwise_d2 = [
        (u[0] - w[0]) ** 2 + (u[1] - w[1]) ** 2 + (u[2] - w[2]) ** 2
        for idx, u in enumerate(k4_set)
        for w in k4_set[idx + 1 :]
    ]
    k4_all_touching = k4_pairwise_d2 == [2, 2, 2, 2, 2, 2]

    k1_profiles = [
        sorted(
            (v[0] - c[0]) ** 2 + (v[1] - c[1]) ** 2 + (v[2] - c[2]) ** 2
            for c in k4_set
        )
        for v in k1_pts
    ]
    k1_all_c2v_2246 = len(k1_pts) == 12 and all(p == [2, 2, 4, 6] for p in k1_profiles)

    k2_profiles = [
        sorted(
            (v[0] - c[0]) ** 2 + (v[1] - c[1]) ** 2 + (v[2] - c[2]) ** 2
            for c in k4_set
        )
        for v in k2_pts
    ]
    k2_all_12_2668 = len(k2_pts) == 12 and all(p == [2, 6, 6, 8] for p in k2_profiles)

    # N48 FCC-vs-HCP 3-touching face-cap equation over Q vs Z
    xs, ys, zs = sp.symbols("x y z")
    hcp_sols = sp.solve(
        [
            (xs - 1) ** 2 + (ys - 1) ** 2 + zs**2 - 2,
            (xs - 1) ** 2 + ys**2 + (zs - 1) ** 2 - 2,
            xs**2 + (ys - 1) ** 2 + (zs - 1) ** 2 - 2,
        ],
        (xs, ys, zs),
    )
    hcp_apex_rational = Fraction(4, 3)
    # hcp_apex_odd_sq: (2*(4/3) - 1)^2 * 3 = (5/3)^2 * 3 = 25/3 = 8.333... < 11!
    hcp_odd_sq_frac = 3 * (2 * hcp_apex_rational - 1) ** 2  # 25/3
    hcp_verified = (
        len(hcp_sols) == 2
        and (sp.Integer(0), sp.Integer(0), sp.Integer(0)) in hcp_sols
        and (sp.Rational(4, 3), sp.Rational(4, 3), sp.Rational(4, 3)) in hcp_sols
        and hcp_apex_rational.denominator == 3
        and hcp_odd_sq_frac == Fraction(25, 3)
    )

    # Symbolic Galilean A-body recoil identity
    ac_s, mn_s, vv_s = sp.symbols("A_c M_N v_v")
    a_s = ac_s + 1
    v_core_s = -vv_s / ac_s
    recoil_res = sp.simplify(
        (ac_s * mn_s) * (ac_s * (vv_s - v_core_s)) - (a_s * ac_s) * (mn_s * vv_s)
    )
    recoil_ok = recoil_res == 0

    opt1_ok = (
        mod8_all_three
        and k0_matches_k4
        and k4_all_touching
        and k1_all_c2v_2246
        and k2_all_12_2668
        and hcp_verified
        and recoil_ok
    )

    return {
        "opt1_ok": opt1_ok,
        "payload": {
            "mod8_quantization_8k_plus_3_verified": mod8_all_three,
            "k0_shell_3_over_8_d_fcc_sq": {
                "count": len(k0_pts),
                "sites": [list(p) for p in k0_pts],
                "pairwise_dist_sq_in_z3": k4_pairwise_d2,
                "r_sq_over_d_fcc_sq": "3/8",
            },
            "k1_shell_11_over_8_d_fcc_sq_5He_pocket": {
                "count": len(k1_pts),
                "sites": [list(p) for p in k1_pts],
                "uniform_sorted_dist_sq_to_k4_in_z3": [2, 2, 4, 6],
                "uniform_sorted_dist_sq_over_d_fcc_sq": ["1", "1", "2", "3"],
                "point_group_symmetry": "C_{2v} octahedral-pocket edge-bridge",
                "r_sq_over_d_fcc_sq": "11/8",
            },
            "k2_shell_19_over_8_d_fcc_sq": {
                "count": len(k2_pts),
                "uniform_sorted_dist_sq_to_k4_in_z3": [2, 6, 6, 8],
                "uniform_sorted_dist_sq_over_d_fcc_sq": ["1", "3", "3", "4"],
                "r_sq_over_d_fcc_sq": "19/8",
            },
            "k3_shell_27_over_8_d_fcc_sq_count": len(k3_pts),
            "n48_fcc_vs_hcp_face_cap_exclusion": {
                "rational_solutions_touching_3_face_vertices": [
                    "[0, 0, 0] (fourth vertex of K_4 itself)",
                    "[4/3, 4/3, 4/3] (forbidden HCP mirror apex, 3x = 4 insoluble in Z)",
                ],
                "forbidden_hcp_r_sq_over_d_fcc_sq": "25/24 (8 * r^2 / d^2 = 25/3 = 8.333 < 11)",
                "integer_d3_first_available_cap_r_sq_over_d_fcc_sq": "11/8 = 33/24",
            },
            "galilean_recoil_identity_verified": recoil_ok,
        },
    }


def _verify_option2_oh_cancellation_hartree_and_additive_thomas(
    q0: mp.mpf,
) -> dict[str, Any]:
    """Option 2:
    - Exact O_h vector gradient cancellation == (0, 0, 0) across the first 6 D_3 interior
      coordination shells (12 + 6 + 24 + 12 + 24 + 8 = 86 neighbours);
    - Symbolic 3D Hartree spin-paired core reduction sum_{+-s_j, +-p_j} (g_vj x (p_v - p_j)) . (s_v + s_core)
      == 4 (g_vj x p_v) . s_v;
    - 85-dps Arm-L1 Reeb + scalar Thomas additivity (+2.20% at 133Sn, R_{5/133}^{tot} = 0.46344)
      vs Arm-L3 +12.59% double-counting overshoot, plus TUNL 5He 1.20 vs 1.27 +- 0.05 MeV boundary.
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    eleven = mp.mpf(11)

    hbar_c = _exact_hbar_c_mev_fm()
    m_e = codata("electron mass energy equivalent in MeV").value
    m_pi = mp.mpf(PDG2024_PION_MASS_MEV_STR)
    lam_pi_fm = hbar_c / m_pi
    d_fcc_fm = (three / two) * lam_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_fcc_fm
    mu_s_inv_fm = two / lam_pi_fm
    mu_v_inv_fm = three / lam_pi_fm

    # 2A. First 6 D_3 interior coordination shells around (0, 0, 0): normSq = 2*m for m = 1..6
    coord_shells: dict[int, list[tuple[int, int, int]]] = {
        m_sh: [] for m_sh in range(1, 7)
    }
    for x in range(-4, 5):
        for y in range(-4, 5):
            for z in range(-4, 5):
                if (x + y + z) % 2 == 0:
                    nsq = x * x + y * y + z * z
                    if nsq in (2, 4, 6, 8, 10, 12):
                        coord_shells[nsq // 2].append((x, y, z))

    shell_counts = [len(coord_shells[m_sh]) for m_sh in range(1, 7)]
    total_neighbours_6shells = sum(shell_counts)

    int_vec_sums_zero = True
    max_yukawa_vec_grad_norm = mp.mpf(0)
    shell_rows: list[dict[str, Any]] = []
    scale_coord = d_fcc_fm / mp.sqrt(two)

    for m_sh in range(1, 7):
        pts_m = coord_shells[m_sh]
        sx_i = sum(p[0] for p in pts_m)
        sy_i = sum(p[1] for p in pts_m)
        sz_i = sum(p[2] for p in pts_m)
        if (sx_i, sy_i, sz_i) != (0, 0, 0):
            int_vec_sums_zero = False

        rho_m = mp.sqrt(mp.mpf(m_sh)) * d_fcc_fm
        # Radial bond force weight w(rho) / rho for scalar 2-pion Yukawa -(d/rho) exp(-mu_S (rho - d))
        ex_m = mp.exp(-mu_s_inv_fm * (rho_m - d_fcc_fm))
        w_rad = d_fcc_fm * (one + mu_s_inv_fm * rho_m) * ex_m / (rho_m**3)

        gx = sum((w_rad * scale_coord * mp.mpf(p[0]) for p in pts_m), mp.mpf(0))
        gy = sum((w_rad * scale_coord * mp.mpf(p[1]) for p in pts_m), mp.mpf(0))
        gz = sum((w_rad * scale_coord * mp.mpf(p[2]) for p in pts_m), mp.mpf(0))
        gnorm = mp.sqrt(gx * gx + gy * gy + gz * gz)
        max_yukawa_vec_grad_norm = max(max_yukawa_vec_grad_norm, gnorm)
        shell_rows.append(
            {
                "coordination_shell_m": m_sh,
                "rho_sq_over_d_fcc_sq": m_sh,
                "neighbour_count": len(pts_m),
                "integer_vector_sum": [sx_i, sy_i, sz_i],
                "yukawa_85dps_gradient_norm": fmt(gnorm, OUT_DPS),
            }
        )

    # 2B. Symbolic 3D Hartree spin-paired core reduction
    gx_s, gy_s, gz_s = sp.symbols("gx gy gz")
    pvx_s, pvy_s, pvz_s = sp.symbols("pvx pvy pvz")
    pjx_s, pjy_s, pjz_s = sp.symbols("pjx pjy pjz")
    svx_s, svy_s, svz_s = sp.symbols("svx svy svz")
    sjx_s, sjy_s, sjz_s = sp.symbols("sjx sjy sjz")

    def _bond_so(pj_vec: tuple[Any, Any, Any], sj_vec: tuple[Any, Any, Any]) -> Any:
        rx = pvx_s - pj_vec[0]
        ry = pvy_s - pj_vec[1]
        rz = pvz_s - pj_vec[2]
        cx = gy_s * rz - gz_s * ry
        cy = gz_s * rx - gx_s * rz
        cz = gx_s * ry - gy_s * rx
        return (
            cx * (svx_s + sj_vec[0])
            + cy * (svy_s + sj_vec[1])
            + cz * (svz_s + sj_vec[2])
        )

    quartet_sum = (
        _bond_so((pjx_s, pjy_s, pjz_s), (sjx_s, sjy_s, sjz_s))
        + _bond_so((pjx_s, pjy_s, pjz_s), (-sjx_s, -sjy_s, -sjz_s))
        + _bond_so((-pjx_s, -pjy_s, -pjz_s), (sjx_s, sjy_s, sjz_s))
        + _bond_so((-pjx_s, -pjy_s, -pjz_s), (-sjx_s, -sjy_s, -sjz_s))
    )
    single_body_target = 4 * (
        (gy_s * pvz_s - gz_s * pvy_s) * svx_s
        + (gz_s * pvx_s - gx_s * pvz_s) * svy_s
        + (gx_s * pvy_s - gy_s * pvx_s) * svz_s
    )
    hartree_symbolic_ok = sp.expand(quartet_sum - single_body_target) == 0

    # 2C. 85-dps Reeb + scalar Arm-L1 Thomas additivity vs Arm-L3 double-counting overshoot
    qi0 = one / q0
    h_skein = q0 - qi0
    hbar_q0 = one - qi0
    mp_pred, mn_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_nuc_mev = (mp_pred + mn_pred) / two

    q_m1_lin = (one + q0) / (hbar_q0**3)
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair_mev = m_e * q_m1_lin * slot1["b1_k2_markov"]
    qn = lambda k_idx: (q0**k_idx - q0 ** (-k_idx)) / h_skein
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    w_tet_mev = b_pair_mev * (rho_q1**2)
    u_site_mev = mp.mpf(CAP_PORTS) * w_tet_mev

    g_s_mev = (eleven / three) * u_site_mev
    g_v_mev = (eight / three) * u_site_mev

    pts = build_fcc_shell_ordering(150)
    bench_calc: dict[str, dict[str, mp.mpf]] = {}

    for a_core, l_orb, tag in VALENCE_BENCHMARKS:
        a_tot = a_core + 1
        core_pts = pts[:a_core]
        deg = [0] * a_core
        for idx_i in range(a_core):
            xi, yi, zi = core_pts[idx_i]
            for idx_j in range(idx_i + 1, a_core):
                xj, yj, zj = core_pts[idx_j]
                if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                    deg[idx_i] += 1
                    deg[idx_j] += 1
        caps = [min(one, mp.mpf(CAP_PORTS) / mp.mpf(max(1, d_v))) for d_v in deg]
        cx = sum(p[0] for p in core_pts) / mp.mpf(a_core)
        cy = sum(p[1] for p in core_pts) / mp.mpf(a_core)
        cz = sum(p[2] for p in core_pts) / mp.mpf(a_core)
        core_radii = [
            scale_coord
            * mp.sqrt((p[0] - cx) ** 2 + (p[1] - cy) ** 2 + (p[2] - cz) ** 2)
            for p in core_pts
        ]
        val_pt = pts[a_core]
        r_val_fm = scale_coord * mp.sqrt(
            (val_pt[0] - cx) ** 2 + (val_pt[1] - cy) ** 2 + (val_pt[2] - cz) ** 2
        )

        ks_val = mp.mpf(0)
        ks_der = mp.mpf(0)
        kv_val = mp.mpf(0)
        kv_der = mp.mpf(0)
        for cap_j, r_j in zip(caps, core_radii):
            v_s, d_s = _k_fcc_touching_shell(mu_s_inv_fm, r_val_fm, r_j, d_fcc_fm)
            v_v, d_v = _k_fcc_touching_shell(mu_v_inv_fm, r_val_fm, r_j, d_fcc_fm)
            ks_val += cap_j * v_s
            ks_der += cap_j * d_s
            kv_val += cap_j * v_v
            kv_der += cap_j * d_v

        hw_pi_mev = (
            (five / four)
            * ((hbar_c**2) / (m_nuc_mev * (lam_pi_fm**2)))
            * ((three / two) ** (one / three))
            / mp.cbrt(mp.mpf(a_tot))
        )
        hw_fcc_mev = (
            (five / four)
            * ((hbar_c**2) / (m_nuc_mev * (r0_fcc_fm**2)))
            * ((three / two) ** (one / three))
            / mp.cbrt(mp.mpf(a_tot))
        )
        ls_mult = mp.mpf(l_orb) + one / two

        s1 = -u_site_mev * ks_val
        s1_d = -u_site_mev * ks_der
        m_eff1 = m_nuc_mev + s1 / two
        u_ls1 = ((hbar_c**2) / (two * (m_eff1**2))) * (s1_d / r_val_fm)
        # Non-relativistic pure radial gradient integral I_A (bare M_N denominator)
        u_ls1_bare_mn = ((hbar_c**2) / (two * (m_nuc_mev**2))) * (s1_d / r_val_fm)

        s3 = -g_s_mev * ks_val
        s3_d = -g_s_mev * ks_der
        v3 = g_v_mev * kv_val
        v3_d = g_v_mev * kv_der
        m_eff3 = m_nuc_mev + (s3 - v3) / two
        u_ls3 = ((hbar_c**2) / (two * (m_eff3**2))) * ((s3_d - v3_d) / r_val_fm)

        bench_calc[tag] = {
            "hw_pi_mev": hw_pi_mev,
            "hw_fcc_mev": hw_fcc_mev,
            "ls_mult": ls_mult,
            "eta_l1": u_ls1 / (hw_pi_mev * (q0 - one)),
            "eta_l1_bare_mn": u_ls1_bare_mn / (hw_pi_mev * (q0 - one)),
            "eta_l3": u_ls3 / (hw_pi_mev * (q0 - one)),
            "de_thomas_l1_hw_pi": ls_mult * u_ls1,
            "de_thomas_l3_hw_pi": ls_mult * u_ls3,
            "de_reeb_bulk_hw_pi": ls_mult * (q0 - one) * hw_pi_mev,
            "de_reeb_kenyon_fcc_bulk": ls_mult * rho_q1 * (q0 - one) * hw_fcc_mev,
        }

    b5 = bench_calc["5He_1p"]
    b133 = bench_calc["133Sn_1h"]

    # Shared upper-component Dirac profile ratio (epsilon = 0):
    r_5_133_dirac = b5["eta_l1"] / b133["eta_l1"]
    r_5_133_tot_dirac = (r_5_133_dirac + b5["eta_l1"]) / (one + b133["eta_l1"])
    delta_r_dirac = abs(r_5_133_tot_dirac - r_5_133_dirac)

    # Bare-M_N Hartree Reeb + relativistic M_eff Thomas profile ratio (small non-zero epsilon):
    r_5_133_bare = b5["eta_l1_bare_mn"] / b133["eta_l1_bare_mn"]
    r_5_133_tot_bare = (r_5_133_bare + b5["eta_l1"]) / (one + b133["eta_l1"])
    delta_r_bare = r_5_133_tot_bare - r_5_133_bare

    # Verify exact Trap-2 algebraic identity:
    # (eta_tot(5) * I_133 - eta_tot(133) * I_5) == (eps_5 * I_133 - eps_133 * I_5)
    i5 = b5["eta_l1_bare_mn"]
    i133 = b133["eta_l1_bare_mn"]
    kr = one / i133
    kt = b133["eta_l1"] / i133
    eps5 = b5["eta_l1"] - kt * i5
    eps133 = b133["eta_l1"] - kt * i133
    eta_tot5 = kr * i5 + b5["eta_l1"]
    eta_tot133 = kr * i133 + b133["eta_l1"]
    trap2_identity_res = abs(
        (eta_tot5 * i133 - eta_tot133 * i5) - (eps5 * i133 - eps133 * i5)
    )

    # Splittings at 133Sn (Kenyon FCC production normalization) and 5He (hw_pi normalization)
    sn133_reeb_mev = b133["de_reeb_kenyon_fcc_bulk"]
    sn133_tot_l1_mev = sn133_reeb_mev * (one + b133["eta_l1"])
    sn133_tot_l3_mev = sn133_reeb_mev * (one + b133["eta_l3"])
    sn133_l1_rel_pct = mp.mpf(100) * b133["eta_l1"]
    sn133_l3_rel_pct = mp.mpf(100) * b133["eta_l3"]
    emp_133_mev = mp.mpf(EMPIRICAL_133SN_1H_SPLITTING_MEV_STR)

    he5_reeb_mev = b5["de_reeb_bulk_hw_pi"] * r_5_133_dirac
    he5_tot_l1_mev = he5_reeb_mev + b5["de_thomas_l1_hw_pi"]
    tunl_phase_mev = mp.mpf(TUNL_5HE_PHASE_SHIFT_BENCHMARK_MEV_STR)
    tunl_pole_mev = mp.mpf(TUNL_5HE_EXTENDED_RMATRIX_POLE_MEV_STR)
    tunl_pole_unc_mev = mp.mpf(TUNL_5HE_EXTENDED_RMATRIX_UNC_MEV_STR)
    he5_reeb_pull_vs_pole = (he5_reeb_mev - tunl_pole_mev) / tunl_pole_unc_mev
    he5_tot_l1_pull_vs_pole = (he5_tot_l1_mev - tunl_pole_mev) / tunl_pole_unc_mev

    opt2_ok = (
        shell_counts == [12, 6, 24, 12, 24, 8]
        and total_neighbours_6shells == 86
        and int_vec_sums_zero
        and max_yukawa_vec_grad_norm < mp.mpf("1e-90")
        and hartree_symbolic_ok
        and delta_r_dirac < mp.mpf("1e-90")
        and abs(delta_r_bare) < mp.mpf("6e-5")
        and trap2_identity_res < mp.mpf("1e-90")
        and sn133_tot_l1_mev > sn133_reeb_mev
        and sn133_tot_l3_mev > mp.mpf(7)
        and he5_tot_l1_mev > tunl_pole_mev > tunl_phase_mev
    )

    return {
        "opt2_ok": opt2_ok,
        "max_oh_and_trap2_res": max(
            max_yukawa_vec_grad_norm, delta_r_dirac, trap2_identity_res
        ),
        "payload": {
            "d3_six_coordination_shells_oh_cancellation": {
                "shell_counts_m1_to_m6": shell_counts,
                "total_neighbours_across_6_shells": total_neighbours_6shells,
                "exact_integer_vector_sums_all_zero": int_vec_sums_zero,
                "max_85dps_yukawa_gradient_vector_norm": fmt(
                    max_yukawa_vec_grad_norm, OUT_DPS
                ),
                "shells": shell_rows,
            },
            "hartree_3d_spin_time_reversal_quartet_symbolic_reduction": hartree_symbolic_ok,
            "arm_l1_reeb_plus_thomas_additivity_vs_arm_l3_overshoot": {
                "sn133_reeb_only_kenyon_mev": fmt(sn133_reeb_mev, OUT_DPS),
                "sn133_reeb_plus_l1_thomas_mev": fmt(sn133_tot_l1_mev, OUT_DPS),
                "sn133_l1_thomas_relative_addition_percent": fmt(sn133_l1_rel_pct, 15),
                "sn133_arm_l3_double_counted_mev": fmt(sn133_tot_l3_mev, OUT_DPS),
                "sn133_arm_l3_overshoot_percent": fmt(sn133_l3_rel_pct, 15),
                "sn133_empirical_comparison_mev": EMPIRICAL_133SN_1H_SPLITTING_MEV_STR,
                "he5_reeb_only_hw_pi_mev": fmt(he5_reeb_mev, OUT_DPS),
                "he5_reeb_plus_l1_thomas_hw_pi_mev": fmt(he5_tot_l1_mev, OUT_DPS),
                "r_5_over_133_shared_dirac_profile": fmt(r_5_133_dirac, OUT_DPS),
                "r_5_over_133_total_shared_dirac_profile": fmt(
                    r_5_133_tot_dirac, OUT_DPS
                ),
                "delta_r_shared_dirac_profile": fmt(delta_r_dirac, OUT_DPS),
                "r_5_over_133_bare_mn_hartree_profile": fmt(r_5_133_bare, OUT_DPS),
                "r_5_over_133_total_bare_reeb_plus_meff_thomas": fmt(
                    r_5_133_tot_bare, OUT_DPS
                ),
                "delta_r_bare_reeb_plus_meff_thomas": fmt(delta_r_bare, OUT_DPS),
                "trap2_cross_multiplication_identity_residual": fmt(
                    trap2_identity_res, OUT_DPS
                ),
            },
            "tunl_5he_empirical_boundary_and_gamow_halo_sign": {
                "conventional_phase_shift_splitting_mev": TUNL_5HE_PHASE_SHIFT_BENCHMARK_MEV_STR,
                "tilley_2002_extended_rmatrix_smatrix_pole_splitting_mev": (
                    f"{TUNL_5HE_EXTENDED_RMATRIX_POLE_MEV_STR} +- "
                    f"{TUNL_5HE_EXTENDED_RMATRIX_UNC_MEV_STR}"
                ),
                "bound_cap_reeb_only_pull_vs_smatrix_pole_sigma": fmt(
                    he5_reeb_pull_vs_pole, 12
                ),
                "bound_cap_reeb_plus_l1_thomas_pull_vs_smatrix_pole_sigma": fmt(
                    he5_tot_l1_pull_vs_pole, 12
                ),
                "unbound_gamow_continuum_halo_dilution_direction": (
                    "sign-definite downward (<r^-1 Phi'_{D3}>_Gamow < Phi'_{D3}(r_cap)/r_cap "
                    "because broad 1p_{1/2} width Gamma = 5.57 MeV extends further into the "
                    "exponentially decaying exterior r > r_cap than narrow 1p_{3/2} Gamma = 0.648 MeV)"
                ),
            },
        },
    }


def _verify_option3_pauli_dirac_reeb_doubling_and_separation(
    q0: mp.mpf,
) -> dict[str, Any]:
    """Option 3 (Trap-1 Fixed):
    - Non-commutative 2x2 Pauli-Dirac off-diagonal kinetic product
      (Pi_0 + Delta)(Pi_0 - Delta) = Pi_0^2 - (Pi_0 Delta - Delta Pi_0) - Delta^2;
    - Forward-sector projector P_2 = 1 + beta, Q_2 = 1 - beta (beta^2 = 1): P_2 + Q_2 = 2,
      P_2 Q_2 = 0, P_2^2 = 2 P_2, yielding 2 f = (q - 1) omega and 2 c = -(q - 1) omega;
    - Trap-1 strict separation between kinetic C = -(q_0 - 1) and raw Nilsson orbit-orbit
      D_Thomas(q_0) = (q_0 - 1) / (4 q_0^2).
    """
    pi0_nc, delta_nc = sp.symbols("Pi0 Delta", commutative=False)
    nc_lhs = sp.expand((pi0_nc + delta_nc) * (pi0_nc - delta_nc))
    nc_rhs = sp.expand(
        pi0_nc * pi0_nc - (pi0_nc * delta_nc - delta_nc * pi0_nc) - delta_nc * delta_nc
    )
    nc_commutator_ok = sp.expand(nc_lhs - nc_rhs) == 0

    beta_s = sp.Symbol("beta")
    p2_s = 1 + beta_s
    q2_s = 1 - beta_s
    _, rem_pq = sp.reduced(sp.expand(p2_s * q2_s), [beta_s**2 - 1])
    _, rem_p2sq = sp.reduced(sp.expand(p2_s**2 - 2 * p2_s), [beta_s**2 - 1])
    projector_ok = (
        sp.expand(p2_s + q2_s - 2) == 0 and rem_pq == 0 and rem_p2sq == 0
    )

    one = mp.mpf(1)
    four = mp.mpf(4)
    c_ls_kinetic = -(q0 - one)
    d_thomas_raw = (q0 - one) / (four * (q0**2))
    cleared_rel_res = abs(four * (q0**2) * d_thomas_raw + c_ls_kinetic)
    # Conflation defect if q^2 raw-vs-kinetic factor were omitted:
    # 4 q_0^2 D_Thomas - q_0^2 (-C_ls) == -(q_0 - 1)^2 (q_0 + 1) != 0
    conflation_lhs = four * (q0**2) * d_thomas_raw - (q0**2) * (-c_ls_kinetic)
    conflation_rhs = -((q0 - one) ** 2) * (q0 + one)
    conflation_identity_res = abs(conflation_lhs - conflation_rhs)

    opt3_ok = (
        nc_commutator_ok
        and projector_ok
        and cleared_rel_res < mp.mpf("1e-90")
        and conflation_identity_res < mp.mpf("1e-90")
        and conflation_lhs < -mp.mpf("1e-2")
    )

    return {
        "opt3_ok": opt3_ok,
        "max_opt3_res": max(cleared_rel_res, conflation_identity_res),
        "payload": {
            "noncommutative_pauli_dirac_off_diagonal_commutator_verified": nc_commutator_ok,
            "forward_projector_idempotent_algebra_verified": projector_ok,
            "kinetic_C_ls_neg_q0_minus_1_85dps": fmt(c_ls_kinetic, OUT_DPS),
            "raw_nilsson_D_Thomas_q0_minus_1_over_4q0_sq_85dps": fmt(
                d_thomas_raw, OUT_DPS
            ),
            "cleared_4q0_sq_D_Thomas_plus_C_ls_residual_85dps": fmt(
                cleared_rel_res, OUT_DPS
            ),
            "raw_vs_kinetic_conflation_defect_neg_q0m1_sq_q0p1_85dps": fmt(
                conflation_lhs, OUT_DPS
            ),
            "conflation_defect_polynomial_residual_85dps": fmt(
                conflation_identity_res, OUT_DPS
            ),
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    opt1 = _verify_option1_d3_mod8_pocket_hcp_and_recoil()
    opt2 = _verify_option2_oh_cancellation_hartree_and_additive_thomas(q0)
    opt3 = _verify_option3_pauli_dirac_reeb_doubling_and_separation(q0)

    assert (
        opt1["opt1_ok"] and opt2["opt2_ok"] and opt3["opt3_ok"]
    ), "Wave 4C N43 verification failed"

    wb = WitnessBuilder(
        "ntable-wave4c-reeb-bond-d3-profile-n43",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only(
        "docs/audits/2026-12-17-ntable-wave4c-reeb-bond-d3-profile-n43.md"
    )
    wb.set_description(
        "85-dps proton-pinned zero-free-parameter verification of N-Table Wave 4C "
        "(Closes #15395, trap-fixed N43 Lean formalization ReebBondSpinOrbitD3ProfileN43.lean): "
        "(1) Z^3 K_4-centroid mod-8 shell quantization (k=0: 4 sites at 3/8 d_FCC^2; k=1: 12 "
        "C_{2v} sites at 11/8 d_FCC^2 with [1,1,2,3] d_FCC^2 core distances; k=2: 12 sites at "
        "19/8 d_FCC^2), N48 FCC-vs-HCP face-cap exclusion (4/3 not in Z), and Galilean A-body "
        "recoil cancellation; (2) O_h vector gradient cancellation across the first 6 D_3 "
        "coordination shells (86 neighbours), Hartree spin-paired core reduction to shared D_3 "
        "Yukawa gradient, Arm-L1 Reeb + scalar Thomas additivity (+2.20% at 133Sn, "
        "R_{5/133}^{tot} = 0.46344 vs Arm-L3 +12.59% overshoot), and TUNL 5He 1.20 vs 1.27 +- 0.05 "
        "MeV S-matrix pole Gamow-halo comparison; and (3) 2x2 Pauli-Dirac off-diagonal Reeb "
        "doubling + forward (1 + beta)/2 projection keeping kinetic C = -(q - 1) and raw "
        "D_Thomas(q) = (q - 1)/(4 q^2) strictly separate."
    )

    wb.add_assertion(
        name="option1_d3_k4_mod8_shells_12_c2v_pocket_and_n48_hcp_exclusion",
        computed=1 if opt1["opt1_ok"] else 0,
        expected=1,
        tolerance=0,
        source="ReebBondSpinOrbitD3ProfileN43.d3_k4_mod8_shells_and_hcp_face_cap_exclusion",
    )

    wb.add_assertion(
        name="option2_oh_six_shell_86_neighbour_gradient_cancellation_and_trap2_identity",
        computed=opt2["max_oh_and_trap2_res"] if opt2["opt2_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="ReebBondSpinOrbitD3ProfileN43.oh_inversion_shell_gradient_vanishes",
    )

    wb.add_assertion(
        name="option2_hartree_core_reduction_and_arm_l1_additive_crossover_stability",
        computed=1 if opt2["opt2_ok"] else 0,
        expected=1,
        tolerance=0,
        source="ReebBondSpinOrbitD3ProfileN43.hartree_spin_paired_core_yukawa_reduction",
    )

    wb.add_assertion(
        name="option3_pauli_dirac_off_diagonal_doubling_forward_gate_and_trap1_separation",
        computed=opt3["max_opt3_res"] if opt3["opt3_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="ReebBondSpinOrbitD3ProfileN43.pauli_dirac_reeb_forward_projection_and_trap1_separation",
    )

    wb.add_data(
        "substrate_field_and_calibration_scope",
        {
            "q0Anchor": "proton",
            "calibration_triple": "(Cal_e, Cal_q, Cal_pi)",
            "fitted_parameters": 0,
            "selected": "none",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across spacetime "
                "patches; q_0 is solely our local ambient solar/galactic patch benchmark."
            ),
        },
    )
    wb.add_data("option1_d3_mod8_pocket_hcp_and_recoil", opt1["payload"])
    wb.add_data(
        "option2_oh_cancellation_hartree_and_additive_thomas", opt2["payload"]
    )
    wb.add_data(
        "option3_pauli_dirac_reeb_doubling_and_separation", opt3["payload"]
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "provenance_note": (
                "Published experimental single-particle spin-orbit splittings and fundamental "
                "calibration reference benchmarks recorded strictly for zero-fit comparison "
                "(Owner Ruling #23); NEVER fitted."
            ),
            "133Sn_1h_spin_orbit_splitting": (
                f"{EMPIRICAL_133SN_1H_SPLITTING_MEV_STR} MeV "
                "(ENSDF / NNDC & AME2020 single-neutron 1h_{9/2}-1h_{11/2} splitting in 133Sn)"
            ),
            "5He_1p_spin_orbit_splitting": (
                f"{TUNL_5HE_EXTENDED_RMATRIX_POLE_MEV_STR} +- {TUNL_5HE_EXTENDED_RMATRIX_UNC_MEV_STR} MeV "
                "(TUNL Energy Levels of Light Nuclei A=5-7, Tilley et al., NPA 708 (2002) 3; "
                f"conventional phase-shift {TUNL_5HE_PHASE_SHIFT_BENCHMARK_MEV_STR} MeV)"
            ),
            "calibration_anchor_references": (
                "CODATA 2022 electron mass m_e and PDG 2024 charged pion mass m_{pi^+-}"
            ),
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    print(f"Wrote {out_path} (4/4 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
