#!/usr/bin/env python3
# polynomial_q_not_applicable: least-squares smoothing of exact radial-fill channel sums over every A; q0-dependent weights from the wave-2 producer unchanged.
"""smoothed_constant_term_probe.py — target 5, step 5 (issue #21591, PR #21598).

Preregistered in PREREGISTRATION_smoothed_constant_term.md (pushed before this ran). Smooths
the producer's exact channel sums over every filling A in [68, 340] with the four-term
leptodermous basis, reads off the constant term, and scores arms S1-S3 (no recoil) against
AME2020 at the comparison boundary only.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import light_heavy_one_model_probe as base  # noqa: E402

HOOKS = list(base.HOOKS)
HOOKS[4] = (HOOKS[4][0], HOOKS[4][1].replace(
    "        if FLAGS['PROJ'] in ('all3', 'all4', 'heavy3'):",
    "        if FLAGS['PROJ'] in SMOOTH_FITS:\n"
    "            _cs = SMOOTH_FITS[FLAGS['PROJ']][name]\n"
    "            _bas = [(-a_m13) ** k if k == 1 else a_m13 ** k for k in range(len(_cs))]\n"
    "            return af * mp.fsum(c * b for c, b in zip(_cs, _bas))\n"
    "        if FLAGS['PROJ'] in ('all3', 'all4', 'heavy3'):"))
_H5 = HOOKS[5][1].rsplit("    ys_coul = [\n", 1)[0]
HOOKS[5] = (HOOKS[5][0], _H5 + (
    "    def _lsq(_acs, _vals, _order):\n"
    "        _out = {}\n"
    "        for ic, cn in enumerate(chan_names):\n"
    "            mat = mp.matrix(_order, _order); rhs = mp.matrix(_order, 1)\n"
    "            for ac in _acs:\n"
    "                u = mp.mpf(ac) ** (-one / three); y = _vals[ac][ic] / mp.mpf(ac)\n"
    "                bas = [(-u) ** k if k == 1 else u ** k for k in range(_order)]\n"
    "                for i in range(_order):\n"
    "                    rhs[i] += bas[i] * y\n"
    "                    for j in range(_order):\n"
    "                        mat[i, j] += bas[i] * bas[j]\n"
    "            sol = mp.lu_solve(mat, rhs)\n"
    "            _out[cn] = [sol[k] for k in range(_order)]\n"
    "        return _out\n"
    "    _every = {ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit) for ac in range(44, 341)}\n"
    "    SMOOTH_FITS['S1'] = _lsq(range(68, 341), _every, 4)\n"
    "    SMOOTH_FITS['S2'] = _lsq(range(68, 341), _every, 3)\n"
    "    SMOOTH_FITS['S3'] = _lsq(heavy_td_shells, _every, 4)\n"
    "    SMOOTH_FITS['W44'] = _lsq(range(44, 341), _every, 4)\n"
    "    SMOOTH_FITS['W300'] = _lsq(range(68, 301), _every, 4)\n"
    "    ys_coul = [\n"
))
HOOKS[-1] = (HOOKS[-1][0],
             "    DUMP['w'] = dict(b_like=b_like, b_pn=b_pn, w_face=w_face, w_tet=w_tet, w_hinge=w_hinge, w_oct=w_oct)\n"
             + HOOKS[-1][1])
ARMS = [
    ("L1_no_recoil", "off", "heavy2", "reference: arm_2 with the recoil off at every A"),
    ("S1_smoothed_four_term", "off", "S1", "four-term fit over every A in [68,340], no recoil"),
    ("S2_smoothed_three_term", "off", "S2", "control: three-term fit over every A in [68,340], no recoil"),
    ("S3_closures_four_term", "off", "S3", "control: four-term fit over the 12 closures, no recoil"),
]


def main() -> int:
    t0 = time.monotonic_ns()
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor mismatch: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": ARMS, "RESULTS": {},
                "DUMP": {}, "SMOOTH_FITS": {}}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    mp = ns["mp"]
    w = ns["DUMP"]["w"]
    fits = ns["SMOOTH_FITS"]

    def total_const(f):
        c = {k: v[3] for k, v in f.items()}
        return (c["Se_tot"] * w["b_like"] + c["Se_inter"] * (w["b_pn"] - w["b_like"]) + c["Sf_tot"] * w["w_face"]
                + c["St_tot"] * w["w_tet"] + c["Sh_tot"] * w["w_hinge"] + c["So_tot"] * w["w_oct"] * 2 / 3)

    consts = {k: total_const(fits[k]) for k in ("S1", "S3", "W44", "W300")}
    arms = ns["RESULTS"]["arms"]
    print("constants", {k: mp.nstr(v, 8) for k, v in consts.items()})
    for k, v in arms.items():
        print(k, {kk: v[kk] for kk in list(v)[:14]} if isinstance(v, dict) else v)
    keys = ("band_A_2_16_median_pct", "band_A_17_56_median_pct", "band_A_57_150_median_pct",
            "band_A_151_270_median_pct", "binding_2542_median_pct", "binding_2542_mean_pct", "bound_2542_count")
    table = {a: {k: arms[a][k] for k in keys} for a in arms}
    med = {a: mp.mpf(arms[a]["band_A_2_16_median_pct"]) for a in arms}
    hv = {a: mp.mpf(arms[a]["band_A_151_270_median_pct"]) for a in arms}
    al = {a: mp.mpf(arms[a]["binding_2542_median_pct"]) for a in arms}
    s1 = "S1_smoothed_four_term"
    preds = {
        "P1_S1_constant_in_minus12_0": -12 <= consts["S1"] <= 0,
        "P2_S1_heavy_below_0p12": hv[s1] < mp.mpf("0.12"),
        "P3_S1_light_no_worse_than_L1": med[s1] <= med["L1_no_recoil"],
        "P4_constant_window_stable_2MeV": max(abs(consts["W44"] - consts["S1"]), abs(consts["W300"] - consts["S1"])) < 2,
        "P5_S1_all_below_L1": al[s1] < al["L1_no_recoil"],
    }
    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402
    wb = WitnessBuilder("smoothed-constant-term", engine="mpmath", output_dir=HERE)
    wb.set_description("Target 5 step 5 (preregistered): constant term of the radial fill smoothed over every A in [68,340]; arms S1-S3, no recoil.")
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_smoothed_constant_term.md")
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "selected": "none", "q0Anchor": "proton",
                                      "note": "least squares is over the model's own channel sums, never over AME"})
    wb.add_data("total_constant_term_MeV", {k: mp.nstr(v, 10) for k, v in consts.items()})
    wb.add_data("arms", table)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, v in preds.items():
        wb.add_assertion(k, "1" if v else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(preds)
    print("elapsed_s", (time.monotonic_ns() - t0) / 1e9)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
