#!/usr/bin/env python3
# polynomial_q_not_applicable: exact channel sums on dilated truncated octahedra (the model's Wulff shape); q0-dependent weights from the wave-2 producer unchanged.
"""wulff_shape_constant_probe.py — target 5, step 6 (issue #21591, PR #21598).

Preregistered in PREREGISTRATION_wulff_shape_constant.md (pushed before scoring). Derives
the four-term leptodermous expansion of every channel on the model's equilibrium (Wulff)
shape, the regular truncated octahedron |x|+|y|+|z| <= 12t, max <= 8t, using the exact
constant-term formula of QOU/Nuclear/LeptodermousConstantTerm.lean. It then scores arms W1
(L1 plus the Wulff constant) and W2 (full Wulff expansion) against AME2020, at the
comparison boundary only.
"""
from __future__ import annotations

import inspect
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import mpmath as mp  # noqa: E402
import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402

import canted_isovector_rmf_2548_binding_collapse_probe as C  # noqa: E402
import light_heavy_one_model_probe as base  # noqa: E402
from q_parameter import q_at  # noqa: E402

CHAN = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")


def wulff_pts(t: int, octa: int = 12, cube: int = 8):
    r = octa * t
    return [(x, y, z) for x in range(-cube * t, cube * t + 1) for y in range(-cube * t, cube * t + 1)
            for z in range(-cube * t, cube * t + 1)
            if (x + y + z) % 2 == 0 and abs(x) + abs(y) + abs(z) <= r]


def fit(ts, ys):
    return list(mp.lu_solve(mp.matrix([[mp.mpf(t) ** k for k in range(4)] for t in ts]), mp.matrix(ys)))


def expand(a, e):
    """Per-nucleon coefficients of 1, A^-1/3, A^-2/3, A^-1 (constant term by the Lean formula)."""
    h = a[2] / (3 * a[3])

    def sh(c):
        o = [mp.mpf(0)] * 4
        for k in range(4):
            for j in range(k + 1):
                o[j] += c[k] * mp.binomial(k, j) * (-h) ** (k - j)
        return o

    aa, ee = sh(a), sh(e)
    a3, p, r = aa[3], aa[1], aa[0]
    al = a3 ** (-mp.mpf(1) / 3)
    return [ee[3] / a3, ee[2] * al ** 2, ee[1] * al - ee[3] * p * al ** 4,
            ee[0] - ee[3] * r / a3 - 2 * ee[2] * p / (3 * a3)]


def wulff_coeffs():
    set_compute_dps(60)
    src = inspect.getsource(C._eval_closed_td_fcc_95dps).split("    s2_cnt: dict[int, int]")[0]
    src += "    return se_tot, se_inter, sf_tot, st_tot, sh_tot, so_tot\n"
    cns = dict(C.__dict__)
    exec(src.replace("def _eval_closed_td_fcc_95dps(", "def ev("), cns)
    q0 = mp.mpf(str(q_at(60)))
    one = mp.mpf(1)
    esh = {-1: one}
    for kc in range(5):
        esh[kc] = (q0 ** 3 / (q0 ** 2 + 1)) * (one / mp.sqrt(q0)) ** kc
    vals = {}
    for t in range(1, 6):
        p = wulff_pts(t)
        vals[t] = (len(p), cns["ev"](len(p), p, esh, {}, {}, one))
    use = [2, 3, 4, 5]
    a = fit(use, [mp.mpf(vals[t][0]) for t in use])
    out, chk = {}, {}
    for ic, cn in enumerate(CHAN):
        e = fit(use, [vals[t][1][ic] for t in use])
        out[cn] = expand(a, e)
        chk[cn] = abs(vals[1][1][ic] - mp.fsum(e[k] for k in range(4)))
    return out, chk, [vals[t][0] for t in sorted(vals)]


HOOKS = list(base.HOOKS)
HOOKS[4] = (HOOKS[4][0], HOOKS[4][1].replace(
    "        if FLAGS['PROJ'] in ('all3', 'all4', 'heavy3'):",
    "        if FLAGS['PROJ'] == 'W1':\n"
    "            c0, c1 = proj2[name]\n"
    "            return af * (c0 - c1 * a_m13) + WULFF[name][3]\n"
    "        if FLAGS['PROJ'] == 'W2':\n"
    "            _w = WULFF[name]\n"
    "            return af * (_w[0] + _w[1] * a_m13 + _w[2] * a_m13 ** 2) + _w[3]\n"
    "        if FLAGS['PROJ'] in ('all3', 'all4', 'heavy3'):"))
