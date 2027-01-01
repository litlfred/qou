# polynomial_q_not_applicable: proton-pinned 95-dps re-evaluation of the merged wave-2 nuclear binding producer under six preregistered arms (recoil rule and channel-count projection) to test whether one binding model serves the light (A 2-16) and heavy bands at once.
"""light_heavy_one_model_probe.py — target 5 of the 2026-12-29 accuracy map.

Preregistration: computations/nuclear/PREREGISTRATION_light_heavy_one_model.md (committed first).

This probe does not copy the wave-2 producer. It reads the merged source of
`wave2_cm_recoil_bohr_wheeler_2548_probe.py`, applies a fixed list of textual hooks (each asserted
to match exactly once), executes it in-process, and evaluates six arms through the producer's own
`_eval_arm`. The wave-2 witness is not rewritten. The hooks:

1. `_strong_and_coul` reads two module flags: `RECOIL` ("prod" = the producer's rule, "off", "all")
   and `PROJ` ("heavy2" = the producer's two-term projection over closures A >= 68, "all3", "all2").
2. After the producer's projection, three-term (c0 - c1 u + c2 u^2, u = A^(-1/3)) and two-term
   projections over all closed-Td FCC balls A >= 4 are computed from exact geometric counts (closed
   normal equations, mpmath at 95 dps). No AME value enters any projection.
3. After the producer's seven arms, the six preregistered arms run and the producer returns before
   writing its own witness.

Scope (a): nothing is wired.
"""
from __future__ import annotations

import hashlib
import json
import os
import sys
import time
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
SRC = HERE / "wave2_cm_recoil_bohr_wheeler_2548_probe.py"
PREREG = HERE / "PREREGISTRATION_light_heavy_one_model.md"

HOOKS = [
    (
        "import _path_bridge  # noqa: E402, F401\n",
        "import _path_bridge  # noqa: E402, F401\nFLAGS = {'RECOIL': 'prod', 'PROJ': 'heavy2'}\nRESULTS = {}\n",
    ),
    (
        "            if (z, n) in exact_small_strong:\n                return exact_small_strong[(z, n)], exact_small_coul[(z, n)]\n",
        "            if (z, n) in exact_small_strong:\n"
        "                _s = exact_small_strong[(z, n)]\n"
        "                if FLAGS['RECOIL'] == 'all':\n"
        "                    _s = _s - three_quarters * a_pows[z + n][4]\n"
        "                return _s, exact_small_coul[(z, n)]\n",
    ),
    (
        "            if cm_mode == \"sph\":\n",
        "            _cmm = 'none' if FLAGS['RECOIL'] == 'off' else cm_mode\n            if _cmm == \"sph\":\n",
    ),
    (
        "            elif cm_mode == \"def_amgm\":\n",
        "            elif _cmm == \"def_amgm\":\n",
    ),
    (
        "        c0, c1 = proj2[name]\n        return af * (c0 - c1 * a_m13)\n",
        "        if FLAGS['PROJ'] in ('all3', 'all4', 'heavy3'):\n"
        "            _key = {'all3': ('all', 3), 'all4': ('all', 4), 'heavy3': ('heavy', 3)}[FLAGS['PROJ']]\n"
        "            _cs = proj_poly[(_key[0], _key[1], name)]\n"
        "            _bas = [(-a_m13) ** k if k == 1 else a_m13 ** k for k in range(len(_cs))]\n"
        "            return af * mp.fsum(c * b for c, b in zip(_cs, _bas))\n"
        "        if FLAGS['PROJ'] == 'all2':\n"
        "            c0, c1 = proj_all2[name]\n"
        "            return af * (c0 - c1 * a_m13)\n"
        "        c0, c1 = proj2[name]\n        return af * (c0 - c1 * a_m13)\n",
    ),
    (
        "    ys_coul = [\n",
        "    all_td = [ac for ac in td_closures if ac >= 4]\n"
        "    td_all_vals = {ac: (td_vals[ac] if ac in td_vals else _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit)) for ac in all_td}\n"
        "    us_all = [mp.mpf(ac) ** (-one / three) for ac in all_td]\n"
        "    proj_all2 = {}\n"
        "    proj_poly = {}\n"
        "    for _span, _acs in (('all', all_td), ('heavy', heavy_td_shells)):\n"
        "        _us = [mp.mpf(ac) ** (-one / three) for ac in _acs]\n"
        "        for _order in (3, 4):\n"
        "            for ic, cn in enumerate(chan_names):\n"
        "                ys_c = [td_all_vals[ac][ic] / mp.mpf(ac) for ac in _acs]\n"
        "                mat = mp.matrix(_order, _order)\n"
        "                rhs = mp.matrix(_order, 1)\n"
        "                for u, y in zip(_us, ys_c):\n"
        "                    bas = [(-u) ** k if k == 1 else u ** k for k in range(_order)]\n"
        "                    for i in range(_order):\n"
        "                        rhs[i] += bas[i] * y\n"
        "                        for j in range(_order):\n"
        "                            mat[i, j] += bas[i] * bas[j]\n"
        "                sol = mp.lu_solve(mat, rhs)\n"
        "                proj_poly[(_span, _order, cn)] = [sol[k] for k in range(_order)]\n"
        "    for ic, cn in enumerate(chan_names):\n"
        "        ys_c = [td_all_vals[ac][ic] / mp.mpf(ac) for ac in all_td]\n"
        "        proj_all2[cn] = _project_two_term_95dps(us_all, ys_c)\n"
        "    RESULTS['closures_all'] = all_td\n"
        "    RESULTS['closures_heavy'] = heavy_td_shells\n"
        "    ys_coul = [\n",
    ),
    (
        "    # Verify Stage-T2 algebraic identities",
        "    for _arm_id, _rec, _proj, _desc in LH_ARMS:\n"
        "        FLAGS['RECOIL'] = _rec\n"
        "        FLAGS['PROJ'] = _proj\n"
        "        _summ = _eval_arm(_arm_id, _desc, 'y_all', 'sph', 3, True, True, True, False)[0]\n"
        "        RESULTS.setdefault('arms', {})[_arm_id] = _summ\n"
        "    FLAGS['RECOIL'] = 'prod'\n"
        "    FLAGS['PROJ'] = 'heavy2'\n"
        "    return 0\n"
        "    # Verify Stage-T2 algebraic identities",
    ),
]

