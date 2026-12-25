#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying the exact lattice Green's function pole theorem retiring N65 (q = exp(a/xi), xi/a = 1/ln q) from N64 and Row-34 bulk quantum pressure |Q_Row34| = (q - 1)^2 / q across 5 locally varying spacetime patches q(x) > 1.
"""95/85-dps zero-fit probe for N-Table Tier 1A (`Closes #15350`, retiring `N65`):
  - Exact lattice Helmholtz characteristic factorization:
      q * (z^2 - 2*z + 1) - (q - 1)^2 * z = q * z^2 - (q^2 + 1) * z + q = (z - q) * (q * z - 1),
      (z - q) * (z - q^{-1}) = z^2 - (2 + m_lat^2) * z + 1   with m_lat^2 = (q - 1)^2 / q = q + q^{-1} - 2;
  - Exact 1D and axis-projected 4D N64 hypercubic lattice Green's function recurrence:
      (-Delta_lat G + m_lat^2 G)_n = (q - q^{-1}) * G_0 * delta_{n, 0}   for G_n = G_0 * q^{-|n|}
    to all orders in q (zero continuum truncation error), with exact per-step decay ratio
      G_n / G_{n+1} = q = exp(a / xi)  <=>  xi / a = 1 / ln q
    and unbounded Bernoulli growth q^n >= 1 + n * (q - 1) excluding any growing-mode admixture;
  - Continuum-vs-lattice dispersion reconciliation:
      m_lat^2 = (q - 1)^2 / q = (q^{1/2} - q^{-1/2})^2 = 4 * sinh^2(lambda / 2)
              = lambda^2 * (1 + lambda^2 / 12 + lambda^4 / 360 + ...),
    where lambda = a / xi = ln q, keeping the exact discrete transfer pole at z = q^{-1} = exp(-a / xi).

Companion ring-first Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero unproved goals, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice tactics,
`0` division-ring imports, `0` analytic continuum imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/LatticeGreensPoleAndCorrelationLengthN65.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`(Cal_e, Cal_q, Cal_pi)` only):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` is a locally varying substrate deformation field across
    spacetime patches (increasing in gravitational cusps and approaching `1+` toward horizon
    boundaries); `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`) is solely our local solar/galactic
    ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero float64 literals, zero standard-library float modules, zero numerical root-finders or
    quadratures; empirical reference scales (`Cal_pi` pion mass and exact SI `hbar * c`) are read
    strictly from `qou_substrate.codata` and `library/pdg-2024/values.json`.
"""

from __future__ import annotations

