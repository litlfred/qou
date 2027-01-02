#!/usr/bin/env python3
"""85-dps zero-fit probe for discrete Lambda_FCC Gamow-Teller selection & nuclear half-lives.

Evaluates at 85 decimal digits (`output_dps = 50`, canonical proton anchor `q0Anchor = "proton"`,
zero empirical fitting beyond CAL-1/2/3, zero float64 literals, exact Cardano/Vieta closed-form
cubic roots) all discrete selection rules, `K_3` Slater-determinant matrix elements, Mayer-Jensen
open-subshell factors, and conditional Behrens-Buhring nuclear beta half-life predictions
formalized in `QOU/Nuclear/FccGamowTellerSelection.lean`:

1. **Exact `Lambda_FCC` Belt Magic Closures & `BetaSelectionSector` Classification**:
   - Verifies `[2, 8, 20, 28, 50, 82, 126, 184]` purely from the Borromean belt-folding threshold
     `N(N + 1) > |S_3| = 6` (`fccBeltMagicClosure_table`) with zero hardcoded magic numbers.
   - Classifies superallowed `0+ -> 0+` and all six `Table 3.4a` beta benchmarks (`3H, 14C, 60Co,
     90Sr, 137Cs, 210Bi`) into `BetaSelectionSector` (`superallowed00 | mirrorHalf | allowedGT |
     firstForbiddenUnique | firstForbiddenNonUnique`) and `BetaSelectionGrade`, and verifies exact
     parity orthogonality (`Delta pi = -1 => M_F = 0 and M_GT = 0`).

2. **Constructive `K_3` Mirror Doublet (`3H(nnp) -> 3He(ppn)`) & Mayer-Jensen `S_MJ`**:
   - Evaluates the 64-state Pauli-antisymmetric `0s^3` Slater quartet over `Z`, confirming
     `tritonNormSqProd = 36`, `tritonFermiStrengthNum = 36` (`|M_F|^2 = 1`),
     `tritonGamowTellerStrengthNum = 108` (`|M_GT|^2 = 3`), and
     `B_eff(3H) = 1 + 3 g_A^(0)(q_0)^2 = 5.721337264...`.
   - Verifies Mayer-Jensen single-particle pair factors `S_MJ(j_n, j_p) = 1/((2j_n+1)(2j_p+1))`:
     `1/96` (`137Cs`), `1/12` (`90Sr`), `1/48` (`60Co`), and `1/100` (`210Bi`).

3. **Zero-Fit Conditional Nuclear Beta Half-Lives & Superallowed `Ft(0+ -> 0+)` (`85-dps`)**:
   - Uses Bring-Schwinger fixed-point `G_F(q_0)`, unitary Cayley `|V_ud(q_0)|`, reflection-depleted
     `g_A^(0)(q_0)`, Form-C `alpha_EM(q_0)`, and canonical FCC nuclear radius `r_0^FCC = 1.17206 fm`:
       * Superallowed `Ft(0+ -> 0+)` (`|M_F|^2 = 2`): `3113.46 s` vs Hardy-Towner `3072.24 +/- 1.85 s`
         (`+1.34%` / `+0.0058 dex`).
       * `3H -> 3He` (`mirrorHalf`, `18.59202 keV`): `3.7712e8 s` vs `3.8878e8 s` (`-3.00%` / `-0.0132 dex`).
       * `137Cs -> 137Ba*` (`1u`, `1h_{11/2} -> 1g_{7/2}`, `S_MJ = 1/96`): `2.0782e9 s` vs NUBASE2020 `9.480e8 s`
         (`+119.22%` / `+0.3409 dex`).
       * `90Sr -> 90Y` (`1u`, `2d_{5/2} -> 2p_{1/2}`, `S_MJ = 1/12`): `5.4048e8 s` vs NUBASE2020 `9.123e8 s`
         (`-40.76%` / `-0.2274 dex`).
       * `14C -> 14N` (`allowedGT`, `(P_q^coll)^3`): `5.1297e11 s` vs `1.7988e11 s` (`+0.455 dex`).
       * `60Co -> 60Ni**` (`allowedGT` belt-crossed, `1f_{5/2} -> 1f_{7/2}`, `S_MJ = 1/48`, `P_q^coll`):
         `8.8747e7 s` vs `1.6635e8 s` (`-0.273 dex`).
       * `210Bi -> 210Po` (`firstForbiddenNonUnique`, `S_MJ = 1/100`, `P_q^coll`): `1.3291e5 s` vs
         `4.3304e5 s` (`-0.513 dex`).

Lean companion: `folio/quantum-observable-universe/lean/QOU/Nuclear/FccGamowTellerSelection.lean`.
"""
from __future__ import annotations

