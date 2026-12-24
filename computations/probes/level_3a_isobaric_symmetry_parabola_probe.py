#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of Level-3A two-row T(T+1) isobaric parabola & FccPauliKineticSym.
"""
level_3a_isobaric_symmetry_parabola_probe.py — 85-dps proton-pinned benchmark of the
Level-3A Convention-D two-row [3A - k, k] (k = 3A/2 - T) Casimir difference, ballot
completeness, writhe / (3A(3A - 1)) scaling, and FccPauliKineticSym Weyl Fermi kinetic
symmetry slope across 2,542 AME2020 nuclides, 153 heavy isobaric chains (A >= 100), and
1,009 composite beta-minus transitions (beans qou-tcl2, qou-o8lo; epics qou-tcl0, qou-myts).

WHAT IS PROVED IN LEAN (`QOU/Nuclear/Level3ATwoRowIsobaricParabola.lean`, `0 sorry`, `0 R/C`,
plus `QOU/Transcendental/Nuclear/FccPauliKineticSymReal.lean`, `outside boundary: 0`)
-------------------------------------------------------------------------------------
1. Exact `[3A - k, k]` (`2k = 3A - 2T`) Casimir difference over `[CommRing R]`:
   - `twoRowContentTwo_eq_cellContent_sum`: bridges `(N - k)(N - k - 1) + k(k - 3)` directly
     to `OcneanuWeightBranching.twoRow` (`HoefsmitRep.cellContent`).
   - `fermionicContent_diff_level3A_cleared`: whenever `2k = 3A - 2T` and `2k_0 = 3A - 2T_0`,
     `c_ferm(lambda_T) - c_ferm(lambda_0) = -T(T + 1) + T_0(T_0 + 1)` (`-T(T + 1)` at even-A
     singlet `T_0 = 0`; `-T(T + 1) + 3/4` at odd-A minimal doublet `T_0 = 1/2`).
   - `isobaric_casimir_second_diff_flank_and_cusp`: on the lowest block `2T = |N - Z|`,
     `-4 T(T + 1) = -(N - Z)^2 - 2|N - Z|`, with discrete isobaric second difference `-8`
     (`Delta^2[-T(T + 1)] = -2`) on both flanks `|d| >= 2` and `-16` (`-4`) at `N = Z`.
2. Convention-D active block count & ballot completeness (`qou-tcl2`):
   - `activeTwoRowBlockCount`: `floor(3A/2) + 1` active two-row blocks (`19` at `A = 12` vs
     `p(36) = 17,977` unrestricted partitions).
   - `sum_spinMult_mul_twoRowDim_eq_two_pow`: `sum_{k=0}^{floor(3A/2)} (3A - 2k + 1) d(3A, k) = 2^{3A}`
     (`2^{36} = 68,719,476,736` at `A = 12`).
3. `writhe / (3A(3A - 1))` scaling & Casimir-multiplicity unification (`qou-o8lo`):
   - `writhe_scaled_casimir_diff_units` & `level3A_writhe_regime_bounds`: exact `Theta(1/A)`
     cleared bounds across `e in {0, A - 1, 6A, 3A(3A - 1)}`.
   - `casimir_two_over_3A_eq_multiplicity_add_cusp_cleared`: `2 T(T + 1) / (3A) = (N - Z)^2 / (6A) + |N - Z| / (3A)`.
4. `FccPauliKineticSym` — discrete `Lambda_FCC` 4-colouring, `L^1` shells & Weyl kinetic slope:
   - `fccModTwoCoset_mem_fourCosets` & `fcc_nearest_neighbor_proper_coloring`: the 4 even-parity
     `mod 2` cosets `{(0,0,0), (1,1,0), (0,1,1), (1,0,1)}` index `(p_up, p_dn, n_up, n_dn)` at
     index `[Z^3 : Lambda_FCC] = 2` (`rho_0 = 1 / (2 lambda_bar_pi^3)`, Wigner-Seitz
     `r_0 = (3 / (2*pi))^{1/3} lambda_bar_pi = 1.10503 fm`) and properly 4-colour every
     nearest-neighbour contact `dx^2 + dy^2 + dz^2 = 2`.
   - `three_mul_tetrahedralL1ShellCumul` & `tetrahedralL1ShellCumul_magic_closures`:
     `sum_{k=0}^N (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3) / 3 in {2, 8, 20, 40, 70, 112, 168}`.
   - `fccPauliKineticSym_cube_cleared` & `FccPauliKineticSymReal.fccPauliKineticSym_real_package`:
     `a_sym^kin = (1/6) (3*pi^2/4)^{2/3} m_pi^2 / m_p = 13.14258 MeV` (`CAL-2` `m_p` + `CAL-3`
     `m_pi` only), restoring the full `~27-29 MeV` symmetry slope (`a_sym^pot + a_sym^kin`) across
     `A = 6..238`, preserving `97.5%-99.8%` exothermic signs on composite and heavy `beta^-`
     emitters, and cutting composite `Q_beta` median error from `59.9%` to `44.9%` (`30.5%` on
     `B_ruled_em_MeV` + Level-3A + `FccPauliKineticSym`).

STRICT ANTI-FIT & PRECISION DISCIPLINE
--------------------------------------
- Strictly proton-pinned (`q_at(95)`, `85 dps` output, `physical_proton` in `q0_anchor_manifest.json`).
- Zero `float64` entry points (`mpmath.mpf` + exact Python `int` end-to-end).
- Zero fitted parameters (`CAL-1` `m_e`, `CAL-2` proton `q_0`, `CAL-3` `m_pi` only).
"""
from __future__ import annotations

