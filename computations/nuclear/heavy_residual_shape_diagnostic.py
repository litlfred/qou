#!/usr/bin/env python3
# polynomial_q_not_applicable: diagnostic only; signed binding residual of the recoil-free wave-2 model (L1) by A band and by neutron excess, plus the leptodermous expansion of the model's own closure energies.
"""heavy_residual_shape_diagnostic.py — target 5, step 4 (issue #21591, PR #21598).

Diagnostic, not a model: no arm here is scored as a prediction. Reports
1. the signed residual B_model - B_AME of the recoil-free arm L1 by A band and, at
   A >= 150, by neutron excess I = (N - Z)/A (AME2020 at the comparison boundary);
2. the leptodermous fit E(A) = A (c0 + c1 A^-1/3 + c2 A^-2/3 + c3 A^-1) of the model's
   own exact closure energies (uniform isospin factors), to see whether the model's
   geometry fixes the constant (A^0) term. No measured value enters part 2.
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
HOOKS.append((
    "            sgn_pct = (bp - b_ame) / b_ame * hundred\n",
    "            sgn_pct = (bp - b_ame) / b_ame * hundred\n"
    "            RESID.setdefault(arm_id, []).append((z, n, a, bp - b_ame, in_2542))\n",
))
HOOKS[-2] = (
    HOOKS[-2][0],
    "    DUMP['td'] = {ac: td_all_vals[ac] for ac in all_td}\n"
    "    DUMP['heavy'] = list(heavy_td_shells)\n"
    "    DUMP['w'] = dict(b_like=b_like, b_pn=b_pn, w_face=w_face, w_tet=w_tet, w_hinge=w_hinge, w_oct=w_oct)\n"
    + HOOKS[-2][1],
)
ARMS = [("L1_no_recoil", "off", "heavy2", "recoil off at every A")]


def main() -> int:
    t0 = time.monotonic_ns()
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        c = text.count(old)
        if c != 1:
            raise SystemExit(f"hook anchor matched {c} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": ARMS, "RESID": {}, "DUMP": {}}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    mp = ns["mp"]
    rows = [r for r in ns["RESID"]["L1_no_recoil"] if r[4]]

    def band(lo, hi, pred=lambda r: True):
        s = sorted(r[3] for r in rows if lo <= r[2] < hi and pred(r))
        return {"n": len(s), "mean_MeV": mp.nstr(mp.fsum(s) / len(s), 6), "median_MeV": mp.nstr(s[len(s) // 2], 6)} if s else None

    bands = {f"A_{lo}_{hi - 1}": band(lo, hi) for lo, hi in
             [(5, 9), (9, 13), (13, 17), (17, 25), (25, 40), (40, 57), (57, 100), (100, 150), (150, 200), (200, 240), (240, 300)]}
    third = mp.mpf(1) / 3
    ibands = {}
    for lo, hi in [("0", "0.12"), ("0.12", "0.18"), ("0.18", "0.22"), ("0.22", "0.3")]:
        ibands[f"I_{lo}_{hi}"] = band(150, 300, lambda r, lo=lo, hi=hi: mp.mpf(lo) <= mp.mpf(r[1] - r[0]) / r[2] < mp.mpf(hi))

    w = ns["DUMP"]["w"]

    def energy(ac):
        se, si, sf, st, sh, so = ns["DUMP"]["td"][ac][:6]
        return (se * w["b_like"] + si * (w["b_pn"] - w["b_like"]) + sf * w["w_face"] + st * w["w_tet"]
                + sh * w["w_hinge"] + so * w["w_oct"] * mp.mpf(2) / 3)

    lep = {}
    span = ns["DUMP"]["heavy"]
    for order in (2, 3, 4):
        mat = mp.matrix(order, order)
        rhs = mp.matrix(order, 1)
        for ac in span:
            bas = [mp.mpf(ac) ** (1 - k * third) for k in range(order)]
            e = energy(ac)
            for i in range(order):
                rhs[i] += bas[i] * e
                for j in range(order):
                    mat[i, j] += bas[i] * bas[j]
        c = mp.lu_solve(mat, rhs)
        res = [energy(ac) - mp.fsum(c[k] * mp.mpf(ac) ** (1 - k * third) for k in range(order)) for ac in span]
        lep[f"order_{order}"] = {"coefficients_MeV": [mp.nstr(c[k], 8) for k in range(order)],
                                 "max_abs_closure_residual_MeV": mp.nstr(max(abs(x) for x in res), 6)}

    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("heavy-residual-shape-diagnostic", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 4 (diagnostic): signed binding residual of the recoil-free wave-2 model by A band and "
        "neutron excess, and the leptodermous fit of the model's own closure energies. Not a prediction."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("anti_fit_protocol", {"fitted_parameters": 0, "selected": "none", "q0Anchor": "proton",
                                      "role": "diagnostic; no arm is scored as a prediction"})
    wb.add_data("signed_residual_L1_by_A", bands)
    wb.add_data("signed_residual_L1_A_ge_150_by_I", ibands)
    wb.add_data("closure_energy_leptodermous_fit", {"closures": span, **lep})
    wb.add_data("comparison_boundary_experimental", {
        "role": "experimental_comparison_target_only",
        "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
    })
    wb.add_assertion("residual_rows_present", 1 if len(rows) > 2000 else 0, 1, 0, source="L1 residuals captured")
    wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    for k, v in bands.items():
        print(k, v)
    for k, v in ibands.items():
        print(k, v)
    for k, v in lep.items():
        print(k, v)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