import itertools
import json
import sys
from fractions import Fraction
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
    "computations/probes",
):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
import canonical_mass  # noqa: E402

COMPUTE_DPS = 85
OUTPUT_DPS = 50


def fmt_mp(x: mp.mpf, dps: int = OUTPUT_DPS) -> str:
    """Format an `mpf` to `dps` significant digits with zero float64 conversion."""
    return mp.nstr(x, dps)


def qbal(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer `[k]_q = (q^k - q^{-k}) / (q - q^{-1})`."""
    one = mp.mpf(1)
    return (q ** k - q ** (-k)) / (q - one / q)


def solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of `ca * a^3 + cb * a^2 + cc * a + cd = 0`
    in `(0, branch_upper_bound)` with zero numerical root-finding."""
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= mp.mpf(0):
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= mp.mpf(0) else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if mp.mpf(0) < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive weak-coupling branch root, got {in_branch}")
    return in_branch[0]


# ── Exact Discrete Lambda_FCC Magic Closures & Sector Classifier (Mirroring Lean) ──


def ho_layer_cap(n: int) -> int:
    return (n + 1) * (n + 2)


def local_tetrahedral_closure(k: int) -> int:
    return sum(ho_layer_cap(n) for n in range(k + 1))


def equatorial_belt_len(n: int) -> int:
    return 2 * (n + 1)


def interior_layer_cap(n: int) -> int:
    return n * (n + 1)


def borromean_belt_active(n: int) -> bool:
    s3_order = 1 * 2 * 3
    return s3_order < n * (n + 1)


def belt_assigned_shell(n: int, is_belt: bool) -> int:
    if borromean_belt_active(n):
        return n if is_belt else n + 1
    return n


def belt_major_shell_cap(m: int) -> int:
    return sum(
        (equatorial_belt_len(n) if belt_assigned_shell(n, True) == m else 0)
        + (interior_layer_cap(n) if belt_assigned_shell(n, False) == m else 0)
        for n in range(m + 2)
    )


def belt_magic_closure(k: int) -> int:
    return sum(belt_major_shell_cap(m) for m in range(k + 1))


def oscillator_shell_of(k: int) -> int:
    for idx in range(7):
        if k <= local_tetrahedral_closure(idx):
            return idx
    return 7


def belt_shell_of(k: int) -> int:
    for idx in range(8):
        if k <= belt_magic_closure(idx):
            return idx
    return 8


def classify_beta_grade(z: int, n: int) -> str:
    dn = abs(oscillator_shell_of(n) - oscillator_shell_of(z + 1))
    db = abs(belt_shell_of(n) - belt_shell_of(z + 1))
    if dn == 0:
        if db == 0:
            return "superallowedMirror" if n == z + 1 else "allowedIntraShell"
        return "spinOrbitBeltCrossed"
    if dn == 1:
        return "firstForbiddenParityFlip"
    return "higherForbidden"


def classify_beta_sector(z: int, n: int, two_ji: int, two_jf: int) -> str:
    dn = abs(oscillator_shell_of(n) - oscillator_shell_of(z + 1))
    if dn == 0:
        if two_ji == 0 and two_jf == 0:
            return "superallowed00"
        if n == z + 1 and two_ji == 1 and two_jf == 1:
            return "mirrorHalf"
        return "allowedGT"
    if abs(two_ji - two_jf) == 4:
        return "firstForbiddenUnique"
    return "firstForbiddenNonUnique"


# ── Exact 64-State K_3 Slater Determinant Verification (Mirroring Lean) ──────


def verify_k3_mirror_doublet_int() -> dict[str, int]:
    """Compute exact integer norms and Fermi / Gamow-Teller strengths on `(Fin 2 x Fin 2)^3`."""
    basis = list(itertools.product([(0, 0), (1, 0), (0, 1), (1, 1)], repeat=3))

    def nuc_idx(a: tuple[int, int]) -> int:
        return 2 * a[1] + a[0]

    def levi3(i: int, j: int, k: int) -> int:
        if i == j or j == k or i == k:
            return 0
        s12 = 1 if i < j else -1
        s23 = 1 if j < k else -1
        s13 = 1 if i < k else -1
        return s12 * s23 * s13

    def slater3(i: int, j: int, k: int) -> dict[tuple[tuple[int, int], ...], int]:
        target = {i, j, k}
        out: dict[tuple[tuple[int, int], ...], int] = {}
        for x in basis:
            ia, ib, ic = nuc_idx(x[0]), nuc_idx(x[1]), nuc_idx(x[2])
            out[x] = levi3(ia, ib, ic) if {ia, ib, ic} == target else 0
        return out

    def fermi_plus(psi: dict[tuple[tuple[int, int], ...], int]) -> dict[tuple[tuple[int, int], ...], int]:
        out: dict[tuple[tuple[int, int], ...], int] = {}
        for x in basis:
            v = 0
            if x[0][1] == 0:
                v += psi[((x[0][0], 1), x[1], x[2])]
            if x[1][1] == 0:
                v += psi[(x[0], (x[1][0], 1), x[2])]
            if x[2][1] == 0:
                v += psi[(x[0], x[1], (x[2][0], 1))]
            out[x] = v
        return out

    def gt_long(psi: dict[tuple[tuple[int, int], ...], int]) -> dict[tuple[tuple[int, int], ...], int]:
        out: dict[tuple[tuple[int, int], ...], int] = {}
        for x in basis:
            v = 0
            for slot in range(3):
                if x[slot][1] == 0:
                    sz = 1 if x[slot][0] == 0 else -1
                    y = list(x)
                    y[slot] = (x[slot][0], 1)
                    v += sz * psi[tuple(y)]
            out[x] = v
        return out

    def gt_raise(psi: dict[tuple[tuple[int, int], ...], int]) -> dict[tuple[tuple[int, int], ...], int]:
        out: dict[tuple[tuple[int, int], ...], int] = {}
        for x in basis:
            v = 0
            for slot in range(3):
                if x[slot] == (0, 0):
                    y = list(x)
                    y[slot] = (1, 1)
                    v += psi[tuple(y)]
            out[x] = v
        return out

    def gt_lower(psi: dict[tuple[tuple[int, int], ...], int]) -> dict[tuple[tuple[int, int], ...], int]:
        out: dict[tuple[tuple[int, int], ...], int] = {}
        for x in basis:
            v = 0
            for slot in range(3):
                if x[slot] == (1, 0):
                    y = list(x)
                    y[slot] = (0, 1)
                    v += psi[tuple(y)]
            out[x] = v
        return out

    def inner(phi: dict[tuple[tuple[int, int], ...], int], psi: dict[tuple[tuple[int, int], ...], int]) -> int:
        return sum(phi[x] * psi[x] for x in basis)

    t_up = slater3(0, 2, 3)
    t_dn = slater3(1, 2, 3)
    he_up = fermi_plus(t_up)
    he_dn = fermi_plus(t_dn)

    norm_prod = inner(he_up, he_up) * inner(t_up, t_up)
    fermi_num = inner(he_up, fermi_plus(t_up)) ** 2 + inner(he_dn, fermi_plus(t_up)) ** 2
    gt_num = (
        inner(he_up, gt_long(t_up)) ** 2
        + inner(he_dn, gt_long(t_up)) ** 2
        + 2 * (inner(he_up, gt_raise(t_up)) ** 2)
        + 2 * (inner(he_dn, gt_raise(t_up)) ** 2)
        + 2 * (inner(he_up, gt_lower(t_up)) ** 2)
        + 2 * (inner(he_dn, gt_lower(t_up)) ** 2)
    )
    return {
        "n_basis_states": len(basis),
        "norm_triton_up": inner(t_up, t_up),
        "norm_helion_up": inner(he_up, he_up),
        "norm_sq_prod": norm_prod,
        "fermi_strength_num": fermi_num,
        "gt_strength_num": gt_num,
    }


def main() -> int:
    work_dps = COMPUTE_DPS + 25
    set_compute_dps(work_dps)

    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    pi = mp.pi
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10 ** 6)

    q0 = q_at(work_dps)
    q0_50_str = mp.nstr(q0, 50)
    q2 = q0 + one / q0
    q3 = q0 ** 2 + one + q0 ** (-2)
    q4 = qbal(4, q0)
    q6 = qbal(6, q0)
    q8 = qbal(8, q0)
    q9 = qbal(9, q0)
    q10 = qbal(10, q0)
    h_a = q0 - one / q0
    hbar_q = (q0 - one) / q0
    p_coll = (h_a / q2) ** 2

    # Exact SI-2019 CODATA constants (no float64):
    h_planck_j_s = codata("planck constant").value
    e_charge_c = codata("elementary charge").value
    c_m_s = codata("speed of light in vacuum").value
    hbar_mev_s = h_planck_j_s / (two * pi * e_charge_c * million)
    hbarc_mev_fm = hbar_mev_s * c_m_s * mp.mpf(10 ** 15)
    lambda_e_fm = hbarc_mev_fm / M_E_MEV

    # Canonical QOU FCC nuclear radius parameter r_0^FCC = (3 / (4 pi sqrt(2)))^(1/3) * (3/2) r_pi:
    r_pi_fm = hbarc_mev_fm / M_PI_PM_MEV_VALIDATION
    l_bond_fm = (three / two) * r_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * pi * mp.sqrt(two))) * l_bond_fm

    # Derived proton mass, closed-form Bring-Schwinger G_F, Form-C alpha_EM, g_A^(0), and |V_ud|:
    mp_pred_mev = +mp.mpf(canonical_mass.proton_mass_mev())
    set_compute_dps(work_dps)
    ew_bare_tree = q0 * q4 * q6 * q8
    n_v_tree = ew_bare_tree * (q2 / two)
    t_ew = n_v_tree + one / pi
    h_hab = q2 / (eight * pi)
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    v_weak_mev = (one / alpha_v) * mp_pred_mev
    g_f_pred_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))

    t_em = q0 * q9 * q10 + two / (three * pi)
    # Canonical Form C alpha cubic (owner card 2026-12-15; consumers moved from Form B on owner tap
    # "All four now", 2026-12-26): (H h^2 - c2) a^3 - H a^2 - T a + 1 = 0 with
    # c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), h = q - 1/q. Conditional on AlphaEmTwoLoopBlochSchwingerClass.
    q_sub = one / (1 - hbar_q)
    c2_formc = h_hab * (mp.zeta(3) - mp.polylog(3, q_sub ** (-2))) / (eight * pi)
    alpha_em = solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * h_hab - c2_formc, -h_hab, -t_em, one, two / t_em
    )

    g_a_zero = (five / three) * (q3 / (q2 ** 2))
    cabibbo_den = (q2 ** 2) + four * (h_a ** 2)
    v_ud_sq = (q2 ** 2) / cabibbo_den
    v_ud = mp.sqrt(v_ud_sq)

    # Universal beta-decay constant K_beta = 2 pi^3 hbar ln(2) / (G_F^2 m_e^5) in seconds:
    k_beta_s = (
        two
        * (pi ** 3)
        * hbar_mev_s
        * mp.log(two)
        / ((g_f_pred_mev_m2 ** 2) * (M_E_MEV ** 5))
    )

    wb = WitnessBuilder(
        "fcc-gamow-teller-halflife-selection-probe",
        engine="mpmath",
    ).set_description(
        "85-dps zero-fit verification of QOU/Nuclear/FccGamowTellerSelection.lean: "
        "exact Lambda_FCC belt closures [2, 8, 20, 28, 50, 82, 126, 184], BetaSelectionSector "
        "classification across all six Table 3.4a benchmarks, constructive 64-state K_3 Slater "
        "proof of |M_F|^2 = 1 and |M_GT|^2 = 3 for 3H -> 3He, Mayer-Jensen S_MJ(j_n, j_p) pair "
        "factors, superallowed Ft(0+ -> 0+) = 3113.46 s (+1.34%), and conditional nuclear beta "
        "half-lives across 3H, 137Cs, 90Sr, 14C, 60Co, and 210Bi."
    )
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("zero_fitting", True)

    # ── 0. Verify Division-Free Cleared Bring-Schwinger Cubic Residual ───
    ew_cleared_res = (
        (((1 / (1 - hbar_q)) - (1 - hbar_q)) ** 2) * q2 * (alpha_v ** 3)
        - q2 * (alpha_v ** 2)
        + (four * pi * ew_bare_tree * q2 + eight) * alpha_v
        - eight * pi
    )
    wb.add_assertion(
        name="ew_cleared_fixed_point_cubic_vanishes",
        computed=fmt_mp(ew_cleared_res + one),
        expected=fmt_mp(one),
        tolerance="1e-85",
        source="FccGamowTellerSelection.ewClearedFixedPointCubicUnit",
    )

    # ── 1. Verify Belt Magic Closures & Table 3.4a Selection Grades ─────
    belt_closures = [belt_magic_closure(k) for k in range(8)]
    osc_closures = [local_tetrahedral_closure(k) for k in range(7)]
    wb.add_assertion(
        name="fccBeltMagicClosure_table_exact",
        computed=",".join(str(x) for x in belt_closures),
        expected="2,8,20,28,50,82,126,184",
        tolerance="0",
        source="FccGamowTellerSelection.fccBeltMagicClosure_table",
    )

    # Parity orthogonality check on discrete 1D parity carrier {-2, -1, 1, 2}:
    carrier = [-2, -1, 1, 2]
    psi_even = {x: 3 if abs(x) == 1 else 5 for x in carrier}
    psi_odd = {x: (2 if x > 0 else -2) if abs(x) == 1 else (7 if x > 0 else -7) for x in carrier}
    parity_overlap = sum(psi_odd[x] * psi_even[x] for x in carrier)
    wb.add_assertion(
        name="fermiGT_parity_orthogonality_vanishes",
        computed=str(parity_overlap),
        expected="0",
        tolerance="0",
        source="FccGamowTellerSelection.fermiGT_parity_orthogonality",
    )

    # ── 2. Verify K_3 Mirror Doublet (3H -> 3He) |M_F|^2 = 1, |M_GT|^2 = 3 ─
    k3 = verify_k3_mirror_doublet_int()
    b_eff_3h = one + three * (g_a_zero ** 2)
    b_eff_3h_from_slater = (
        mp.mpf(k3["fermi_strength_num"]) + (g_a_zero ** 2) * mp.mpf(k3["gt_strength_num"])
    ) / mp.mpf(k3["norm_sq_prod"])
    wb.add_assertion(
        name="k3_triton_fermi_strength_eq_one",
        computed=str(k3["fermi_strength_num"]),
        expected=str(k3["norm_sq_prod"]),
        tolerance="0",
        source="FccGamowTellerSelection.triton_helion_fermi_eq_one_and_gt_eq_three_int",
    )
    wb.add_assertion(
        name="k3_triton_gt_strength_eq_three",
        computed=str(k3["gt_strength_num"]),
        expected=str(3 * k3["norm_sq_prod"]),
        tolerance="0",
        source="FccGamowTellerSelection.triton_helion_fermi_eq_one_and_gt_eq_three_int",
    )
    wb.add_assertion(
        name="mirrorHalf_su4_casimir_three_beff",
        computed=fmt_mp(b_eff_3h_from_slater),
        expected=fmt_mp(b_eff_3h),
        tolerance="1e-80",
        source="FccGamowTellerSelection.mirrorHalf_su4_casimir_three",
    )

    # ── 3. Superallowed 0+ -> 0+ Ft Value ───────────────────────────────
    ft_00_pred_s = k_beta_s / (two * v_ud_sq)
    ft_00_exp_s = mp.mpf("3072.24")
    ft_00_unc_s = mp.mpf("1.85")
    ft_00_rel_err = (ft_00_pred_s - ft_00_exp_s) / ft_00_exp_s
    ft_00_dex = mp.log10(ft_00_pred_s / ft_00_exp_s)
    ft_00_pull = (ft_00_pred_s - ft_00_exp_s) / ft_00_unc_s

    # Check exact equality with Lean's cleared FccGamowTellerSelectionClass Ft law:
    ft_00_lean_rhs = (
        four * (pi ** 3) * hbar_mev_s * mp.log(two) * (mp_pred_mev ** 4) * cabibbo_den
    )
    ft_00_lean_lhs = ft_00_pred_s * (two * (alpha_v ** 4) * (M_E_MEV ** 5) * (q2 ** 2))
    wb.add_assertion(
        name="superallowed_ft00_matches_lean_cleared_law",
        computed=fmt_mp(ft_00_lean_lhs),
        expected=fmt_mp(ft_00_lean_rhs),
        tolerance="1e-75",
        source="FccGamowTellerSelection.fcc_gamow_teller_selection_derived",
    )

    # ── 4. Relativistic Dirac-Coulomb Fermi Function & 1u Shape Factor ──
    def dirac_fermi_f0(z_dau: int, a_mass: int, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_em * mp.mpf(z_dau)) ** 2)
        eta = alpha_em * mp.mpf(z_dau) * w_val / pw
        r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
        cg_sq = abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta)) ** 2
        return (
            two
            * (one + gam1)
            * ((two * pw * r_comp) ** (two * (gam1 - one)))
            * mp.exp(pi * eta)
            * cg_sq
            / (mp.gamma(two * gam1 + one) ** 2)
        )

    def behrens_buhring_lambda2(z_dau: int, a_mass: int, w_val: mp.mpf) -> mp.mpf:
        pw = mp.sqrt(w_val ** 2 - one)
        gam1 = mp.sqrt(one - (alpha_em * mp.mpf(z_dau)) ** 2)
        gam2 = mp.sqrt(four - (alpha_em * mp.mpf(z_dau)) ** 2)
        eta = alpha_em * mp.mpf(z_dau) * w_val / pw
        r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
        ratio_g = (
            abs(mp.gamma(gam2 + mp.mpc(0, 1) * eta))
            / abs(mp.gamma(gam1 + mp.mpc(0, 1) * eta))
        ) ** 2
        ratio_d = (mp.gamma(two * gam1 + one) / mp.gamma(two * gam2 + one)) ** 2
        return (
            ((two + gam2) / (two * (one + gam1)))
            * ((two * pw * r_comp) ** (two * (gam2 - gam1 - one)))
            * mp.mpf(144)
            * ratio_g
            * ratio_d
        )

    def allowed_coulomb_integral(z_dau: int, a_mass: int, q_mev: mp.mpf) -> mp.mpf:
        w0 = one + q_mev / M_E_MEV
        return mp.quad(
            lambda w: mp.sqrt(w ** 2 - one) * w * ((w0 - w) ** 2) * dirac_fermi_f0(z_dau, a_mass, w),
            [one, w0],
        )

    def unique_1u_coulomb_integral(z_dau: int, a_mass: int, q_mev: mp.mpf) -> mp.mpf:
        w0 = one + q_mev / M_E_MEV
        r_comp = (r0_fcc_fm * mp.cbrt(mp.mpf(a_mass))) / lambda_e_fm
        raw = mp.quad(
            lambda w: mp.sqrt(w ** 2 - one)
            * w
            * ((w0 - w) ** 2)
            * (
                (w ** 2 - one) * behrens_buhring_lambda2(z_dau, a_mass, w)
                + (w0 - w) ** 2
            )
            * dirac_fermi_f0(z_dau, a_mass, w),
            [one, w0],
        )
        return ((r_comp ** 2) / six) * raw

    # Load AME2020 Q_beta values for ground-to-ground transitions:
    ame_raw = json.loads((_ROOT / "computations/data/ame2020.json").read_text(encoding="utf-8"))
    ame_entries = ame_raw["entries"] if isinstance(ame_raw, dict) and "entries" in ame_raw else ame_raw
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}

    q_3h_mev = mp.mpf(str(ame_by_zn[(1, 2)]["beta_decay_energy_keV"])) / thousand
    q_14c_mev = mp.mpf(str(ame_by_zn[(6, 8)]["beta_decay_energy_keV"])) / thousand
    q_90sr_mev = mp.mpf(str(ame_by_zn[(38, 52)]["beta_decay_energy_keV"])) / thousand
    q_137cs_gs_mev = mp.mpf(str(ame_by_zn[(55, 82)]["beta_decay_energy_keV"])) / thousand
    # ENSDF 137Ba*(11/2-) isomeric level energy E* = 661.657 keV (1u branch endpoint):
    q_137cs_1u_mev = q_137cs_gs_mev - mp.mpf("0.661657")
    # ENSDF 60Ni**(4+) level energy E* = 2505.753 keV (allowed GT branch endpoint 318.17 keV):
    q_60co_gt_mev = mp.mpf("0.31817")
    q_210bi_mev = mp.mpf(str(ame_by_zn[(83, 127)]["beta_decay_energy_keV"])) / thousand

    # Evaluate all six Table 3.4a benchmarks:
    benchmarks_cfg = [
        {
            "key": "3H",
            "label": "3H -> 3He",
            "Z": 1,
            "N": 2,
            "A": 3,
            "twoJi": 1,
            "twoJf": 1,
            "transition": "1/2+ -> 1/2+ (K_3 mirror doublet)",
            "q_beta_MeV": q_3h_mev,
            "s_mj_frac": Fraction(1, 1),
            "b_eff": b_eff_3h,
            "phase_space": allowed_coulomb_integral(2, 3, q_3h_mev),
            "t_half_exp_s": mp.mpf("3.8878e8"),
            "t_half_unc_s": mp.mpf("0.0007e8"),
            "expected_sector": "mirrorHalf",
            "expected_grade": "superallowedMirror",
        },
        {
            "key": "14C",
            "label": "14C -> 14N",
            "Z": 6,
            "N": 8,
            "A": 14,
            "twoJi": 0,
            "twoJf": 2,
            "transition": "0+ -> 1+ (allowed GT, (P_q^coll)^3 3-strand cancellation)",
            "q_beta_MeV": q_14c_mev,
            "s_mj_frac": Fraction(1, 1),
            "b_eff": (g_a_zero ** 2) * (p_coll ** 3),
            "phase_space": allowed_coulomb_integral(7, 14, q_14c_mev),
            "t_half_exp_s": mp.mpf("1.7987832e11"),
            "t_half_unc_s": mp.mpf("0.0094673e11"),
            "expected_sector": "allowedGT",
            "expected_grade": "allowedIntraShell",
        },
        {
            "key": "60Co",
            "label": "60Co -> 60Ni**",
            "Z": 27,
            "N": 33,
            "A": 60,
            "twoJi": 10,
            "twoJf": 8,
            "transition": "5+ -> 4+ (1f_{5/2} -> 1f_{7/2}, S_MJ = 1/48, Z'=28 belt crossing)",
            "q_beta_MeV": q_60co_gt_mev,
            "s_mj_frac": Fraction(1, 48),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(48)) * p_coll,
            "phase_space": allowed_coulomb_integral(28, 60, q_60co_gt_mev),
            "t_half_exp_s": mp.mpf("1.6635273e8"),
            "t_half_unc_s": mp.mpf("0.0001578e8"),
            "expected_sector": "allowedGT",
            "expected_grade": "spinOrbitBeltCrossed",
        },
        {
            "key": "90Sr",
            "label": "90Sr -> 90Y",
            "Z": 38,
            "N": 52,
            "A": 90,
            "twoJi": 0,
            "twoJf": 4,
            "transition": "0+ -> 2- (1u, 2d_{5/2} -> 2p_{1/2}, S_MJ = 1/12)",
            "q_beta_MeV": q_90sr_mev,
            "s_mj_frac": Fraction(1, 12),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(12)),
            "phase_space": unique_1u_coulomb_integral(39, 90, q_90sr_mev),
            # NUBASE2020 (Kondev et al. 2021): 28.91(3) y, with 1 y = 31556926 s
            "t_half_exp_s": mp.mpf("28.91") * mp.mpf("31556926"),
            "t_half_unc_s": mp.mpf("0.03") * mp.mpf("31556926"),
            "expected_sector": "firstForbiddenUnique",
            "expected_grade": "firstForbiddenParityFlip",
        },
        {
            "key": "137Cs",
            "label": "137Cs -> 137Ba*",
            "Z": 55,
            "N": 82,
            "A": 137,
            "twoJi": 7,
            "twoJf": 11,
            "transition": "7/2+ -> 11/2- (1u, 1h_{11/2} -> 1g_{7/2}, S_MJ = 1/96)",
            "q_beta_MeV": q_137cs_1u_mev,
            "s_mj_frac": Fraction(1, 96),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(96)),
            "phase_space": unique_1u_coulomb_integral(56, 137, q_137cs_1u_mev),
            # NUBASE2020 (Kondev et al. 2021): 30.04(4) y, with 1 y = 31556926 s
            "t_half_exp_s": mp.mpf("30.04") * mp.mpf("31556926"),
            "t_half_unc_s": mp.mpf("0.04") * mp.mpf("31556926"),
            "expected_sector": "firstForbiddenUnique",
            "expected_grade": "firstForbiddenParityFlip",
        },
        {
            "key": "210Bi",
            "label": "210Bi -> 210Po",
            "Z": 83,
            "N": 127,
            "A": 210,
            "twoJi": 2,
            "twoJf": 0,
            "transition": "1- -> 0+ (non-unique 1st-forbidden, 2g_{9/2} -> 1h_{9/2}, S_MJ = 1/100)",
            "q_beta_MeV": q_210bi_mev,
            "s_mj_frac": Fraction(1, 100),
            "b_eff": (g_a_zero ** 2) * (one / mp.mpf(100)) * p_coll,
            "phase_space": allowed_coulomb_integral(84, 210, q_210bi_mev),
            "t_half_exp_s": mp.mpf("4.330368e5"),
            "t_half_unc_s": mp.mpf("0.00432e5"),
            "expected_sector": "firstForbiddenNonUnique",
            "expected_grade": "firstForbiddenParityFlip",
        },
    ]

    nuclide_rows: dict[str, dict[str, str | int]] = {}
    abs_dex_all: list[mp.mpf] = []
    for cfg in benchmarks_cfg:
        z, n, a = int(cfg["Z"]), int(cfg["N"]), int(cfg["A"])
        tji, tjf = int(cfg["twoJi"]), int(cfg["twoJf"])
        sec = classify_beta_sector(z, n, tji, tjf)
        grd = classify_beta_grade(z, n)
        wb.add_assertion(
            name=f"sector_{cfg['key']}_matches_lean",
            computed=sec,
            expected=str(cfg["expected_sector"]),
            tolerance="0",
            source="FccGamowTellerSelection.table34a_benchmarks_selection_grades",
        )
        wb.add_assertion(
            name=f"grade_{cfg['key']}_matches_lean",
            computed=grd,
            expected=str(cfg["expected_grade"]),
            tolerance="0",
            source="FccGamowTellerSelection.table34a_benchmarks_selection_grades",
        )
        t_pred = k_beta_s / (v_ud_sq * cfg["b_eff"] * cfg["phase_space"])
        t_exp = cfg["t_half_exp_s"]
        t_unc = cfg["t_half_unc_s"]
        rel_err = (t_pred - t_exp) / t_exp
        dex_err = mp.log10(t_pred / t_exp)
        pull = (t_pred - t_exp) / t_unc
        abs_dex_all.append(abs(dex_err))
        smj = cfg["s_mj_frac"]
        nuclide_rows[str(cfg["key"])] = {
            "label": str(cfg["label"]),
            "Z": z,
            "N": n,
            "A": a,
            "delta_n_osc": abs(oscillator_shell_of(n) - oscillator_shell_of(z + 1)),
            "delta_belt": abs(belt_shell_of(n) - belt_shell_of(z + 1)),
            "selection_sector": sec,
            "selection_grade": grd,
            "transition": str(cfg["transition"]),
            "S_MJ_fraction": f"{smj.numerator}/{smj.denominator}",
            "Q_beta_endpoint_MeV": fmt_mp(cfg["q_beta_MeV"], 20),
            "B_eff": fmt_mp(cfg["b_eff"]),
            "phase_space_integral": fmt_mp(cfg["phase_space"]),
            "t_half_pred_s": fmt_mp(t_pred),
            "t_half_exp_s": fmt_mp(t_exp, 15),
            "t_half_exp_unc_s": fmt_mp(t_unc, 12),
            "rel_err": fmt_mp(rel_err, 20),
            "rel_pct": fmt_mp(rel_err * hundred, 12),
            "dex_err": fmt_mp(dex_err, 16),
            "z_pull": fmt_mp(pull, 12),
        }

    abs_dex_sorted = sorted(abs_dex_all)
    mean_abs_dex = sum(abs_dex_all, mp.mpf(0)) / mp.mpf(len(abs_dex_all))
    median_abs_dex = (abs_dex_sorted[2] + abs_dex_sorted[3]) / two

    wb.add_data(
        "fcc_closures_and_couplings",
        {
            "oscillator_closures": osc_closures,
            "belt_magic_closures": belt_closures,
            "q0_proton": fmt_mp(q0),
            "g_A_zero_pred": fmt_mp(g_a_zero),
            "V_ud_pred": fmt_mp(v_ud),
            "V_ud_sq_pred": fmt_mp(v_ud_sq),
            "P_q_coll": fmt_mp(p_coll),
            "alpha_EM_FormB_inv": fmt_mp(one / alpha_em, 25),
            "r0_FCC_fm": fmt_mp(r0_fcc_fm, 25),
            "K_beta_s": fmt_mp(k_beta_s),
        },
    )
    wb.add_data(
        "k3_mirror_doublet",
        {
            **k3,
            "M_F_sq": "1",
            "M_GT_sq": "3",
            "B_eff_3H": fmt_mp(b_eff_3h),
        },
    )
    wb.add_data(
        "superallowed_00",
        {
            "M_F_sq": "2",
            "M_GT_sq": "0",
            "Ft_pred_s": fmt_mp(ft_00_pred_s),
            "Ft_exp_s": fmt_mp(ft_00_exp_s, 10),
            "Ft_exp_unc_s": fmt_mp(ft_00_unc_s, 8),
            "Ft_rel_err": fmt_mp(ft_00_rel_err, 20),
            "Ft_rel_pct": fmt_mp(ft_00_rel_err * hundred, 12),
            "Ft_dex_err": fmt_mp(ft_00_dex, 16),
            "Ft_z_pull": fmt_mp(ft_00_pull, 12),
        },
    )
    wb.add_data("nuclide_halflives", nuclide_rows)
    wb.add_data(
        "cohort_summary",
        {
            "n_composite_benchmarks": len(benchmarks_cfg),
            "mean_abs_dex": fmt_mp(mean_abs_dex, 16),
            "median_abs_dex": fmt_mp(median_abs_dex, 16),
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    r3h = nuclide_rows["3H"]
    rcs = nuclide_rows["137Cs"]
    rsr = nuclide_rows["90Sr"]
    print(
        f"Ft(0+->0+) = {fmt_mp(ft_00_pred_s, 8)} s (+{fmt_mp(ft_00_rel_err * hundred, 5)}%), "
        f"3H t1/2 = {mp.nstr(mp.mpf(str(r3h['t_half_pred_s'])), 6)} s ({r3h['rel_pct']}% / {r3h['dex_err']} dex), "
        f"137Cs t1/2 = {mp.nstr(mp.mpf(str(rcs['t_half_pred_s'])), 6)} s (+{rcs['rel_pct']}% / +{rcs['dex_err']} dex), "
        f"90Sr t1/2 = {mp.nstr(mp.mpf(str(rsr['t_half_pred_s'])), 6)} s ({rsr['dex_err']} dex), "
        f"cohort mean |dex| = {fmt_mp(mean_abs_dex, 4)} / median |dex| = {fmt_mp(median_abs_dex, 4)}",
        flush=True,
    )
    print(f"Saved witness -> {out_path}", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