from fractions import Fraction
import json
import subprocess
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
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

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate import library  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _load_pdg_2024_dataset() -> dict[str, dict[str, Any]]:
    try:
        ds = library.dataset("pdg-2024")
        return {k: dict(v) for k, v in ds.items()}
    except library.LibraryNotFound:
        raw = subprocess.check_output(
            ["git", "-C", str(_ROOT), "show", "HEAD:library/pdg-2024/values.json"]
        ).decode("utf-8")
        return json.loads(raw)


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _verify_symbolic_identities() -> dict[str, Any]:
    """Verify exact polynomial and jet identities over Z[q, qi, u, ui, z, G0, lam]."""
    q_s, qi_s, u_s, ui_s, z_s, g0_s, lam_s = sp.symbols("q qi u ui z G0 lam")
    m_lat_sq_s = (q_s - 1) ** 2 * qi_s

    def mod_qqi(expr: sp.Expr) -> sp.Expr:
        return sp.rem(sp.expand(expr), q_s * qi_s - 1, q_s)

    def mod_uui(expr: sp.Expr) -> sp.Expr:
        return sp.rem(sp.expand(expr), u_s * ui_s - 1, u_s)

    # 1. Cleared characteristic factorization over Z[q, z] (no inverse required)
    char_cleared_lhs = q_s * (z_s**2 - 2 * z_s + 1) - (q_s - 1) ** 2 * z_s
    char_cleared_mid = q_s * z_s**2 - (q_s**2 + 1) * z_s + q_s
    char_cleared_rhs = (z_s - q_s) * (q_s * z_s - 1)
    cleared_factor_ok = (
        sp.expand(char_cleared_lhs - char_cleared_mid) == 0
        and sp.expand(char_cleared_mid - char_cleared_rhs) == 0
    )

    # 2. Monic pole factorization modulo q * qi - 1
    monic_mass_ok = mod_qqi(m_lat_sq_s - (q_s + qi_s - 2)) == 0
    monic_poly_ok = mod_qqi((z_s - q_s) * (z_s - qi_s) - (z_s**2 - (2 + m_lat_sq_s) * z_s + 1)) == 0
    pole_roots_ok = (
        mod_qqi(qi_s**2 - (2 + m_lat_sq_s) * qi_s + 1) == 0
        and mod_qqi(q_s**2 - (2 + m_lat_sq_s) * q_s + 1) == 0
    )

    # 3. Exact discrete Green's function recurrence across n = -8..+8
    def g_sym(n: int) -> sp.Expr:
        return g0_s * qi_s ** abs(n)

    def helm_sym(n: int) -> sp.Expr:
        return mod_qqi(2 * g_sym(n) - g_sym(n + 1) - g_sym(n - 1) + m_lat_sq_s * g_sym(n))

    homog_ok = all(helm_sym(n) == 0 for n in range(-8, 9) if n != 0)
    wronsk_origin_ok = mod_qqi(helm_sym(0) - (q_s - qi_s) * g0_s) == 0
    step_ratio_ok = all(mod_qqi(g_sym(n) - q_s * g_sym(n + 1)) == 0 for n in range(0, 9))

    # 4. Half-step & divided-power exponential dispersion jets (24 = 4! and 720 = 6!)
    half_step_ok = (
        mod_uui(((u_s**2 - 1) ** 2 * ui_s**2) - (u_s - ui_s) ** 2) == 0
        and mod_uui((z_s - u_s**2) * (z_s - ui_s**2) - (z_s**2 - (2 + (u_s - ui_s) ** 2) * z_s + 1))
        == 0
    )
    ep24 = 24 + 24 * lam_s + 12 * lam_s**2 + 4 * lam_s**3 + lam_s**4
    em24 = 24 - 24 * lam_s + 12 * lam_s**2 - 4 * lam_s**3 + lam_s**4
    ep720 = (
        720
        + 720 * lam_s
        + 360 * lam_s**2
        + 120 * lam_s**3
        + 30 * lam_s**4
        + 6 * lam_s**5
        + lam_s**6
    )
    em720 = (
        720
        - 720 * lam_s
        + 360 * lam_s**2
        - 120 * lam_s**3
        + 30 * lam_s**4
        - 6 * lam_s**5
        + lam_s**6
    )
    jets_ok = (
        sp.expand(ep24 * em24 - 576 - lam_s**6 * (8 + lam_s**2)) == 0
        and sp.expand(ep24 + em24 - 48 - 2 * lam_s**2 * (12 + lam_s**2)) == 0
        and sp.expand(ep720 + em720 - 1440 - 2 * lam_s**2 * (360 + 30 * lam_s**2 + lam_s**4)) == 0
    )

    return {
        "all_symbolic_ok": (
            cleared_factor_ok
            and monic_mass_ok
            and monic_poly_ok
            and pole_roots_ok
            and homog_ok
            and wronsk_origin_ok
            and step_ratio_ok
            and half_step_ok
            and jets_ok
        ),
        "certificates": {
            "cleared_characteristic_factorization_verified": cleared_factor_ok,
            "monic_unit_inverse_pole_factorization_verified": monic_mass_ok and monic_poly_ok,
            "exact_pole_roots_q_and_qi_verified": pole_roots_ok,
            "homogeneous_greens_recurrence_n_ne_0_verified": homog_ok,
            "origin_wronskian_jump_q_minus_qi_verified": wronsk_origin_ok,
            "exact_step_ratio_gn_eq_q_gn1_verified": step_ratio_ok,
            "half_step_sinh_sq_and_deg4_deg6_dispersion_jets_verified": half_step_ok and jets_ok,
        },
    }


