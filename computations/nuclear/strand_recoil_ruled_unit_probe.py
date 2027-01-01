#!/usr/bin/env python3
# polynomial_q_not_applicable: centre-of-mass zero-point of the strand network on the ruled energy unit U-1 at the proton-pinned q0; scored against AME2020 at the comparison boundary only.
"""strand_recoil_ruled_unit_probe.py — target 5, step 9.

Preregistration: PREREGISTRATION_strand_recoil_ruled_unit.md (pushed before this file ran).
Recoil R = (3/2) m E_w (full) or (3/4) m E_w (kinetic), E_w from the ruled unit U-1 by five named routes
(Lean QOU.Nuclear.StrandHarmonic.recoil_sq_of_units), subtracted at every A from the wave-2 arms L1
(no recoil) and L3 (three-term projection over all closures). No parameter is chosen against data.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE.parent.parent / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(HERE.parent.parent / "tools" / "qou-substrate" / "python"))
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qbeta import qbeta_e0  # noqa: E402
import heavy_residual_shape_diagnostic as diag  # noqa: E402

ARMS = [("L1_no_recoil", "off", "heavy2", "recoil off at every A"),
        ("L3_three_term_all_closures", "off", "all3", "three-term projection over all closures A>=4, no recoil")]


def main() -> int:
    t0 = time.monotonic_ns()
    set_compute_dps(60)
    q = mp.mpf(q_at())
    m = mp.sqrt((q - 1) ** 2 / q)
    E = mp.mpf(qbeta_e0.canonical())
    hbarc = mp.mpf("197.3269804")
    M = mp.mpf("938.918")
    lbar = hbarc / mp.mpf("139.57039")
    d = mp.mpf(3) / 2 * lbar
    routes = {"D0": E}
    for ln, ell in (("d", d), ("l", lbar)):
        for c in (1, 2):
            routes[f"D{ln}{c}"] = hbarc / ell * mp.sqrt(c * E / M)
    # Lean identity check per route: 4 R^2 (q M l^2) = 9 c (q-1)^2 E (hbar c)^2
    for key in ("Dd1", "Dd2", "Dl1", "Dl2"):
        ell = d if key[1] == "d" else lbar
        c = int(key[2])
        rec = mp.mpf(3) / 2 * m * routes[key]
        if abs(4 * rec ** 2 * q * M * ell ** 2 - 9 * c * (q - 1) ** 2 * E * hbarc ** 2) > mp.mpf("1e-40"):
            raise SystemExit(f"recoil_sq_of_units identity fails for {key}")

    text = diag.base.SRC.read_text(encoding="utf-8")
    hooks = list(diag.HOOKS)
    hooks[-1] = (
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n",
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n"
        "            RESID.setdefault(arm_id, []).append((z, n, a, bp, b_ame, in_2542))\n",
    )
    for old, new in hooks:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor matched {text.count(old)} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(diag.base.SRC), "LH_ARMS": ARMS, "RESID": {}, "DUMP": {}}
    exec(compile(text, str(diag.base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    base_rows = {k: [r for r in ns["RESID"][k] if r[5]] for k, *_ in ARMS}

    def bands(err_rows):
        out = {}
        for name, lo, hi in [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270), ("all", 2, 400)]:
            s = sorted(abs(e) for a, e in err_rows if lo <= a <= hi)
            out[name] = mp.nstr(s[len(s) // 2] * 100, 6) if s else None
        return out

    table, recoils = {}, {}
    for bk, rows in base_rows.items():
        table[bk] = bands([(r[2], (r[3] - r[4]) / r[4]) for r in rows])
        for rk, Ew in routes.items():
            for nm, coef in (("full", mp.mpf(3) / 2), ("kin", mp.mpf(3) / 4)):
                rec = coef * m * Ew
                recoils[f"{rk}_{nm}"] = mp.nstr(rec, 10)
                table[f"{bk}+{rk}_{nm}"] = bands([(r[2], (r[3] - rec - r[4]) / r[4]) for r in rows])

    def v(k, b):
        return mp.mpf(table[k][b])
    l1 = [k for k in table if k.startswith("L1_no_recoil+")]
    l3 = [k for k in table if k.startswith("L3_three_term_all_closures+")]
    p4 = [k for k in l1 + l3 if v(k, "A_2_16") <= 10 and v(k, "A_151_270") <= mp.mpf("0.12") and v(k, "all") <= mp.mpf("0.20")]
    preds = {
        "C1_every_L1_arm_improves_heavy": all(v(k, "A_151_270") < v("L1_no_recoil", "A_151_270") for k in l1),
        "C2_every_L3_arm_worsens_light": all(v(k, "A_2_16") > v("L3_three_term_all_closures", "A_2_16") for k in l3),
        "C3_no_arm_meets_P4": not p4,
        "C4_best_heavy_above_0p12": min(v(k, "A_151_270") for k in l1 + l3) > mp.mpf("0.12"),
    }

    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("strand-recoil-ruled-unit", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 9: the strand network's centre-of-mass zero-point energy on the ruled energy unit U-1 "
        "(five named routes to a frequency unit), subtracted at every A from the wave-2 arms L1 and L3, scored "
        "against AME2020. Nothing wired."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_strand_recoil_ruled_unit.md")
    wb.add_data("lean", ["QOU.Nuclear.StrandHarmonic.energy_uniform", "QOU.Nuclear.StrandHarmonic.recoil_sq_of_units"])
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "selected": "none", "q0Anchor": "proton",
                                      "note": "E = ruled U-1; five frequency routes named; every arm reported"})
    wb.add_data("U1_MeV", mp.nstr(E, 20))
    wb.add_data("E_omega_MeV", {k: mp.nstr(x, 12) for k, x in routes.items()})
    wb.add_data("recoil_MeV", recoils)
    wb.add_data("median_abs_error_pct", table)
    wb.add_data("arms_meeting_P4", p4)
    wb.add_data("predictions", {k: bool(x) for k, x in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, x in preds.items():
        wb.add_assertion(k, "1" if x else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save(extra={"q0Anchor": "proton", "q0Value": str(q)})
    for k, t in table.items():
        print(f"{k:48s} {t['A_2_16']:>9} {t['A_17_56']:>9} {t['A_57_150']:>9} {t['A_151_270']:>9} {t['all']:>9}")
    print(preds, p4)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
