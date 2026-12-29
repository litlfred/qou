#!/usr/bin/env python3
"""Labelled He-4-dropped row beside production (issue #18788; owner card 2026-12-26 16:10Z).

Preregistration: PREREGISTRATION_row.md (committed before the first run). Runs production's producer
in-process twice through he4_pairing_double_count_probe.run (baseline and `nopair`, which removes the
(3/4) w_tet pairing term from He-4 only) and writes he4-pairing-dropped-row.witness.json. Production's
file and witness are not changed. Run from the repo root.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(REPO / "computations"))
sys.path.insert(0, str(REPO / "computations" / "substrate"))

import he4_pairing_double_count_probe as h4  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()  # module-scope compute precision (never-raises-dps gate)

ARM = "arm_4_combined_ln_shared_hf_pauli_y1"
KEYS = ("qalpha_1051_median_pct", "qalpha_heavy_A_ge_150_median_pct", "qalpha_midheavy_150_to_209_median_pct",
        "Q_alpha_208Pb_neutral_MeV", "pb_N108_to_122_qalpha_median_signed_MeV", "binding_2548_median_pct")


def main() -> int:
    pb, gb = h4.run("baseline")
    pn, gn = h4.run("nopair")
    mp = gb["mp"]
    base_arm = pb["data"].data["ablation_arms"][ARM]
    var_arm = pn["data"].data["ablation_arms"][ARM]
    committed = json.loads((REPO / "computations" / "nuclear" /
                            "lipkin-nogami-shared-core-qbeta-qalpha.witness.json").read_text())["data"]["ablation_arms"][ARM]

    r1 = all(abs(mp.mpf(str(base_arm[k])) - mp.mpf(str(committed[k]))) < mp.mpf("1e-40")
             for k in ("qalpha_1051_median_pct", "binding_2548_median_pct"))
    shift = (3 * pb["w_tet"]) / 4
    qa_b = {(z, n): qd for z, n, qd, _ in pb["qa"][ARM]}
    qa_n = {(z, n): qd for z, n, qd, _ in pn["qa"][ARM]}
    devs = [abs((qa_n[k] - qa_b[k]) + shift) for k in qa_b if k != (4, 4)]
    r2 = len(qa_b) == 1051 and max(devs) < mp.mpf("1e-40")

    wb = WitnessBuilder("he4-pairing-dropped-row", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Labelled row beside production (issue #18788, owner card 2026-12-26 16:10Z): production arm_4 with the "
        "(3/4) w_tet = (3/2) w_tet/sqrt(4) pairing term removed from He-4 only, on the premise that a one-slot "
        "level's pairing energy is the pair's own like bond (Racah, Omega = 1). Production is not changed. "
        "Preregistered in computations/probes/he4_pairing_double_count/PREREGISTRATION_row.md. Deviation, recorded: the "
        "producer records no Q_alpha(212Po); the Pb N = 108..122 signed median is reported in its place.")
    wb.add_data("premise", "like edge of the He-4 tetrahedron = the one-slot pair interaction (issue #18788); not derived")
    wb.add_data("removed_term_MeV", mp.nstr(shift, 40))
    wb.add_data("production_arm", {k: str(base_arm[k]) for k in KEYS})
    wb.add_data("he4_dropped_arm", {k: str(var_arm[k]) for k in KEYS})
    wb.add_data("B_he4_MeV", {"production": mp.nstr(pb["B"][ARM]["he4"], 30), "he4_dropped": mp.nstr(pn["B"][ARM]["he4"], 30)})
    wb.add_data("max_qalpha_shift_deviation_MeV", mp.nstr(max(devs), 5))
    wb.add_assertion("R1_baseline_reproduces_committed_production", 1 if r1 else 0, 1, 0,
                     source="lipkin-nogami-shared-core-qbeta-qalpha.witness.json arm_4 medians")
    wb.add_assertion("R2_every_qalpha_moves_by_minus_three_quarters_w_tet", 1 if r2 else 0, 1, 0,
                     source="exact shift, PREREGISTRATION.md P3")
    print("production:", {k: str(base_arm[k])[:10] for k in KEYS})
    print("He-4 dropped:", {k: str(var_arm[k])[:10] for k in KEYS})
    print("R1", r1, "R2", r2, "max dev", mp.nstr(max(devs), 5))
    wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": "reruns the lipkin-nogami production arms, "
                   "which evaluate at the proton pin (their witness is stamped proton)"})
    return 0 if (r1 and r2) else 1


if __name__ == "__main__":
    raise SystemExit(main())
