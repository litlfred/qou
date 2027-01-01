#!/usr/bin/env python3
# polynomial_q_not_applicable: ablation of the atomic electron-binding term in the production composite beta-minus Q (comparison boundary only).
"""
atomic_electron_binding_qbeta_ablation_probe.py

Preregistered in `PREREGISTRATION_atomic_electron_binding_qbeta_ablation.md`.

Runs the production producer `lipkin_nogami_shared_core_qbeta_qalpha_probe.py`
three times with only the total electron binding B_el(Z) changed:

- `tfsd`: production as committed (Thomas-Fermi + Scott + Dirac-Schwinger on m_e alpha_q^2);
- `off`:  B_el = 0;
- `lpt`:  Lunney-Pearson-Thibault, Rev. Mod. Phys. 75 (2003) 1021, eq. (A4),
          B_el(Z) = 14.4381 Z^2.39 + 1.55468e-6 Z^5.35 eV (the AME formula; an
          empirical fit, comparison arm only).

The producer is executed from its own source with two text substitutions (the
B_el hook and an early return that hands back the arm table instead of writing
the production witness), so its witness on disk is never touched. Every value is
an mpmath mpf; nothing here enters a proof.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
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
import mpmath as mp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

PRODUCER = HERE / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
PROD_ARM = "arm_4_combined_ln_shared_hf_pauli_y1"

HOOK_OLD = (
    "    def b_elec_tfsd_mev(z_int: int) -> mp.mpf:\n"
    "        if z_int <= 0:\n"
    "            return zero\n"
)
HOOK_NEW = (
    "    def b_elec_tfsd_mev(z_int: int) -> mp.mpf:\n"
    "        if z_int <= 0:\n"
    "            return zero\n"
    "        if _ELEC_MODE[0] == 'off':\n"
    "            return zero\n"
    "        if _ELEC_MODE[0] == 'lpt':\n"
    "            zl = mp.mpf(z_int)\n"
    "            return (mp.mpf('14.4381') * zl ** mp.mpf('2.39')\n"
    "                    + mp.mpf('1.55468e-6') * zl ** mp.mpf('5.35')) / mp.mpf(10) ** 6\n"
)
EXIT_OLD = '    a0 = arms_out["arm_0_w8a5_w8a6_tfsd_baseline_y1"]\n'
EXIT_NEW = "    _ABLATION_SINK.append(clean_arms_out)\n    return 0\n" + EXIT_OLD


def run_mode(mode: str) -> dict:
    src = PRODUCER.read_text(encoding="utf-8")
    assert src.count(HOOK_OLD) == 1, "B_el hook not found exactly once"
    assert src.count(EXIT_OLD) == 1, "exit hook not found exactly once"
    src = src.replace(HOOK_OLD, HOOK_NEW).replace(EXIT_OLD, EXIT_NEW)
    sink: list = []
    g = {"__name__": "ablation_" + mode, "__file__": str(PRODUCER), "_ELEC_MODE": [mode], "_ABLATION_SINK": sink}
    exec(compile(src, str(PRODUCER), "exec"), g)  # noqa: S102 - our own committed source
    g["main"]()
    assert len(sink) == 1
    return sink[0]


def b_el_tfsd_ev(z: int, e_h_ev: mp.mpf) -> mp.mpf:
    zm = mp.mpf(z)
    c_tf = mp.mpf(1225) / (mp.mpf(144) * ((12 * mp.pi) ** (mp.mpf(2) / 3)))
    c_ds = (mp.mpf(22) / (9 * mp.pi**2)) * ((mp.mpf(4) / 3) ** (mp.mpf(1) / 3))
    return e_h_ev * (c_tf * zm ** (mp.mpf(7) / 3) - zm**2 / 2 + c_ds * zm ** (mp.mpf(5) / 3))


def b_el_lpt_ev(z: int) -> mp.mpf:
    zm = mp.mpf(z)
    return mp.mpf("14.4381") * zm ** mp.mpf("2.39") + mp.mpf("1.55468e-6") * zm ** mp.mpf("5.35")


def main() -> int:
    set_compute_dps(110)
    keys = (
        "qbeta_1009_two_mass_subtraction_median_pct",
        "qbeta_1009_two_mass_subtraction_median_abs_keV",
        "qbeta_1009_canonical_median_pct",
        "qbeta_1009_canonical_median_abs_keV",
        "qbeta_1013_unified_median_pct",
        "qbeta_1009_ee_to_oo_median_pct",
        "qbeta_1009_oo_to_ee_median_pct",
        "qalpha_1051_median_pct",
        "qalpha_heavy_A_ge_150_median_pct",
    )
    results: dict[str, dict[str, str]] = {}
    for mode in ("tfsd", "off", "lpt"):
        print(f"[ablation] running mode {mode}", flush=True)
        arms = run_mode(mode)
        a = arms[PROD_ARM]
        results[mode] = {k: str(a[k]) for k in keys if k in a}
        print(f"[ablation] {mode}: " + ", ".join(f"{k}={mp.nstr(mp.mpf(v), 8)}" for k, v in results[mode].items()), flush=True)

    # P1: the tfsd arm reproduces the committed production witness.
    import json

    committed = json.loads((HERE / "lipkin-nogami-shared-core-qbeta-qalpha.witness.json").read_text(), parse_float=str)
    c_val = mp.mpf(committed["data"]["ablation_arms"][PROD_ARM]["qbeta_1009_two_mass_subtraction_median_pct"])
    r_val = mp.mpf(results["tfsd"]["qbeta_1009_two_mass_subtraction_median_pct"])
    p1_rel = abs(r_val - c_val) / abs(c_val)

    def d(k: str, a: str, b: str) -> str:
        return mp.nstr(mp.mpf(results[a][k]) - mp.mpf(results[b][k]), 30)

    deltas = {
        k: {"off_minus_tfsd_pp": d(k, "off", "tfsd"), "lpt_minus_tfsd_pp": d(k, "lpt", "tfsd")}
        for k in results["tfsd"]
        if k.endswith("_pct")
    }

    # P3: per-Z form check of Delta B_el(Z) = B_el(Z+1) - B_el(Z), TFSD on the CODATA Hartree vs LPT.
    e_h_ev = mp.mpf("27.211386245981")  # CODATA 2022 Hartree energy in eV, comparison only
    form_rows = []
    for z in (10, 20, 30, 40, 50, 60, 70, 80, 90, 100):
        dt = b_el_tfsd_ev(z + 1, e_h_ev) - b_el_tfsd_ev(z, e_h_ev)
        dl = b_el_lpt_ev(z + 1) - b_el_lpt_ev(z)
        form_rows.append({
            "Z": z,
            "dBel_tfsd_eV": mp.nstr(dt, 12),
            "dBel_lpt_eV": mp.nstr(dl, 12),
            "rel_diff_tfsd_vs_lpt": mp.nstr((dt - dl) / dl, 12),
            "power_law_34p3_Z1p39_eV": mp.nstr(mp.mpf("34.3") * mp.mpf(z) ** mp.mpf("1.39"), 12),
        })

    gap_pp = abs(mp.mpf(deltas["qbeta_1009_two_mass_subtraction_median_pct"]["lpt_minus_tfsd_pp"]))
    decision = "formula choice immaterial at today's model error" if gap_pp < mp.mpf("0.05") else "formula choice material: owner choice"

    wb = WitnessBuilder("atomic-electron-binding-qbeta-ablation", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Ablation of the atomic electron-binding term B_el(Z+1)-B_el(Z) in the production composite beta-minus Q "
        "(arm_4 of lipkin_nogami_shared_core_qbeta_qalpha_probe.py): production TFSD vs off vs the "
        "Lunney-Pearson-Thibault (AME) formula. Comparison boundary only; preregistered."
    )
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0,
        "selected": "none",
        "preregistration": "PREREGISTRATION_atomic_electron_binding_qbeta_ablation.md",
        "note": "LPT is an empirical fit (Rev. Mod. Phys. 75 (2003) 1021 eq. A4); comparison arm only.",
    })
    wb.add_data("production_arm", PROD_ARM)
    wb.add_data("arms", results)
    wb.add_data("median_deltas_percentage_points", deltas)
    wb.add_data("per_Z_form_check", form_rows)
    wb.add_data("decision", decision)
    wb.add_assertion("P1_tfsd_reproduces_committed_production", 1 if p1_rel < mp.mpf("1e-30") else 0, 1, 0,
                     source=f"relative difference {mp.nstr(p1_rel, 5)}")
    p2_delta = mp.mpf(deltas["qbeta_1009_two_mass_subtraction_median_pct"]["off_minus_tfsd_pp"])
    wb.add_assertion("P2_removing_term_raises_two_mass_median", 1 if p2_delta > 0 else 0, 1, 0,
                     source=f"median(off) - median(tfsd) = {mp.nstr(p2_delta, 8)} percentage points")
    out = wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(f"witness -> {out}")
    print(f"P1 rel = {mp.nstr(p1_rel, 5)}; decision: {decision}")
    for k, v in deltas.items():
        print(k, v)
    for r in form_rows:
        print(r)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
