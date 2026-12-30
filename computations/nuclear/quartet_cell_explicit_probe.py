#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps proton-pinned zero-fit re-evaluation of the wave-2 binding producer with the FCC cell channel counts (the quartet tetrahedron cell first) taken exactly at light A instead of the smooth projection.
"""quartet_cell_explicit_probe.py — target 5, step 3 (issue #21591, PR #21598).

Preregistration: PREREGISTRATION_quartet_cell_explicit.md (pushed first).
At 5 <= A <= A_max the chosen channel counts are the exact counts on the A-site FCC
ball in the producer's own site ordering (build_fcc_shell_ordering), not the smooth
projection. No recoil (L1 basis). Reuses the asserted-once hooks of
light_heavy_one_model_probe.py; the merged producer is not modified. AME2020 enters
only at the comparison boundary.
"""
from __future__ import annotations

import hashlib
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import light_heavy_one_model_probe as base  # noqa: E402

PREREG = HERE / "PREREGISTRATION_quartet_cell_explicit.md"

HOOKS = list(base.HOOKS)
HOOKS[0] = (HOOKS[0][0], HOOKS[0][1].replace("'PROJ': 'heavy2'}", "'PROJ': 'heavy2', 'QC': ((), 0)}"))
HOOKS[4] = (
    HOOKS[4][0],
    "        _qc_names, _qc_max = FLAGS['QC']\n"
    "        _ai = int(af)\n"
    "        if name in _qc_names and 5 <= _ai <= _qc_max:\n"
    "            if _ai not in _exact_cache:\n"
    "                _exact_cache[_ai] = _eval_closed_td_fcc_95dps(_ai, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit)\n"
    "            return _exact_cache[_ai][chan_names.index(name)]\n" + HOOKS[4][1],
)
HOOKS[5] = (HOOKS[5][0], "    _exact_cache = {}\n" + HOOKS[5][1])
HOOKS[-1] = (
    HOOKS[-1][0],
    HOOKS[-1][1].replace(
        "for _arm_id, _rec, _proj, _desc in LH_ARMS:\n",
        "for _arm_id, _rec, _proj, _qc, _desc in LH_ARMS:\n        FLAGS['QC'] = _qc\n",
    ).replace("    return 0\n", "    FLAGS['QC'] = ((), 0)\n    return 0\n"),
)

ALL6 = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
ARMS = [
    ("E0_no_recoil_smooth", "off", "heavy2", ((), 0), "no recoil, smooth projection (= L1)"),
    ("E1_quartet_exact_to_16", "off", "heavy2", (("St_tot",), 16), "quartet cell St_tot exact at 5<=A<=16"),
    ("E2_all_exact_to_16", "off", "heavy2", (ALL6, 16), "all six channels exact at 5<=A<=16"),
    ("E3_all_exact_to_44", "off", "heavy2", (ALL6, 44), "all six channels exact at 5<=A<=44"),
    ("E4_quartet_exact_to_44", "off", "heavy2", (("St_tot",), 44), "quartet cell St_tot exact at 5<=A<=44"),
]


def _run() -> dict:
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        c = text.count(old)
        if c != 1:
            raise SystemExit(f"hook anchor matched {c} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": ARMS}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    return ns


def main() -> int:
    t0 = time.monotonic_ns()
    ns = _run()
    mp = ns["mp"]
    arms = ns["RESULTS"]["arms"]

    def f(arm, key):
        return mp.mpf(arms[arm][key])

    light = {a: f(a, "band_A_2_16_median_pct") for a in arms}
    heavy = {a: f(a, "band_A_151_270_median_pct") for a in arms}
    allm = {a: f(a, "binding_2542_median_pct") for a in arms}
    mid = {a: f(a, "band_A_17_56_median_pct") for a in arms}
    e0 = "E0_no_recoil_smooth"
    d1 = light[e0] - light["E1_quartet_exact_to_16"]
    d2 = light[e0] - light["E2_all_exact_to_16"]
    preds = {
        "F1_heavy_unchanged": all(heavy[a] == heavy[e0] for a in arms),
        "F2_E2_light_down_1pt": d2 >= 1,
        "F3_quartet_gives_half_of_E2_gain": d2 > 0 and d1 >= d2 / 2,
        "F4_no_arm_meets_target": not any(
            light[a] <= 10 and heavy[a] <= mp.mpf("0.12") and allm[a] <= mp.mpf("0.20") for a in arms
        ),
        "F5_E3_mid_band_below_E0": mid["E3_all_exact_to_44"] < mid[e0],
    }

    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402

    keep = ("binding_2542_median_pct", "binding_2542_signed_median_pct", "band_A_2_16_median_pct",
            "band_A_17_56_median_pct", "band_A_57_150_median_pct", "band_A_151_270_median_pct",
            "qbeta_1009_bare_two_mass_median_pct", "qalpha_1051_bare_two_mass_median_pct", "landmarks")
    arms_out = {a: {k: v[k] for k in keep} | {"description": v["description"]} for a, v in arms.items()}
    t_ms = (time.monotonic_ns() - t0) // 1_000_000
    wb = WitnessBuilder("quartet-cell-explicit", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 3: the wave-2 producer (no recoil) with FCC cell channel counts taken exactly on "
        "the A-site ball (producer's own site ordering) at light A instead of the smooth projection; "
        "quartet (tetrahedron) cell alone and all channels. fitted_parameters = 0. Scope (a), nothing wired."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int(t_ms))
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0, "selected": "none", "q0Anchor": "proton",
        "placement": "build_fcc_shell_ordering(layers=False), the producer's own ordering",
        "preregistration": str(PREREG.relative_to(HERE.parent.parent)),
        "audit_doc": "docs/audits/2026-12-29-light-heavy-one-binding-model.md",
        "source_producer": base.SRC.name,
        "source_producer_sha256_12": hashlib.sha256(base.SRC.read_bytes()).hexdigest()[:12],
    })
    wb.add_data("arms", arms_out)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {
        "role": "experimental_comparison_target_only",
        "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
    })
    wb.add_assertion("F1_heavy_unchanged", 1 if preds["F1_heavy_unchanged"] else 0, 1, 0,
                     source="exact counts are used only at A <= 44, so the A 151-270 band cannot move")
    out = wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(f"Wrote {out}")
    for a in arms:
        print(f"  {a:26s} light={mp.nstr(light[a], 5)}% A17-56={mp.nstr(mid[a], 4)}% "
              f"A57-150={mp.nstr(f(a, 'band_A_57_150_median_pct'), 4)}% heavy={mp.nstr(heavy[a], 4)}% all={mp.nstr(allm[a], 4)}% "
              f"signed_all={mp.nstr(f(a, 'binding_2542_signed_median_pct'), 3)}%")
    for k, v in preds.items():
        print(f"  {k}: {'HOLDS' if v else 'FAILS'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
