#!/usr/bin/env python3
# polynomial_q_not_applicable: corpus-derived cell over-counting readings (hinge removal, whole-face port cap) on the recoil-free wave-2 binding with the Coulomb energy completed by the Slater exchange term, at the proton-pinned q0; scored against AME2020 at the comparison boundary only.
"""cell_overcounting_heavy_probe.py — target 5, step 11.

Preregistration: PREREGISTRATION_cell_overcounting_heavy.md (pushed before this file ran).
Reference: L1 + derived Coulomb exchange (step 10b). Readings K1 (no hinges), K2 (face mass capped at A,
Lean card_triangles_le_card), K1+K2; per-channel needed removal fractions as a diagnostic. Nothing wired.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
import mpmath as mp  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
import heavy_residual_shape_diagnostic as diag  # noqa: E402

ARMS = [("L1_no_recoil", "off", "heavy2", "recoil off at every A")]
CHANNELS = ("like_edges", "pn_edge_excess", "faces", "tets", "hinges", "octs")


def main() -> int:
    t0 = time.monotonic_ns()
    set_compute_dps(60)
    d = mp.mpf(3) / 2 * LAMBDA_BAR_PI_FM
    r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * d
    c1 = mp.mpf(3) / 5 * alpha_em_hbar_c_mev_fm() / r0
    c4 = mp.mpf(5) / 4 * mp.cbrt(3 / (2 * mp.pi)) ** 2 * c1

    text = diag.base.SRC.read_text(encoding="utf-8")
    hooks = list(diag.HOOKS)
    hooks[-1] = (
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n",
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n"
        "            RESID.setdefault(arm_id, []).append((z, n, a, bp, b_ame, in_2542))\n",
    )
    hooks.append(("    coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)\n",
                  "    coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)\n    COUL.update(c0=coul_c0, c2=coul_c2)\n"))
    hooks.append(("            kin = -a_kin_k1 * (df * df) / (af * (one + kappa_weyl * a_m13))\n",
                  "            CH.setdefault((arm_id, z, n), (_ch_smooth(\"Se_tot\", af, a_m13) * b_like, "
                  "_ch_smooth(\"Se_inter\", af, a_m13) * ue * (b_pn - b_like), _ch_smooth(\"Sf_tot\", af, a_m13) * w_face * uc, "
                  "_ch_smooth(\"St_tot\", af, a_m13) * w_tet * (uc * uc), _ch_smooth(\"Sh_tot\", af, a_m13) * w_hinge * (uc ** 4), "
                  "_ch_smooth(\"So_tot\", af, a_m13) * w_oct * two_thirds * uc, _ch_smooth(\"Sf_tot\", af, a_m13), uc, w_face))\n"
                  "            kin = -a_kin_k1 * (df * df) / (af * (one + kappa_weyl * a_m13))\n"))
    for old, new in hooks:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor matched {text.count(old)} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(diag.base.SRC), "LH_ARMS": ARMS, "RESID": {}, "DUMP": {}, "COUL": {}, "CH": {}}
    exec(compile(text, str(diag.base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    rows = [r for r in ns["RESID"]["L1_no_recoil"] if r[5]]
    ch = {(z, n): v for (arm, z, n), v in ns["CH"].items() if arm == "L1_no_recoil"}

    def e1(r):  # Coulomb exchange energy, + = repulsive
        z, a = mp.mpf(r[0]), mp.mpf(r[2])
        return (c1 * z - c4 * z ** (mp.mpf(4) / 3)) / mp.cbrt(a)

    def k1(r):  # binding removed by dropping hinges
        c = ch.get((r[0], r[1]))
        return c[4] if c else mp.mpf(0)

    def k2(r):  # binding removed by capping face mass at A
        c = ch.get((r[0], r[1]))
        if not c:
            return mp.mpf(0)
        excess = c[6] - r[2]
        return c[8] * c[7] * excess if excess > 0 else mp.mpf(0)

    readings = {"ref_L1+exchange": lambda r: 0, "K1_no_hinges": k1, "K2_face_cap_A": k2,
                "K1+K2": lambda r: k1(r) + k2(r)}

    def resid(r, fn):  # + = over-bound
        return r[3] - e1(r) - fn(r) - r[4]

    def bands(fn):
        out = {}
        for name, lo, hi in [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270), ("all", 2, 400)]:
            s = sorted(abs(resid(r, fn) / r[4]) for r in rows if lo <= r[2] <= hi)
            out[name] = mp.nstr(s[len(s) // 2] * 100, 6)
        return out

    def smean(fn, lo, hi):
        xs = [resid(r, fn) for r in rows if lo <= r[2] <= hi]
        return mp.fsum(xs) / len(xs)

    table = {k: bands(fn) for k, fn in readings.items()}
    signed = {k: {b: mp.nstr(smean(fn, lo, hi), 6) for b, lo, hi in
                  [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270)]}
              for k, fn in readings.items()}
    heavy = [r for r in rows if r[2] >= 50 and (r[0], r[1]) in ch]
    frac, rms_after = {}, {}
    for j, name in enumerate(CHANNELS):
        num = mp.fsum(resid(r, readings["ref_L1+exchange"]) * ch[(r[0], r[1])][j] for r in heavy)
        den = mp.fsum(ch[(r[0], r[1])][j] ** 2 for r in heavy)
        s = num / den
        frac[name] = mp.nstr(s, 8)
        rms_after[name] = mp.nstr(mp.sqrt(mp.fsum((resid(r, readings["ref_L1+exchange"]) - s * ch[(r[0], r[1])][j]) ** 2 for r in heavy) / len(heavy)), 6)
    rms_after["none"] = mp.nstr(mp.sqrt(mp.fsum(resid(r, readings["ref_L1+exchange"]) ** 2 for r in heavy) / len(heavy)), 6)

    def v(k, b):
        return mp.mpf(table[k][b])
    arms = [k for k in table if k != "ref_L1+exchange"]
    p4 = [k for k in arms if v(k, "A_2_16") <= 10 and v(k, "A_151_270") <= mp.mpf("0.12") and v(k, "all") <= mp.mpf("0.20")]
    preds = {
        "P1_K1_overcorrects_below_minus20": smean(k1, 151, 270) < -20,
        "P2_K2_overcorrects_below_minus200": smean(k2, 151, 270) < -200,
        "P3_every_needed_fraction_below_25pct": all(abs(mp.mpf(x)) < mp.mpf("0.25") for x in frac.values()),
        "P4_no_arm_meets_target5": not p4,
    }

    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("cell-overcounting-heavy", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 11: corpus-derived cell over-counting readings (hinge removal; face mass capped at A by "
        "the degree-three triangle bound) on the recoil-free wave-2 binding with Coulomb exchange added, over "
        "the 2542 AME2020 nuclei; per-channel needed removal fractions as a diagnostic. Nothing wired."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_cell_overcounting_heavy.md")
    wb.add_data("lean", ["QOU.Nuclear.FacePortSharing.card_triangles_le_card"])
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "q0Anchor": "proton",
                                      "note": "K1, K2 corpus-derived; needed fractions are measurements, not arms"})
    wb.add_data("median_abs_error_pct", table)
    wb.add_data("mean_signed_residual_MeV", signed)
    wb.add_data("needed_removal_fraction_A_ge_50", frac)
    wb.add_data("rms_A_ge_50_after_MeV", rms_after)
    wb.add_data("arms_meeting_P4", p4)
    wb.add_data("predictions", {k: bool(x) for k, x in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, x in preds.items():
        wb.add_assertion(k, "1" if x else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save({"q0Anchor": "proton"})
    for k, t in table.items():
        print(f"{k:20s} {t['A_2_16']:>9} {t['A_17_56']:>9} {t['A_57_150']:>9} {t['A_151_270']:>9} {t['all']:>9}")
    print(signed)
    print(frac)
    print(rms_after)
    print(preds, p4)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