HOOKS[-1] = (HOOKS[-1][0],
             "    DUMP['w'] = dict(b_like=b_like, b_pn=b_pn, w_face=w_face, w_tet=w_tet, w_hinge=w_hinge, w_oct=w_oct)\n"
             + HOOKS[-1][1])
ARMS = [
    ("L1_no_recoil", "off", "heavy2", "reference: arm_2 with the recoil off at every A"),
    ("W1_L1_plus_wulff_constant", "off", "W1", "L1 plus the Wulff-shape constant term per channel"),
    ("W2_full_wulff_expansion", "off", "W2", "every channel's smooth term from the exact Wulff-shape expansion"),
]


def main() -> int:
    t0 = time.monotonic_ns()
    wulff, chk, sizes = wulff_coeffs()
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor mismatch: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": ARMS, "RESULTS": {},
                "DUMP": {}, "WULFF": wulff}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    w = ns["DUMP"]["w"]
    mpx = ns["mp"]
    wt = {"Se_tot": w["b_like"], "Se_inter": w["b_pn"] - w["b_like"], "Sf_tot": w["w_face"], "St_tot": w["w_tet"],
          "Sh_tot": w["w_hinge"], "So_tot": w["w_oct"] * 2 / 3}
    tot = [mpx.fsum(mpx.mpf(str(wulff[c][k])) * wt[c] for c in CHAN) for k in range(4)]
    arms = ns["RESULTS"]["arms"]
    keys = ("band_A_2_16_median_pct", "band_A_17_56_median_pct", "band_A_57_150_median_pct",
            "band_A_151_270_median_pct", "binding_2542_median_pct", "bound_2542_count")
    table = {a: {k: arms[a][k] for k in keys} for a in arms}
    g = lambda a, k: mpx.mpf(arms[a][k])  # noqa: E731
    preds = {
        "Q1_W1_heavy_worse_than_L1": g("W1_L1_plus_wulff_constant", keys[3]) > g("L1_no_recoil", keys[3]),
        "Q2_W2_heavy_not_below_0p12": g("W2_full_wulff_expansion", keys[3]) >= mpx.mpf("0.12"),
        "Q3_W2_light_below_15": g("W2_full_wulff_expansion", keys[0]) < 15,
        "Q4_W2_all_worse_than_L1": g("W2_full_wulff_expansion", keys[4]) > g("L1_no_recoil", keys[4]),
    }
    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402
    wb = WitnessBuilder("wulff-shape-constant", engine="mpmath", output_dir=HERE)
    wb.set_description("Target 5 step 6 (preregistered): the model's Wulff (equilibrium) shape, its exact four-term "
                       "expansion and constant term, scored as arms W1/W2 against AME2020.")
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_wulff_shape_constant.md")
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "selected": "none", "q0Anchor": "proton",
                                      "shape_rule": "least surface energy (Wulff), model energy only"})
    wb.add_data("wulff_shape", {"definition": "|x|+|y|+|z| <= 12t, max(|x|,|y|,|z|) <= 8t (FCC, x+y+z even)",
                                "site_counts_t1_5": sizes})
    wb.add_data("wulff_total_per_nucleon_coeffs_MeV", {"volume": mpx.nstr(tot[0], 10), "A^-1/3": mpx.nstr(tot[1], 10),
                                                       "A^-2/3": mpx.nstr(tot[2], 10), "constant": mpx.nstr(tot[3], 10)})
    wb.add_data("cubic_holdout_t1_abs_residual_max", mp.nstr(max(chk.values()), 3))
    wb.add_data("arms", table)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, v in preds.items():
        wb.add_assertion(k, "1" if v else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print("wulff total coeffs", [mpx.nstr(x, 8) for x in tot], "holdout", mp.nstr(max(chk.values()), 3))
    for a, v in table.items():
        print(a, {k: str(x)[:7] for k, x in v.items()})
    print(preds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