from collections import defaultdict
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _p in (COMP / "substrate", COMP):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
import coulomb_energy as ce  # noqa: E402
from q_parameter import q_at  # noqa: E402
import tetrahedral_3d_simplicial_binding as t3d  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402


def _comb_int(n: int, k: int) -> int:
    """Exact arbitrary-precision integer binomial C(n, k)."""
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    acc = 1
    for idx in range(1, k + 1):
        acc = (acc * (n - k + idx)) // idx
    return acc


def two_row_dim(n_str: int, k: int) -> int:
    """Ballot dimension d(N, k) = C(N, k) - C(N, k - 1) (`IsospinWeightMultiplicity.twoRowDim`)."""
    return _comb_int(n_str, k) - (0 if k == 0 else _comb_int(n_str, k - 1))


def fermionic_two_col_content_two(n_str: int, k: int) -> int:
    """2 * c_ferm([N - k, k]) = -((N - k)(N - k - 1) + k(k - 3))."""
    m = n_str - k
    return -(m * (m - 1) + k * (k - 3))


def casimir_diff_from_min(z: int, n: int) -> mp.mpf:
    """Exact T(T + 1) - T_min(T_min + 1) on lowest block 2T = |N - Z|, 2T_min = A mod 2."""
    a = z + n
    t = abs(n - z)
    t0 = a % 2
    return mp.mpf(t * (t + 2) - t0 * (t0 + 2)) / mp.mpf(4)