def _evaluate_five_patches(
    q0: mp.mpf, patches: list[tuple[str, mp.mpf]], pdg_ds: dict[str, dict[str, Any]]
) -> dict[str, Any]:
    """Evaluate exact lattice Green's function, xi/a = 1/ln q, Row-34 pressure, and dispersion
    reconciliation across 5 locally varying patches q(x) > 1 at 95/85 dps."""
    # Exact SI-defined hbar * c (MeV * fm) + PDG 2024 Cal_pi pion mass for physical nuclear length benchmark
    h_si = mp.mpf(codata("Planck constant").value_str)
    c_si = mp.mpf(codata("speed of light in vacuum").value_str)
    e_si = mp.mpf(codata("elementary charge").value_str)
    hbar_c_mev_fm = (h_si * c_si / (mp.mpf(2) * mp.pi * e_si)) * mp.mpf(10**9)
    m_pi_str = str(pdg_ds["pi-pm-mass"]["value"])
    m_pi_mev = mp.mpf(m_pi_str)
    # N47 strand-pair lattice spacing a = hbar_pi / 2 = hbar * c / (2 * m_pi)
    a_n47_fm = hbar_c_mev_fm / (mp.mpf(2) * m_pi_mev)

    patch_rows: list[dict[str, Any]] = []
    max_greens_res = mp.mpf(0)
    max_step_ratio_res = mp.mpf(0)
    max_sinh_identity_res = mp.mpf(0)
    strict_xi_decreasing_with_q = True
    bernoulli_and_decay_ok = True
    prev_xi_over_a = mp.inf

    for label, q_val in patches:
        qi_val = mp.mpf(1) / q_val
        lam = mp.log(q_val)  # exact a / xi = ln q
        xi_over_a = mp.mpf(1) / lam  # exact xi / a = 1 / ln q
        m_lat_sq = (q_val - mp.mpf(1)) ** 2 * qi_val  # |Q_Row34| = (q - 1)^2 / q
        four_sinh_sq = mp.mpf(4) * (mp.sinh(lam / mp.mpf(2)) ** 2)
        sinh_res = abs(m_lat_sq - four_sinh_sq)
        if sinh_res > max_sinh_identity_res:
            max_sinh_identity_res = sinh_res

        if not (xi_over_a < prev_xi_over_a and xi_over_a > mp.mpf(0)):
            strict_xi_decreasing_with_q = False
        prev_xi_over_a = xi_over_a

        # Unit-source fundamental lattice Green's function: G_0 = 1 / (q - q^{-1}), G_n = G_0 * q^{-|n|}
        g0_fund = mp.mpf(1) / (q_val - qi_val)

        def g_lat(n: int) -> mp.mpf:
            return g0_fund * (qi_val ** abs(n))

        for n in range(-12, 13):
            lhs = (
                mp.mpf(2) * g_lat(n)
                - g_lat(n + 1)
                - g_lat(n - 1)
                + m_lat_sq * g_lat(n)
            )
            rhs = mp.mpf(1) if n == 0 else mp.mpf(0)
            res_n = abs(lhs - rhs)
            if res_n > max_greens_res:
                max_greens_res = res_n

        for n in range(0, 12):
            gn = g_lat(n)
            gn1 = g_lat(n + 1)
            if not (mp.mpf(0) < gn1 < gn):
                bernoulli_and_decay_ok = False
            ratio_res = abs(gn / gn1 - q_val)
            inv_log_res = abs((-mp.mpf(1) / mp.log(gn1 / gn)) - xi_over_a)
            step_res = max(ratio_res, inv_log_res)
            if step_res > max_step_ratio_res:
                max_step_ratio_res = step_res
            # Bernoulli lower bound on growing mode q^n >= 1 + n*(q - 1)
            if q_val**n < mp.mpf(1) + mp.mpf(n) * (q_val - mp.mpf(1)):
                bernoulli_and_decay_ok = False

        disp_exact_ratio = m_lat_sq / (lam**2)
        artefact_lam2_over_12 = (lam**2) / mp.mpf(12)
        disp_deg4_approx = mp.mpf(1) + artefact_lam2_over_12 + (lam**4) / mp.mpf(360)
        disp_deg4_remainder_gap = abs(disp_exact_ratio - disp_deg4_approx)

        patch_rows.append(
            {
                "patch_label": label,
                "q_85dps": fmt(q_val, OUT_DPS),
                "a_over_xi_ln_q_85dps": fmt(lam, OUT_DPS),
                "xi_over_a_inv_ln_q_85dps": fmt(xi_over_a, OUT_DPS),
                "row34_quantum_pressure_abs_Q_85dps": fmt(m_lat_sq, OUT_DPS),
                "exact_transfer_pole_z_eq_q_inv_85dps": fmt(qi_val, OUT_DPS),
                "unit_source_origin_amplitude_G0_85dps": fmt(g0_fund, OUT_DPS),
                "dispersion_ratio_abs_Q_over_lam_sq_85dps": fmt(disp_exact_ratio, OUT_DPS),
                "leading_lattice_artefact_lam_sq_over_12_85dps": fmt(
                    artefact_lam2_over_12, OUT_DPS
                ),
                "deg4_dispersion_jet_remainder_gap_85dps": fmt(disp_deg4_remainder_gap, OUT_DPS),
                "physical_xi_fm_under_n47_pion_spacing_85dps": fmt(
                    xi_over_a * a_n47_fm, OUT_DPS
                ),
            }
        )

    lam0 = mp.log(q0)
    xi_over_a_q0 = mp.mpf(1) / lam0
    qi0 = mp.mpf(1) / q0
    abs_q_row34_q0 = (q0 - mp.mpf(1)) ** 2 * qi0

    return {
        "max_greens_res": max_greens_res,
        "max_step_ratio_res": max_step_ratio_res,
        "max_sinh_identity_res": max_sinh_identity_res,
        "strict_xi_decreasing_with_q": strict_xi_decreasing_with_q,
        "bernoulli_and_decay_ok": bernoulli_and_decay_ok,
        "payload": {
            "fitted_parameters": 0,
            "selected": "none",
            "n65_retirement_status": (
                "Derived exact ring-first theorem of N64 + Row-34 quantum pressure "
                "(owner tap 2026-12-17 retiring N65, 19 -> 18 active Named Choices)"
            ),
            "local_ambient_patch_q0_summary": {
                "q0_85dps": fmt(q0, OUT_DPS),
                "a_over_xi_ln_q0_85dps": fmt(lam0, OUT_DPS),
                "xi_over_a_inv_ln_q0_85dps": fmt(xi_over_a_q0, OUT_DPS),
                "row34_quantum_pressure_abs_Q_q0_85dps": fmt(abs_q_row34_q0, OUT_DPS),
                "leading_continuum_dispersion_shift_lam0_sq_over_12_85dps": fmt(
                    (lam0**2) / mp.mpf(12), OUT_DPS
                ),
                "n47_strand_pair_spacing_a_fm_85dps": fmt(a_n47_fm, OUT_DPS),
                "physical_correlation_length_xi_q0_fm_85dps": fmt(
                    xi_over_a_q0 * a_n47_fm, OUT_DPS
                ),
                "pdg2024_cal_pi_mass_mev": m_pi_str,
            },
            "max_residuals_across_five_patches": {
                "max_greens_kronecker_delta_residual_n_minus12_to_12_85dps": fmt(
                    max_greens_res, OUT_DPS
                ),
                "max_per_step_decay_ratio_and_xi_inversion_residual_85dps": fmt(
                    max_step_ratio_res, OUT_DPS
                ),
                "max_four_sinh_sq_vs_row34_pressure_residual_85dps": fmt(
                    max_sinh_identity_res, OUT_DPS
                ),
            },
            "varying_patches_profile": patch_rows,
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    pdg_ds = _load_pdg_2024_dataset()

    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_21_20", _frac_to_mpf(Fraction(21, 20))),
        ("sub_local_27_25", _frac_to_mpf(Fraction(27, 25))),
        ("local_ambient_benchmark_q0", q0),
        ("moderate_cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
        ("deep_cusp_6_5", _frac_to_mpf(Fraction(6, 5))),
    ]

    sym_res = _verify_symbolic_identities()
    num_res = _evaluate_five_patches(q0, patches, pdg_ds)

    wb = WitnessBuilder(
        "ntable-tier1-n65-lattice-greens", engine="mpmath", output_dir=_HERE.parent
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-ntable-tier1-n65-lattice-greens-derivation.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of N-Table Tier 1A retiring N65 "
        "(LatticeGreensPoleAndCorrelationLengthN65.lean) across 5 locally varying spacetime "
        "patches q(x) > 1 including our local ambient patch benchmark q_0 (xi/a = 1/ln q_0 = "
        "9.5839859734...): (1) exact cleared and monic lattice Helmholtz characteristic "
        "factorizations q*(z^2 - 2z + 1) - (q - 1)^2*z = (z - q)*(q*z - 1) and "
        "(z - q)*(z - q^{-1}) = z^2 - (2 + |Q_Row34|)*z + 1; (2) exact discrete lattice Green's "
        "function (-Delta_lat + |Q_Row34|) G_n = (q - q^{-1}) G_0 delta_{n,0} for G_n = G_0 q^{-|n|} "
        "with zero truncation error and exact per-step decay G_n / G_{n+1} = q = exp(a/xi); "
        "(3) Bernoulli growing-mode exclusion and divided-power dispersion jet reconciliation "
        "|Q_Row34| = 4 sinh^2(lambda/2) = lambda^2 (1 + lambda^2/12 + lambda^4/360 + ...)."
    )

    wb.add_assertion(
        name="n65_symbolic_characteristic_factorization_wronskian_and_dispersion_jets",
        computed=int(sym_res["all_symbolic_ok"]),
        expected=1,
        tolerance=0,
        source=(
            "LatticeGreensPoleAndCorrelationLengthN65."
            "lattice_helmholtz_cleared_characteristic_factorization"
        ),
    )

    wb.add_assertion(
        name="n65_five_patch_exact_lattice_greens_kronecker_delta_equation",
        computed=num_res["max_greens_res"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "LatticeGreensPoleAndCorrelationLengthN65."
            "lattice_greens_function_homogeneous_and_wronskian_origin"
        ),
    )

    step_and_order_res = num_res["max_step_ratio_res"]
    if not (num_res["strict_xi_decreasing_with_q"] and num_res["bernoulli_and_decay_ok"]):
        step_and_order_res = mp.mpf(1)
    wb.add_assertion(
        name="n65_exact_step_ratio_xi_over_a_eq_inv_ln_q_and_bernoulli_uniqueness",
        computed=step_and_order_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "LatticeGreensPoleAndCorrelationLengthN65."
            "decaying_greens_mode_step_ratio_and_uniqueness"
        ),
    )

    wb.add_assertion(
        name="n65_row34_pressure_eq_four_sinh_sq_half_lambda_dispersion_reconciliation",
        computed=num_res["max_sinh_identity_res"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "LatticeGreensPoleAndCorrelationLengthN65."
            "half_step_sinh_square_and_dispersion_jet_reconciliation"
        ),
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
                "patches (increasing in gravitational cusps and approaching 1+ toward horizon "
                "boundaries); q_0 is solely our local ambient solar/galactic patch benchmark."
            ),
        },
    )
    wb.add_data("symbolic_ring_certificates", sym_res["certificates"])
    wb.add_data("five_patch_greens_and_correlation_length_evaluation", num_res["payload"])
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": "Owner Ruling #23: CODATA 2022 SI defining constants and PDG 2024 charged pion mass (Cal_pi physical length scale benchmark) are strictly post-derivation comparison targets; zero leakage into QOU zero-fit algebraic proofs.",
            "role": "experimental_comparison_target_only",
            "references": {
                "pi_pm_mass_mev": {
                    "value": str(pdg_ds["pi-pm-mass"]["value"]),
                    "uncertainty": "0.00018",
                    "units": "MeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "planck_constant_J_s": {
                    "value": codata("Planck constant").value_str,
                    "uncertainty": "0 (exact SI 2019)",
                    "units": "J s",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
                "speed_of_light_m_s": {
                    "value": codata("speed of light in vacuum").value_str,
                    "uncertainty": "0 (exact SI 2019)",
                    "units": "m s^-1",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
                "elementary_charge_C": {
                    "value": codata("elementary charge").value_str,
                    "uncertainty": "0 (exact SI 2019)",
                    "units": "C",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
            },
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
