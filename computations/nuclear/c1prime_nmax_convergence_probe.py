#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned C1' convergence check (qou-9t44): Strutinsky shell correction of the single-j triaxial Nilsson spectrum on arm_4 centroids versus the number of oscillator shells N_max, over the C1 grid and particle numbers.
"""
c1prime_nmax_convergence_probe.py — C1' (bean qou-9t44), preregistered before its first run in
`computations/nuclear/PREREGISTRATION_c1prime_nmax_convergence.md`.

For N = 13 .. N_CAP = 24 it computes
    Delta(N) = max_{g, M} |de(M; g; N) - de(M; g; N - 1)| * hw0(A_min = 176)
on the C1 grid (174 points, ordered by decreasing beta2, |beta4|, gamma) and the C1 particle
numbers (read from the C1 witness), stopping the scan of an N at its first difference >= 1 keV.
Converged at N* = first N with Delta(N) < 1 keV; refuted (a) if N_CAP is reached unconverged.
No AME quantity is read: this producer compares the model with itself.

Constants are arm_4's (production `lipkin_nogami_shared_core_qbeta_qalpha_probe.py`):
C_K/hw = rho_{q1}(q0) (q0 - 1)/2, D/hw = 11/500, hw0(A) = (5/4)(hbar c)^2/(m_p r0_FCC^2)(3/2)^{1/3} A^{-1/3}.
95 working / 85 output dps, zero float64, fixed-count Fermi-level steps.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import coulomb_energy as ce  # noqa: E402
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import twice_nilsson_centroid  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
import triaxial_nilsson_strutinsky as tns  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
N_START = 13
N_CAP = 24
A_MIN = 176
TOL_KEV = 1


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    one, two, three, four, five = (mp.mpf(x) for x in (1, 2, 3, 4, 5))
    half = one / two
    thousand = mp.mpf(1000)

    q0 = q_at(WORK_DPS)
    h_skein = q0 - one / q0
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h_skein  # noqa: E731
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    c_kenyon_unit = rho_q1 * ((q0 - one) / two)
    d_nilsson_unit = mp.mpf(11) / mp.mpf(500)
    m_p_pred, _m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c / m_pi
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * lam_pi_fm
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc_fm ** 2))) * ((three / two) ** (one / three))
    hw_amin = hw_bm_pref * (mp.mpf(A_MIN) ** (-one / three))

    c1w = json.loads((HERE / "c1-qalpha-b2b4gamma-energy-min.witness.json").read_text(encoding="utf-8"), parse_float=str)
    m_needed = [int(m) for m in c1w["data"]["grid"]["particle_numbers"]]
    a_in_s = sorted({int(r["A"]) for r in c1w["data"]["per_nuclide_minimum"]})
    assert a_in_s[0] == A_MIN, a_in_s[0]
    hw_c1_amin = [mp.mpf(r["hw0_MeV"]) for r in c1w["data"]["per_nuclide_minimum"] if int(r["A"]) == A_MIN][0]
    hw_resid = abs(hw_c1_amin - hw_amin)

    b2_grid = [mp.mpf(k) / 20 for k in range(8)]
    g_grid = [mp.mpf(0), mp.mpf(20), mp.mpf(40), mp.mpf(60)]
    b4_grid = [mp.mpf(k) / 100 for k in (-8, -4, 0, 4, 8, 12)]
    grid: list[tuple[mp.mpf, mp.mpf, mp.mpf]] = []
    for b2v in b2_grid:
        for gv in (g_grid if b2v > 0 else [mp.mpf(0)]):
            for b4v in b4_grid:
                grid.append((b2v, gv, b4v))
    assert len(grid) == 174
    assert [fmt(x) for x in b2_grid] == c1w["data"]["grid"]["beta2"]
    order = sorted(range(len(grid)), key=lambda i: (-grid[i][0], -abs(grid[i][2]), -grid[i][1], i))

    def e0_table(n_max: int) -> dict[tuple[int, int, bool], mp.mpf]:
        return {
            sub: half * twice_nilsson_centroid(one, c_kenyon_unit, d_nilsson_unit, sub)
            for sub in tns.spherical_subshells(n_max)
        }

    e0_by_n = {n: e0_table(n) for n in range(N_START - 1, N_CAP + 1)}

    ck_path = Path(os.environ.get("QOU_C1P_CHECKPOINT", "/tmp/c1prime-checkpoint.jsonl"))
    import hashlib  # noqa: E402

    ck_key = hashlib.sha256(
        ((HERE / "triaxial_nilsson_strutinsky.py").read_text(encoding="utf-8") + str(c_kenyon_unit) + str(WORK_DPS)).encode()
    ).hexdigest()
    cache: dict[tuple[int, int], dict[int, mp.mpf]] = {}
    if ck_path.exists():
        for line in ck_path.read_text(encoding="utf-8").splitlines():
            try:
                rec = json.loads(line)
            except json.JSONDecodeError:
                continue
            if rec.get("key") == ck_key:
                cache[(int(rec["n"]), int(rec["g"]))] = {int(k): mp.mpf(v) for k, v in rec["row"].items()}
    n_restored = len(cache)

    spec_cache: dict[tuple[int, int], list[mp.mpf]] = {}
    row_state: dict[tuple[int, int], tuple[int, Any, Any]] = {}

    def de_val(n_max: int, gi: int, m_p: int) -> mp.mpf:
        key = (n_max, gi)
        row = cache.setdefault(key, {})
        if m_p in row:
            return row[m_p]
        if key not in spec_cache:
            spec_cache[key] = tns.unit_spectrum(*grid[gi], e0_by_n[n_max])
        lv = spec_cache[key]
        idx_next, lam_prev, m_prev = row_state.get(key, (0, None, None))
        while m_p not in row:
            m_cur = m_needed[idx_next]
            start = None
            if lam_prev is not None:
                start = lam_prev + mp.mpf(m_cur - m_prev) / (two * mp.mpf(m_cur) ** (two / three))
            d_v, lam_prev = tns.strutinsky_shell_correction_units(lv, m_cur, start)
            m_prev = m_cur
            row[m_cur] = d_v
            idx_next += 1
        row_state[key] = (idx_next, lam_prev, m_prev)
        if idx_next == len(m_needed):
            with ck_path.open("a", encoding="utf-8") as fh:
                fh.write(json.dumps({"key": ck_key, "n": n_max, "g": gi, "row": {str(k): mp.nstr(v, WORK_DPS) for k, v in row.items()}}, default=_mpf_strict_json_default) + "\n")
        return row[m_p]

    tol_mev = mp.mpf(TOL_KEV) / thousand
    scan: list[dict[str, Any]] = []
    n_star = None
    for n_max in range(N_START, N_CAP + 1):
        t_n = time.monotonic_ns()
        dmax = mp.mpf(0)
        viol = None
        pairs = 0
        for gi in order:
            for m_p in m_needed:
                lo_v = de_val(n_max - 1, gi, m_p)
                hi_v = de_val(n_max, gi, m_p)
                pairs += 1
                d_mev = abs(hi_v - lo_v) * hw_amin
                if d_mev > dmax:
                    dmax = d_mev
                if d_mev >= tol_mev:
                    viol = {"grid_point": {"beta2": fmt(grid[gi][0]), "gamma_deg": fmt(grid[gi][1]), "beta4": fmt(grid[gi][2])},
                            "M": m_p, "diff_keV": fmt(d_mev * thousand)}
                    break
            if viol is not None:
                break
        scan.append({
            "N_max": n_max,
            "converged_below_1_keV": viol is None,
            "max_diff_keV_over_evaluated_pairs": fmt(dmax * thousand),
            "first_violation": viol,
            "pairs_evaluated": pairs,
            "seconds": (time.monotonic_ns() - t_n) // 1_000_000_000,
        })
        print(f"  N_max={n_max}: {'converged' if viol is None else 'violation ' + viol['diff_keV'][:8] + ' keV at ' + str(viol['grid_point']) + ' M=' + str(viol['M'])} ({scan[-1]['seconds']} s)", flush=True)
        if viol is None:
            n_star = n_max
            break

    verdict = (
        f"converged at N* = {n_star}: rerun C1 with N_max = {n_star} and score (preregistration section 1)"
        if n_star is not None
        else f"refuted (a): cap N_cap = {N_CAP} reached without Delta(N) < 1 keV"
    )

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)
    wb = WitnessBuilder("c1prime-nmax-convergence", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "C1' (qou-9t44), preregistered in PREREGISTRATION_c1prime_nmax_convergence.md: convergence of the "
        "Strutinsky shell correction of the single-j triaxial Nilsson spectrum (arm_4 centroids) in the number "
        "of oscillator shells N_max = 13..24 over the C1 grid and particle numbers; 1 keV at hw0(A = 176). "
        "Model-only; no AME quantity is read. fitted_parameters = 0, selected = 'none'."
    )
    wb.set_content_block("thm:lipkin-nogami-shared-core-qbeta-qalpha")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0,
        "selected": "none",
        "preregistration": "computations/nuclear/PREREGISTRATION_c1prime_nmax_convergence.md",
        "built_on": "computations/nuclear/c1_qalpha_b2b4gamma_energy_min_probe.py (C1, #13422)",
        "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3",
    })
    wb.add_data("comparison_boundary_experimental", {
        "schema": "qou.comparison_boundary_experimental.v1",
        "role": "experimental_comparison_target_only",
        "note": (
            "Model-internal N_max convergence audit: zero AME2020 nuclear binding energies or Q-values are read. "
            "External metrology constants (CODATA 2022 hbar*c and PDG 2024 charged pion mass validation anchor) "
            "enter solely to match the C1 oscillator energy scale hw0(A = 176) for the 1 keV convergence tolerance "
            "and hw0_matches_c1_witness cross-check."
        ),
        "datasets": [
            {
                "name": "CODATA 2022",
                "citation": "Mohr et al., Rev. Mod. Phys. 97, 025002 (2025); NIST CODATA 2022",
                "quantities": ["hbar_c_MeV_fm"],
            },
            {
                "name": "PDG 2024",
                "citation": "Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                "quantities": ["m_pi_pm_validation_MeV"],
            },
        ],
        "reference_values": {
            "hbar_c_MeV_fm": fmt(hbar_c),
            "m_pi_pm_validation_MeV": fmt(m_pi),
            "hw0_c1_A176_MeV": fmt(hw_c1_amin),
        },
    })
    wb.add_data("rule", {
        "N_start": N_START, "N_cap": N_CAP, "tolerance_keV": TOL_KEV, "A_min": A_MIN,
        "hw0_A_min_MeV": fmt(hw_amin), "particle_numbers": m_needed,
        "grid_order": "decreasing beta2, then |beta4|, then gamma; stop an N at its first violation",
        "checkpoint_rows_restored": n_restored,
    })
    wb.add_data("scan", scan)
    wb.add_data("verdict", {"N_star": n_star, "text": verdict, "refutation_a_fired": n_star is None})
    wb.add_assertion(
        "hw0_matches_c1_witness",
        1 if hw_resid < mp.mpf(10) ** (-60) else 0, 1, 0,
        source="c1-qalpha-b2b4gamma-energy-min.witness.json per_nuclide_minimum hw0 at A = 176",
    )
    out_path = wb.save({"q0Anchor": "proton"})
    print(f"witness -> {out_path} ({duration_ms} ms); {verdict}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