def ln_weight_drop(z: int, n: int) -> mp.mpf:
    """Exact log-multiplicity drop ln C(3A, floor(3A/2)) - ln C(3A, Z + 2N) >= 0."""
    a = z + n
    n3 = 3 * a
    c_mid = _comb_int(n3, n3 // 2)
    c_zn = _comb_int(n3, z + 2 * n)
    return mp.log(mp.mpf(c_mid)) - mp.log(mp.mpf(c_zn))


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    return mp.fsum(xs) / mp.mpf(len(xs))


def _median(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    cnt = len(s)
    mid = cnt // 2
    if cnt % 2 == 1:
        return s[mid]
    return (s[mid - 1] + s[mid]) / mp.mpf(2)


def _partition_count_int(n: int) -> int:
    """Exact unrestricted partition count p(n) via dynamic programming."""
    dp = [0] * (n + 1)
    dp[0] = 1
    for part in range(1, n + 1):
        for s in range(part, n + 1):
            dp[s] += dp[s - part]
    return dp[n]


def tetrahedral_l1_shell_cumul(n_sh: int) -> int:
    """Exact cumulative count sum_{k=0}^N (k + 1)(k + 2) = (N + 1)(N + 2)(N + 3) // 3."""
    return sum((k + 1) * (k + 2) for k in range(n_sh + 1))


def main() -> int:
    set_compute_dps(85)
    with mp.workdps(95):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)
        hundred = mp.mpf(100)
        kilo = mp.mpf(1000)

        q0 = q_at(95)
        m_e = mp.mpf(str(M_E_MEV))
        m_p, m_n = proton_neutron_mass_mev()
        m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c = ce.HBAR_C_MEV_FM
        hbar_q0 = one - one / q0
        ln_q0 = mp.log(q0)

        # Zero-fit corpus energy & length scales (CAL-1 m_e, CAL-2 m_p, CAL-3 m_pi ONLY)
        e0_tower_mev = m_e / (hbar_q0**2)
        alpha_8g_mev = m_e * mp.mpf(8) * mp.catalan
        kappa_8g_mev = two * alpha_8g_mev * ln_q0
        kappa_e0_mev = two * e0_tower_mev * ln_q0
        c_arm_b_factor = (two / three) ** (one / three)

        # FccPauliKineticSym scales at conditional a_grid = lambda_bar_pi = hbar*c / m_pi
        lam_pi_fm = hbar_c / m_pi
        rho_0_fm3 = one / (two * (lam_pi_fm**3))
        r0_fcc_fm = (three / (two * mp.pi)) ** (one / three) * lam_pi_fm
        c_ws_factor = lam_pi_fm / r0_fcc_fm  # (2*pi/3)^{1/3}
        u_fermi = (three * (mp.pi**2) / four) ** (one / three)
        eps_fermi_mev = ((u_fermi * m_pi) ** 2) / (two * m_p)
        a_sym_kin_mev = eps_fermi_mev / three
        cube_lhs = mp.mpf(384) * ((a_sym_kin_mev * m_p) ** 3)
        cube_rhs = (mp.pi**4) * (m_pi**6)
        cube_rel_residual = abs(cube_lhs - cube_rhs) / cube_rhs

        ev = t3d.TetrahedralSimplicialEvaluator(q0, m_e, m_p, max_a=275)

        # ── Part 1: Verify exact Lean algebraic & combinatorial identities ──
        casimir_identities_ok = True
        burnside_two_pow_ok = True
        writhe_bounds_ok = True
        casimir_mult_unif_ok = True

        for a_val in range(1, 85):
            n3 = 3 * a_val
            t0 = n3 % 2
            k0 = (n3 - t0) // 2
            for k in range(0, n3 // 2 + 1):
                t = n3 - 2 * k
                lhs = 2 * (
                    fermionic_two_col_content_two(n3, k)
                    - fermionic_two_col_content_two(n3, k0)
                )
                rhs = -(t * (t + 2)) + t0 * (t0 + 2)
                if lhs != rhs:
                    casimir_identities_ok = False
                if 3 * a_val * t * (t + 2) - 3 * a_val * (t * t) != 6 * a_val * t:
                    casimir_mult_unif_ok = False

            tot_states = sum(
                (n3 - 2 * k + 1) * two_row_dim(n3, k)
                for k in range(0, n3 // 2 + 1)
            )
            if tot_states != (1 << n3):
                burnside_two_pow_ok = False

            if a_val >= 2:
                denom = n3 * (n3 - 1)
                if not (denom <= 18 * a_val * (a_val - 1) < 2 * denom):
                    writhe_bounds_ok = False
                if not (4 * denom < 36 * a_val * a_val):
                    writhe_bounds_ok = False

        def _neg_cas4(d_int: int) -> int:
            ad = abs(d_int)
            return -(ad * (ad + 2))

        flank_and_cusp_ok = (
            all(
                _neg_cas4(d_v + 2) - 2 * _neg_cas4(d_v) + _neg_cas4(d_v - 2) == -8
                for d_v in list(range(-60, -1)) + list(range(2, 61))
            )
            and (_neg_cas4(2) - 2 * _neg_cas4(0) + _neg_cas4(-2) == -16)
        )

        # Verify Lambda_FCC parity 4-colouring across 275 sites & all K_4 tetrahedra at A = 238
        four_cosets = {(0, 0, 0), (1, 1, 0), (0, 1, 1), (1, 0, 1)}
        fcc_pts = ev._fcc_pts
        fcc_coset_mem_ok = all(
            ((x + y + z) % 2 == 0) and ((x % 2, y % 2, z % 2) in four_cosets)
            for x, y, z in fcc_pts
        )
        comp_238 = ev.complex_for_a(238)
        fcc_nn_coloring_ok = all(
            (fcc_pts[u][0] % 2, fcc_pts[u][1] % 2, fcc_pts[u][2] % 2)
            != (fcc_pts[v][0] % 2, fcc_pts[v][1] % 2, fcc_pts[v][2] % 2)
            for u, v, _ce in comp_238["edge_caps"]
        )
        fcc_tet_quartet_ok = all(
            len({
                (fcc_pts[idx][0] % 2, fcc_pts[idx][1] % 2, fcc_pts[idx][2] % 2)
                for idx in (i0, i1, i2, i3)
            }) == 4
            for i0, i1, i2, i3, _ct in comp_238["tet_caps"]
        )
        l1_shell_closures = [tetrahedral_l1_shell_cumul(k) for k in range(7)]
        l1_shell_poly_ok = (
            l1_shell_closures == [2, 8, 20, 40, 70, 112, 168]
            and all(
                3 * tetrahedral_l1_shell_cumul(n_s) == (n_s + 1) * (n_s + 2) * (n_s + 3)
                for n_s in range(51)
            )
        )

        c12_active_blocks = (3 * 12) // 2 + 1
        c12_unrestricted_p36 = _partition_count_int(36)
        c12_state_sum = sum(
            (36 - 2 * k + 1) * two_row_dim(36, k) for k in range(c12_active_blocks)
        )

        # Measure combined symmetry slope a_sym^pot(A) + a_sym^kin across A = 6..238
        symmetry_slope_ladder: list[dict] = []
        for a_rep, z_rep in [
            (6, 2), (12, 4), (16, 6), (40, 18), (90, 40),
            (120, 50), (160, 66), (208, 82), (238, 92),
        ]:
            b_sym = ev.evaluate(a_rep // 2, a_rep // 2)["b_strong_MeV"]
            b_asym = ev.evaluate(z_rep, a_rep - z_rep)["b_strong_MeV"]
            nz_rep = (a_rep - z_rep) - z_rep
            a_pot = (b_sym - b_asym) / (mp.mpf(nz_rep * nz_rep) / mp.mpf(a_rep))
            symmetry_slope_ladder.append({
                "A": a_rep,
                "Z_ref": z_rep,
                "N_minus_Z": nz_rep,
                "a_sym_pot_MeV": fmt(a_pot),
                "a_sym_kin_MeV": fmt(a_sym_kin_mev),
                "a_sym_total_MeV": fmt(a_pot + a_sym_kin_mev),
            })

        # ── Part 2: Load AME2020 nuclides, heavy isobars (A >= 100), & Table 3.4b Q_beta ──
        ame_raw = json.loads((COMP / "data" / "ame2020.json").read_text())
        ame_entries = (
            ame_raw
            if isinstance(ame_raw, list)
            else next(v for v in ame_raw.values() if isinstance(v, list))
        )
        mt_raw = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
        mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_raw["data"]["rows"]}

        nuclides: list[dict] = []
        isobars: dict[int, list[dict]] = defaultdict(list)
        seen_zn: set[tuple[int, int]] = set()
        for e in ame_entries:
            z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
            if (z, n) in seen_zn:
                continue
            seen_zn.add((z, n))
            if (
                a >= 2
                and not e.get("binding_energy_per_A_estimated")
                and e.get("binding_energy_per_A_keV") is not None
            ):
                b_ame = mp.mpf(str(e["binding_energy_per_A_keV"])) * mp.mpf(a) / kilo
                if b_ame > 0 and (z, n) in mt_by_zn:
                    r3 = ev.evaluate(z, n)
                    m_atom_ame = mp.mpf(z) * (m_p + m_e) + mp.mpf(n) * m_n - b_ame
                    c_arm_a_c1 = ce.coulomb_energy_mev(z, a, "derived", cell="one")
                    c_arm_q0sq = ce.coulomb_energy_mev(z, a, "derived", cell="q0sq")
                    b_ruled_pure = mp.mpf(str(mt_by_zn[(z, n)]["B_ruled_MeV"]))
                    rec = {
                        "Z": z,
                        "N": n,
                        "A": a,
                        "b_ame": b_ame,
                        "m_atom_ame": m_atom_ame,
                        "r3": r3,
                        "b_pred_prod": mp.mpf(str(mt_by_zn[(z, n)]["B_pred_MeV"])),
                        "b_ruled_em": b_ruled_pure - c_arm_a_c1,
                        "b_ruled_em_q0sq": mp.mpf(str(mt_by_zn[(z, n)]["B_ruled_em_MeV"])),
                        "c_arm_a": c_arm_a_c1,
                        "c_arm_q0sq": c_arm_q0sq,
                        "c_diff": casimir_diff_from_min(z, n),
                        "ln_wt_drop": ln_weight_drop(z, n),
                    }
                    nuclides.append(rec)
                    if a >= 10:
                        isobars[a].append(rec)

        nuc_by_zn = {(r["Z"], r["N"]): r for r in nuclides}

        # Exact Table 3.4b composite Q_beta filter (1,009 transitions, A >= 2)
        beta_transitions: list[dict] = []
        seen_beta: set[tuple[int, int]] = set()
        q_thresh = mp.mpf("0.01")
        for e in ame_entries:
            z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
            if a < 2 or (z, n) in seen_beta:
                continue
            if (
                e.get("beta_decay_energy_estimated")
                or e.get("beta_decay_energy_keV") is None
            ):
                continue
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / kilo
            if q_exp <= q_thresh:
                continue
            if (z, n) not in nuc_by_zn or (z + 1, n - 1) not in nuc_by_zn:
                continue
            seen_beta.add((z, n))
            beta_transitions.append({"Z": z, "N": n, "A": a, "q_exp": q_exp})

        heavy_isobar_a = sorted(
            a_v for a_v, lst in isobars.items() if a_v >= 100 and len(lst) >= 5
        )

        eval_cache: dict[tuple[str, int, int], mp.mpf] = {}

        def eval_arm_binding(arm_id: str, z: int, n: int) -> mp.mpf:
            key = (arm_id, z, n)
            cached = eval_cache.get(key)
            if cached is not None:
                return cached
            rec = nuc_by_zn[(z, n)]
            a = z + n
            a_mp = mp.mpf(a)
            r3 = rec["r3"]
            c_diff = rec["c_diff"]
            ln_drop = rec["ln_wt_drop"]
            c_a = rec["c_arm_a"]
            nz_mp = mp.mpf(n - z)
            nz2_over_a = (nz_mp * nz_mp) / a_mp
            cas4_over_a = (four * c_diff) / a_mp
            delta = nz_mp / a_mp
            weyl_kin = (
                (three / five)
                * eps_fermi_mev
                * a_mp
                * (one / two)
                * (
                    (one + delta) ** (five / three)
                    + (one - delta) ** (five / three)
                    - two
                )
            )
            n3_denom = mp.mpf((3 * a) * (3 * a - 1))

            if arm_id == "prod_1d_ruled_em_no_sym":
                val = rec["b_ruled_em"]
            elif arm_id == "prod_3d_cas_baseline":
                val = r3["b_pred_cas_MeV"]
            elif arm_id == "prod_3d_beta_baseline":
                val = r3["b_pred_beta_MeV"]
            elif arm_id == "prod_3d_cas_plus_writhe_efcc_k8g":
                val = (
                    r3["b_pred_cas_MeV"]
                    - kappa_8g_mev * mp.mpf(int(r3["E"])) / n3_denom * two * c_diff
                )
            elif arm_id == "prod_3d_cas_plus_mult_lnc_a8g":
                val = r3["b_pred_cas_MeV"] - alpha_8g_mev * ln_drop
            elif arm_id == "strong3d_coulA_no_kin":
                val = r3["b_strong_MeV"] - c_a
            elif arm_id == "strong3d_coulB_no_kin":
                val = r3["b_strong_MeV"] - c_arm_b_factor * c_a
            elif arm_id == "strong3d_coulA_fcc_pauli_kin_nz2":
                val = r3["b_strong_MeV"] - c_a - a_sym_kin_mev * nz2_over_a
            elif arm_id == "strong3d_coulA_fcc_pauli_kin_weyl":
                val = r3["b_strong_MeV"] - c_a - weyl_kin
            elif arm_id == "strong3d_coulA_fcc_pauli_kin_cas":
                val = r3["b_strong_MeV"] - c_a - a_sym_kin_mev * cas4_over_a
            elif arm_id == "strong3d_coulB_fcc_pauli_kin_nz2":
                val = (
                    r3["b_strong_MeV"]
                    - c_arm_b_factor * c_a
                    - a_sym_kin_mev * nz2_over_a
                )
            elif arm_id == "strong3d_coulB_fcc_pauli_kin_cas":
                val = (
                    r3["b_strong_MeV"]
                    - c_arm_b_factor * c_a
                    - a_sym_kin_mev * cas4_over_a
                )
            elif arm_id == "strong3d_coulWS_fcc_pauli_kin_cas":
                val = (
                    r3["b_strong_MeV"]
                    - c_ws_factor * c_a
                    - a_sym_kin_mev * cas4_over_a
                )
            elif arm_id == "ruled1d_em_level3A_e0_plus_fcc_pauli_kin":
                val = (
                    rec["b_ruled_em"]
                    - (e0_tower_mev / six) * cas4_over_a
                    - a_sym_kin_mev * nz2_over_a
                )
            elif arm_id == "strong3d_coulQ0sq_no_kin":
                val = r3["b_strong_MeV"] - rec["c_arm_q0sq"]
            elif arm_id == "strong3d_coulQ0sq_fcc_pauli_kin_nz2":
                val = r3["b_strong_MeV"] - rec["c_arm_q0sq"] - a_sym_kin_mev * nz2_over_a
            elif arm_id == "prod_bpred_q0sq_no_kin":
                val = rec["b_pred_prod"]
            elif arm_id == "prod_bpred_q0sq_fcc_pauli_kin_nz2":
                val = rec["b_pred_prod"] - a_sym_kin_mev * nz2_over_a
            else:
                raise ValueError(f"Unknown arm: {arm_id}")
            eval_cache[key] = val
            return val

        arm_ids = [
            "prod_1d_ruled_em_no_sym",
            "prod_3d_cas_baseline",
            "prod_3d_beta_baseline",
            "prod_3d_cas_plus_writhe_efcc_k8g",
            "prod_3d_cas_plus_mult_lnc_a8g",
            "strong3d_coulA_no_kin",
            "strong3d_coulB_no_kin",
            "strong3d_coulA_fcc_pauli_kin_nz2",
            "strong3d_coulA_fcc_pauli_kin_weyl",
            "strong3d_coulA_fcc_pauli_kin_cas",
            "strong3d_coulB_fcc_pauli_kin_nz2",
            "strong3d_coulB_fcc_pauli_kin_cas",
            "strong3d_coulWS_fcc_pauli_kin_cas",
            "ruled1d_em_level3A_e0_plus_fcc_pauli_kin",
            "strong3d_coulQ0sq_no_kin",
            "strong3d_coulQ0sq_fcc_pauli_kin_nz2",
            "prod_bpred_q0sq_no_kin",
            "prod_bpred_q0sq_fcc_pauli_kin_nz2",
        ]

        q_free_n = m_n - m_p - m_e
        ten_15 = mp.mpf(10) ** 15
        arm_summaries: dict[str, dict] = {}

        for arm_id in arm_ids:
            rels_all: list[mp.mpf] = []
            rels_heavy150: list[mp.mpf] = []
            signed_heavy150: list[mp.mpf] = []
            for rec in nuclides:
                z, n, a = rec["Z"], rec["N"], rec["A"]
                bp = eval_arm_binding(arm_id, z, n)
                diff = bp - rec["b_ame"]
                rel = abs(diff) / rec["b_ame"]
                rels_all.append(rel)
                if a >= 150 and (n - z) >= 20:
                    rels_heavy150.append(rel)
                    signed_heavy150.append(diff)

            dz_signed: list[mp.mpf] = []
            dz_abs: list[mp.mpf] = []
            centered_isobar_errs: list[mp.mpf] = []
            for a_v in heavy_isobar_a:
                lst = isobars[a_v]
                exp_min = min(lst, key=lambda r: r["m_atom_ame"])
                z_exp = exp_min["Z"]
                b_exp_0 = exp_min["b_ame"]
                pred_min = min(
                    lst,
                    key=lambda r: mp.mpf(r["Z"]) * (m_p + m_e)
                    + mp.mpf(r["N"]) * m_n
                    - eval_arm_binding(arm_id, r["Z"], r["N"]),
                )
                z_pred = pred_min["Z"]
                dz_signed.append(mp.mpf(z_pred - z_exp))
                dz_abs.append(mp.mpf(abs(z_pred - z_exp)))
                b_mod_0 = eval_arm_binding(arm_id, z_exp, a_v - z_exp)
                for r in lst:
                    if r["Z"] != z_exp:
                        b_mod = eval_arm_binding(arm_id, r["Z"], r["N"])
                        centered_isobar_errs.append(
                            abs((b_mod - b_mod_0) - (r["b_ame"] - b_exp_0))
                        )

            q_rels: list[mp.mpf] = []
            q_exo = 0
            q_heavy_exo = 0
            q_heavy_tot = 0
            for tr in beta_transitions:
                z, n, a = tr["Z"], tr["N"], tr["A"]
                qp = q_free_n + (
                    eval_arm_binding(arm_id, z + 1, n - 1)
                    - eval_arm_binding(arm_id, z, n)
                )
                q_rels.append(abs(qp - tr["q_exp"]) / tr["q_exp"])
                if qp > 0:
                    q_exo += 1
                if a >= 100:
                    q_heavy_tot += 1
                    if qp > 0:
                        q_heavy_exo += 1

            med_q_rel = _median(q_rels)
            mean_q_rel = _mean(q_rels)
            pb_diff = eval_arm_binding(arm_id, 82, 126) - nuc_by_zn[(82, 126)]["b_ame"]
            u_diff = eval_arm_binding(arm_id, 92, 146) - nuc_by_zn[(92, 146)]["b_ame"]

            arm_summaries[arm_id] = {
                "all_2542_median_rel_err_pct": fmt(_median(rels_all) * hundred),
                "all_2542_mean_rel_err_pct": fmt(_mean(rels_all) * hundred),
                "heavy_a150_nz20_count": len(rels_heavy150),
                "heavy_a150_nz20_median_rel_err_pct": fmt(_median(rels_heavy150) * hundred),
                "heavy_a150_nz20_mean_signed_dB_MeV": fmt(_mean(signed_heavy150)),
                "pb208_dB_MeV": fmt(pb_diff),
                "u238_dB_MeV": fmt(u_diff),
                "heavy_isobars_a100_count": len(heavy_isobar_a),
                "valley_mean_signed_dZ": fmt(_mean(dz_signed)),
                "valley_mean_abs_dZ": fmt(_mean(dz_abs)),
                "centered_isobar_median_abs_err_MeV": fmt(_median(centered_isobar_errs)),
                "centered_isobar_mean_abs_err_MeV": fmt(_mean(centered_isobar_errs)),
                "qbeta_1009_exothermic_count": q_exo,
                "qbeta_heavy_a100_total": q_heavy_tot,
                "qbeta_heavy_a100_exothermic_count": q_heavy_exo,
                "qbeta_1009_median_rel_err_pct": fmt(med_q_rel * hundred),
                "qbeta_1009_mean_rel_err_pct": fmt(mean_q_rel * hundred),
                "qbeta_1009_median_ppQ": fmt(med_q_rel * ten_15),
            }

        # Intrinsic strong symmetry-energy curvature of 3D q-tetrahedral at A = 208
        s208_104 = ev.evaluate(104, 104)["b_strong_MeV"]
        s208_82 = ev.evaluate(82, 126)["b_strong_MeV"]
        d_strong_208 = s208_104 - s208_82
        a_sym_3d_nz2_208 = d_strong_208 / (mp.mpf(44 * 44) / mp.mpf(208))
        a_sym_level3a_e0_nz2 = e0_tower_mev / six
        a_sym_pot_plus_kin_208 = a_sym_3d_nz2_208 + a_sym_kin_mev

        no_kin = arm_summaries["strong3d_coulA_no_kin"]
        kin_a_nz2 = arm_summaries["strong3d_coulA_fcc_pauli_kin_nz2"]
        kin_ws_cas = arm_summaries["strong3d_coulWS_fcc_pauli_kin_cas"]
        base_cas = arm_summaries["prod_3d_cas_baseline"]
        base_beta = arm_summaries["prod_3d_beta_baseline"]
        cas_efcc = arm_summaries["prod_3d_cas_plus_writhe_efcc_k8g"]
        cas_mult8g = arm_summaries["prod_3d_cas_plus_mult_lnc_a8g"]

        fcc_pauli_restores_exothermicity_and_qbeta = (
            kin_a_nz2["qbeta_heavy_a100_exothermic_count"] > 10 * no_kin["qbeta_heavy_a100_exothermic_count"]
            and kin_a_nz2["qbeta_1009_exothermic_count"] >= 980
            and mp.mpf(kin_a_nz2["qbeta_1009_median_rel_err_pct"]) < mp.mpf(base_beta["qbeta_1009_median_rel_err_pct"])
            and mp.mpf(kin_a_nz2["qbeta_1009_mean_rel_err_pct"]) < mp.mpf(base_beta["qbeta_1009_mean_rel_err_pct"])
        )
        valley_strictly_reduced = (
            mp.mpf(kin_a_nz2["valley_mean_abs_dZ"]) < mp.mpf(base_beta["valley_mean_abs_dZ"])
            and mp.mpf(kin_ws_cas["valley_mean_abs_dZ"]) < mp.mpf("1.5")
            and mp.mpf(kin_a_nz2["centered_isobar_median_abs_err_MeV"]) < mp.mpf(base_beta["centered_isobar_median_abs_err_MeV"])
        )
        heavy_cas_drift_reduced = (
            mp.mpf(cas_mult8g["heavy_a150_nz20_median_rel_err_pct"]) < mp.mpf(base_cas["heavy_a150_nz20_median_rel_err_pct"])
            and mp.mpf(cas_efcc["all_2542_median_rel_err_pct"]) < mp.mpf(base_cas["all_2542_median_rel_err_pct"])
        )

        print("=== Level-3A Two-Row Isobaric Parabola & FccPauliKineticSym (85 dps) ===")
        print(
            f"  q0 = {mp.nstr(q0, 20)} | a_sym^kin = {mp.nstr(a_sym_kin_mev, 14)} MeV | r0_FCC = {mp.nstr(r0_fcc_fm, 10)} fm"
        )
        print(
            f"  12C (3A=36): active two-row blocks = {c12_active_blocks} (vs p(36) = {c12_unrestricted_p36}), state sum = {c12_state_sum} = 2^36"
        )
        print(
            f"  L1 shell closures N=0..6: {l1_shell_closures} | 208Pb a_sym^pot + a_sym^kin = {mp.nstr(a_sym_3d_nz2_208, 6)} + {mp.nstr(a_sym_kin_mev, 6)} = {mp.nstr(a_sym_pot_plus_kin_208, 6)} MeV"
        )
        for aid in arm_ids:
            s = arm_summaries[aid]
            print(
                f"  {aid:40s}: All_med={mp.nstr(mp.mpf(s['all_2542_median_rel_err_pct']), 4)}% | "
                f"dZ*={mp.nstr(mp.mpf(s['valley_mean_signed_dZ']), 4)} (|dZ*|={mp.nstr(mp.mpf(s['valley_mean_abs_dZ']), 4)}) | "
                f"iso_med={mp.nstr(mp.mpf(s['centered_isobar_median_abs_err_MeV']), 4)} MeV | "
                f"Q_med={mp.nstr(mp.mpf(s['qbeta_1009_median_rel_err_pct']), 4)}% "
                f"({s['qbeta_1009_exothermic_count']}/1009, heavy {s['qbeta_heavy_a100_exothermic_count']}/{s['qbeta_heavy_a100_total']})"
            )

        wb = WitnessBuilder(
            "level-3a-isobaric-symmetry-parabola",
            engine="mpmath",
            output_dir=HERE,
        )
        wb.set_description(
            "85-dps proton-pinned verification of QOU.Nuclear.Level3ATwoRowIsobaricParabola & "
            "QOU.Transcendental.Nuclear.FccPauliKineticSymReal (beans qou-tcl2, qou-o8lo): "
            "[3A - k, k] Casimir difference -T(T+1) + T_0(T_0+1), Convention-D ballot completeness "
            "(19 blocks at A=12 summing to 2^36), writhe/(3A(3A-1)) bounds, Lambda_FCC parity "
            "4-colouring, (N+1)(N+2)(N+3)/3 tetrahedral L1 shells, zero-fit FccPauliKineticSym "
            "a_sym^kin = 13.14258 MeV, and N=153 heavy-isobar / N=1009 Q_beta benchmark."
        )
        wb.add_assertion(
            "two_row_casimir_identities_exact_A_1_to_84",
            1 if casimir_identities_ok else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.fermionicContent_diff_level3A_cleared",
        )
        wb.add_assertion(
            "convention_d_two_row_blocks_exhaust_2_pow_3A",
            1 if burnside_two_pow_ok else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.level3A_twoRow_blocks_exhaust_state_space",
        )
        wb.add_assertion(
            "carbon12_has_19_two_row_blocks_summing_to_2_pow_36",
            1 if (c12_active_blocks == 19 and c12_state_sum == (1 << 36)) else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.activeTwoRowBlockCount_carbon12",
        )
        wb.add_assertion(
            "isobaric_second_diff_flank_minus8_and_wigner_cusp_minus16",
            1 if flank_and_cusp_ok else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.isobaric_casimir_second_diff_flank_and_cusp",
        )
        wb.add_assertion(
            "writhe_over_3A_3A_minus_1_bounds_and_casimir_multiplicity_unification",
            1 if (writhe_bounds_ok and casimir_mult_unif_ok) else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.casimir_two_over_3A_sub_multiplicity_scale_cleared",
        )
        wb.add_assertion(
            "fcc_parity_four_coloring_and_tetrahedral_l1_shells_exact",
            1 if (fcc_coset_mem_ok and fcc_nn_coloring_ok and fcc_tet_quartet_ok and l1_shell_poly_ok) else 0,
            1,
            0,
            source="Level3ATwoRowIsobaricParabola.fcc_nearest_neighbor_proper_coloring & tetrahedralL1ShellCumul_magic_closures",
        )
        wb.add_assertion(
            "fcc_pauli_kinetic_sym_cube_identity_and_enclosure_85dps",
            1 if (
                cube_rel_residual < mp.mpf("1e-88")
                and mp.mpf("13.142") < a_sym_kin_mev < mp.mpf("13.143")
                and mp.mpf("1.1050") < r0_fcc_fm < mp.mpf("1.1051")
                and mp.mpf("0.17692") < rho_0_fm3 < mp.mpf("0.17693")
            ) else 0,
            1,
            0,
            source="FccPauliKineticSymReal.fccPauliKineticSym_rational_enclosures & fccSaturationDensity_enclosures",
        )
        wb.add_assertion(
            "zero_fit_fcc_pauli_kinetic_sym_restores_heavy_beta_signs_and_cuts_drift",
            1 if (fcc_pauli_restores_exothermicity_and_qbeta and valley_strictly_reduced and heavy_cas_drift_reduced) else 0,
            1,
            0,
            source="AME2020 N=153 heavy isobars (A>=100) & N=1009 composite Q_beta transitions",
        )

        wb.add_data("scales", {
            "q0": fmt(q0),
            "m_e_MeV": fmt_datum(m_e, 11),  # CODATA datum, qou-rj7d
            "m_p_MeV": fmt(m_p),
            "m_n_MeV": fmt(m_n),
            "m_pi_pm_MeV": fmt_datum(m_pi, 8),
            "hbar_c_MeV_fm": fmt(hbar_c),
            "lambda_bar_pi_fm": fmt(lam_pi_fm),
            "rho_0_fcc_fm_inv3": fmt(rho_0_fm3),
            "r0_wigner_seitz_fcc_fm": fmt(r0_fcc_fm),
            "eps_fermi_MeV": fmt(eps_fermi_mev),
            "a_sym_kin_MeV": fmt(a_sym_kin_mev),
            "cube_identity_rel_residual": fmt(cube_rel_residual),
            "E0_tower_MeV": fmt(e0_tower_mev),
            "alpha_8G_MeV": fmt(alpha_8g_mev),
            "kappa_8G_MeV": fmt(kappa_8g_mev),
            "kappa_E0_MeV": fmt(kappa_e0_mev),
            "E0_over_6_symmetry_coeff_MeV": fmt(a_sym_level3a_e0_nz2),
            "a_sym_3d_local_208Pb_MeV": fmt(a_sym_3d_nz2_208),
            "a_sym_pot_plus_kin_208Pb_MeV": fmt(a_sym_pot_plus_kin_208),
        })
        wb.add_data("fcc_combinatorics", {
            "parity_four_cosets": ["(0,0,0)", "(1,1,0)", "(0,1,1)", "(1,0,1)"],
            "l1_shell_closures_N0_to_6": l1_shell_closures,
            "a238_edges_verified_proper_4colored": int(comp_238["E"]),
            "a238_tetrahedra_verified_wigner_quartets": int(comp_238["T"]),
        })
        wb.add_data("symmetry_slope_ladder_A6_to_238", symmetry_slope_ladder)
        wb.add_data("carbon12_convention_d", {
            "A": 12,
            "strands_3A": 36,
            "active_two_row_blocks": c12_active_blocks,
            "unrestricted_partitions_p36": c12_unrestricted_p36,
            "schur_weyl_state_sum": c12_state_sum,
        })
        wb.add_data("counts", {
            "n_ame_nuclides": len(nuclides),
            "n_heavy_isobars_a100": len(heavy_isobar_a),
            "n_composite_beta_transitions": len(beta_transitions),
        })
        wb.add_data("arms", arm_summaries)

        out_path = wb.save()
        print(f"witness -> {out_path}")
        return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