LH_ARMS = [
    ("L0_arm2_reproduction", "prod", "heavy2", "wave-2 arm_2 unchanged"),
    ("L1_no_recoil", "off", "heavy2", "arm_2 with the recoil term off at every A"),
    ("L2_recoil_everywhere", "all", "heavy2", "arm_2 with the recoil also on the exact A<=4 rows"),
    ("L3_three_term_all_closures", "off", "all3", "three-term projection over all closures A>=4, no recoil"),
    ("L4_three_term_all_closures_recoil", "prod", "all3", "three-term projection over all closures, recoil at A>=5"),
    ("L5_two_term_all_closures", "off", "all2", "two-term projection over all closures A>=4, no recoil"),
    # Exploratory, added after the preregistered run (not preregistered; robustness of L3 only):
    ("X6_four_term_all_closures", "off", "all4", "EXPLORATORY: four-term projection (adds A^-1) over all closures, no recoil"),
    ("X7_three_term_heavy_closures", "off", "heavy3", "EXPLORATORY: three-term projection over the producer's closures A>=68, no recoil"),
]


def _run_hooked() -> dict:
    text = SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        count = text.count(old)
        if count != 1:
            raise SystemExit(f"hook anchor matched {count} times, expected 1: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(SRC), "LH_ARMS": LH_ARMS}
    exec(compile(text, str(SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = LH_ARMS
    ns["main"]()
    return ns


def main() -> int:
    t0 = time.monotonic_ns()
    ns = _run_hooked()
    mp = ns["mp"]
    res = ns["RESULTS"]
    arms = res["arms"]

    def f(arm: str, key: str):
        return mp.mpf(arms[arm][key])

    light = {a: f(a, "band_A_2_16_median_pct") for a in arms}
    heavy = {a: f(a, "band_A_151_270_median_pct") for a in arms}
    allm = {a: f(a, "binding_2542_median_pct") for a in arms}
    qb = {a: f(a, "qbeta_1009_bare_two_mass_median_pct") for a in arms}

    ref = json.loads((HERE / "wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json").read_text())["data"]["arms"]["arm_2_cm_sph_bohr_wheeler_coul"]
    preds = {
        "P0_L0_reproduces_arm_2": abs(allm["L0_arm2_reproduction"] - mp.mpf(ref["binding_2542_median_pct"])) < mp.mpf("1e-40"),
        "P1_L1_light_le_10_and_heavy_ge_0p20": light["L1_no_recoil"] <= 10 and heavy["L1_no_recoil"] >= mp.mpf("0.20"),
        "P2_L2_light_gt_50": light["L2_recoil_everywhere"] > 50,
        "P3_L3_light_down_1pt_heavy_within_0p05": (light["L1_no_recoil"] - light["L3_three_term_all_closures"] >= 1)
        and abs(heavy["L3_three_term_all_closures"] - heavy["L1_no_recoil"]) <= mp.mpf("0.05"),
        "P4_some_arm_light_le_10_heavy_le_0p12_all_le_0p20": any(
            light[a] <= 10 and heavy[a] <= mp.mpf("0.12") and allm[a] <= mp.mpf("0.20") for a in arms
        ),
        "P5_no_arm_qbeta_below_13": all(qb[a] >= 13 for a in arms),
    }

    from _precision import fmt  # noqa: E402
    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402

    keep = (
        "binding_2542_median_pct", "binding_2542_signed_median_pct", "rest_mass_2542_median_ppm",
        "band_A_2_16_median_pct", "band_A_17_56_median_pct", "band_A_57_150_median_pct",
        "band_A_151_270_median_pct", "qbeta_1009_bare_two_mass_median_pct",
        "qalpha_1051_bare_two_mass_median_pct", "landmarks",
    )
    arms_out = {a: {k: v[k] for k in keep} | {"description": v["description"]} for a, v in arms.items()}
    src_hash = hashlib.sha256(SRC.read_bytes()).hexdigest()[:12]
    t_ms = (time.monotonic_ns() - t0) // 1_000_000

    wb = WitnessBuilder("light-heavy-one-model", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 (2026-12-29 accuracy map): six preregistered arms of the merged wave-2 binding "
        "producer (recoil rule; channel-count projection span and order) testing whether one binding "
        "model serves the light A 2-16 and heavy A 151-270 bands at once. selected = 'none', "
        "fitted_parameters = 0; projections fit FCC geometric counts only. Scope (a), nothing wired."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int(t_ms))
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0, "selected": "none", "q0Anchor": "proton",
        "preregistration": str(PREREG.relative_to(HERE.parent.parent)),
        "audit_doc": "docs/audits/2026-12-29-light-heavy-one-binding-model.md",
        "source_producer": SRC.name, "source_producer_sha256_12": src_hash,
    })
    wb.add_data("closures", {"all_A_ge_4": res["closures_all"], "producer_heavy_A_ge_68": res["closures_heavy"]})
    wb.add_data("arms", arms_out)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {
        "role": "experimental_comparison_target_only",
        "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
    })
    wb.add_assertion("P0_L0_reproduces_arm_2", 1 if preds["P0_L0_reproduces_arm_2"] else 0, 1, 0,
                     source="L0 equals the committed wave-2 arm_2 binding median")
    out = wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(f"Wrote {out} in {t_ms} ms")
    for a in arms:
        print(f"  {a:36s} light={fmt(light[a], 5)}% heavy={fmt(heavy[a], 4)}% all={fmt(allm[a], 4)}% "
              f"A17-56={arms[a]['band_A_17_56_median_pct'][:5]}% A57-150={arms[a]['band_A_57_150_median_pct'][:5]}% "
              f"Qb={fmt(qb[a], 4)}% Qa={arms[a]['qalpha_1051_bare_two_mass_median_pct'][:5]}%")
    for k, v in preds.items():
        print(f"  {k}: {'HOLDS' if v else 'FAILS'}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
