#!/usr/bin/env python3
# polynomial_q_not_applicable: literature macroscopic terms (Slater Coulomb exchange on the model's own radius, congruence energy, surface symmetry) added to the recoil-free wave-2 binding at the proton-pinned q0; scored against AME2020 at the comparison boundary only.
"""heavy_second_term_literature_probe.py — target 5, step 10.

Preregistration: PREREGISTRATION_heavy_second_term_literature.md (pushed before this file ran).
E1 Coulomb exchange with derived c1, c4 on r0_fcc; E2 congruence energy (Myers-Swiatecki 1997, diagnostic
only, a fit in its source); needed single-shape coefficients reported as a measurement of the gap.
Nothing is wired.
"""
from __future__ import annotations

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
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
import heavy_residual_shape_diagnostic as diag  # noqa: E402

ARMS = [("L1_no_recoil", "off", "heavy2", "recoil off at every A")]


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
    for old, new in hooks:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor matched {text.count(old)} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(diag.base.SRC), "LH_ARMS": ARMS, "RESID": {}, "DUMP": {}, "COUL": {}}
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

    rows = base_rows["L1_no_recoil"]

    def iso(r):
        return mp.mpf(abs(r[1] - r[0])) / r[2]

    def e1(r):  # energy, + = repulsive
        z, a = mp.mpf(r[0]), mp.mpf(r[2])
        return (c1 * z - c4 * z ** (mp.mpf(4) / 3)) / mp.cbrt(a)

    def e2(r):
        return -10 * mp.exp(-mp.mpf("4.2") * iso(r))

    def score(fn):
        return bands([(r[2], (r[3] - fn(r) - r[4]) / r[4]) for r in rows])

    table = {"L1": score(lambda r: 0), "L1+E1_coulomb_exchange_derived": score(e1),
             "L1+E2_congruence_literature": score(e2)}
    shapes = {
        "const": lambda r: mp.mpf(1),
        "A^-1/3": lambda r: 1 / mp.cbrt(r[2]),
        "Z^4/3 A^-1/3": lambda r: mp.mpf(r[0]) ** (mp.mpf(4) / 3) / mp.cbrt(r[2]),
        "I^2 A^2/3": lambda r: iso(r) ** 2 * mp.cbrt(r[2]) ** 2,
        "exp(-4.2|I|)": lambda r: mp.exp(-mp.mpf("4.2") * iso(r)),
    }
    heavy = [r for r in rows if r[2] >= 50]
    needed, rms_after = {}, {}
    for k, s in shapes.items():
        num = mp.fsum((r[3] - r[4]) * s(r) for r in heavy)
        den = mp.fsum(s(r) ** 2 for r in heavy)
        needed[k] = mp.nstr(num / den, 8)
        kk = num / den
        rms_after[k] = mp.nstr(mp.sqrt(mp.fsum((r[3] - r[4] - kk * s(r)) ** 2 for r in heavy) / len(heavy)), 6)
    rms_after["none"] = mp.nstr(mp.sqrt(mp.fsum((r[3] - r[4]) ** 2 for r in heavy) / len(heavy)), 6)
    h150 = [r for r in rows if r[2] >= 150]
    xs = [shapes["Z^4/3 A^-1/3"](r) for r in h150]
    ys = [r[3] - r[4] for r in h150]
    mx, my = mp.fsum(xs) / len(xs), mp.fsum(ys) / len(ys)
    pear = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.sqrt(
        mp.fsum((x - mx) ** 2 for x in xs) * mp.fsum((y - my) ** 2 for y in ys))
    e1_pb = e1((82, 126, 208))

    coul_c0 = ns["COUL"]["c0"]

    def signed_mean(fn, lo, hi):
        xs = [r[3] - fn(r) - r[4] for r in rows if lo <= r[2] <= hi]
        return mp.fsum(xs) / len(xs)
    band_lims = [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270)]
    signed = {nm: {b: mp.nstr(signed_mean(fn, lo, hi), 6) for b, lo, hi in band_lims}
              for nm, fn in (("L1", lambda r: 0), ("L1+E1", e1))}

    def v(k, b):
        return mp.mpf(table[k][b])
    arms = [k for k in table if k != "L1"]
    p4 = [k for k in arms if v(k, "A_2_16") <= 10 and v(k, "A_151_270") <= mp.mpf("0.12") and v(k, "all") <= mp.mpf("0.20")]
    preds = {
        "H1_E1_worsens_heavy": v("L1+E1_coulomb_exchange_derived", "A_151_270") > v("L1", "A_151_270"),
        "H2_E2_worsens_heavy": v("L1+E2_congruence_literature", "A_151_270") > v("L1", "A_151_270"),
        "H3_no_arm_meets_P4": not p4,
        "H4_residual_anticorrelates_with_exchange_shape": pear < 0,
        "H5_surface_symmetry_needed_coefficient_positive": mp.mpf(needed["I^2 A^2/3"]) > 0,
        "H6_model_coulomb_c0_within_2pct_of_c1": abs(coul_c0 - c1) / c1 < mp.mpf("0.02"),
        "H7_with_E1_heavy_signed_mean_above_20MeV": signed_mean(e1, 151, 270) > 20,
    }

    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("heavy-second-term-literature", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 10: literature macroscopic terms (Slater Coulomb exchange on the model's own radius, "
        "Myers-Swiatecki congruence energy, surface symmetry) against the recoil-free wave-2 binding over the "
        "2542 AME2020 nuclei; needed single-shape coefficients reported as a measurement of the heavy gap. "
        "Nothing wired."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_heavy_second_term_literature.md")
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "q0Anchor": "proton",
                                      "note": "E1 coefficients derived from r0_fcc; E2 published (diagnostic only); needed coefficients are measurements, not arms"})
    wb.add_data("r0_fm", mp.nstr(r0, 15))
    wb.add_data("c1_MeV", mp.nstr(c1, 15))
    wb.add_data("c4_MeV", mp.nstr(c4, 15))
    wb.add_data("model_coul_c0_MeV", mp.nstr(coul_c0, 15))
    wb.add_data("model_coul_c2_MeV", mp.nstr(ns["COUL"]["c2"], 15))
    wb.add_data("mean_signed_residual_MeV", signed)
    wb.add_data("E1_at_208Pb_MeV", mp.nstr(e1_pb, 10))
    wb.add_data("median_abs_error_pct", table)
    wb.add_data("needed_coefficient_A_ge_50_MeV", needed)
    wb.add_data("rms_residual_A_ge_50_after_needed_coefficient_MeV", rms_after)
    wb.add_data("pearson_residual_vs_Z43A13_A_ge_150", mp.nstr(pear, 8))
    wb.add_data("arms_meeting_P4", p4)
    wb.add_data("predictions", {k: bool(x) for k, x in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, x in preds.items():
        wb.add_assertion(k, "1" if x else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save(extra={"q0Anchor": "proton", "q0Value": str(q_at())})
    for k, t in table.items():
        print(f"{k:36s} {t['A_2_16']:>9} {t['A_17_56']:>9} {t['A_57_150']:>9} {t['A_151_270']:>9} {t['all']:>9}")
    print("c1", c1, "c4", c4, "E1(208Pb)", e1_pb, "pearson", pear)
    print(needed)
    print(rms_after)
    print("coul_c0", coul_c0, signed)
    print(preds, p4)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
