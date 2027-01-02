#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps proton-pinned zero-fit re-evaluation of the wave-2 binding producer with the oscillator centre-of-mass recoil derived for every A from the exact shell sum S(A).
"""oscillator_recoil_every_a_probe.py — target 5, step 2 (issue #21591, PR #21598).

Preregistration: PREREGISTRATION_oscillator_recoil_every_a.md (pushed first).
Lean: QOU/Nuclear/OscillatorRecoilShellSum.lean (shell-sum identities, class
OscillatorRecoil, no instance).

The recoil -(3/4) hbar*omega is applied by one rule at every A >= 2, with
hbar*omega from the oscillator virial relation and the exact filled-shell sum S(A)
(lab reading: S; intrinsic reading: S - 3/2) instead of its large-A limit.
Reuses the asserted-once hooks of light_heavy_one_model_probe.py; the merged
producer file is not modified. AME2020 enters only at the comparison boundary.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import light_heavy_one_model_probe as base  # noqa: E402

PREREG = HERE / "PREREGISTRATION_oscillator_recoil_every_a.md"


def shell_quanta(a: int) -> Fraction:
    """Summed oscillator quanta N + 3/2 of a nucleons filling shells in order."""
    s, left, n = Fraction(0), a, 0
    while left > 0:
        k = min(2 * (n + 1) * (n + 2), left)
        s += k * (n + Fraction(3, 2))
        left -= k
        n += 1
    return s


# closed-shell check against the Lean identities 3A(K) = 2K(K+1)(K+2), 2S(K) = K(K+1)^2(K+2)
for _k in range(1, 8):
    _a = 2 * _k * (_k + 1) * (_k + 2) // 3
    assert 2 * shell_quanta(_a) == _k * (_k + 1) ** 2 * (_k + 2)

SQ = {a: (shell_quanta(a).numerator, shell_quanta(a).denominator) for a in range(1, 280)}

HOOKS = list(base.HOOKS)
HOOKS[0] = (
    HOOKS[0][0],
    HOOKS[0][1].replace("'PROJ': 'heavy2'}", "'PROJ': 'heavy2', 'HW': 'asym'}"),
)
HOOKS[1] = (HOOKS[1][0], HOOKS[1][1].replace("three_quarters * a_pows[z + n][4]", "three_quarters * _hw_cm(z + n)"))
HOOKS[5] = (
    HOOKS[5][0],
    "    def _hw_cm(a_c):\n"
    "        if FLAGS['HW'] == 'asym':\n"
    "            return a_pows[a_c][4]\n"
    "        _num, _den = SQ[a_c]\n"
    "        _s = mp.mpf(_num) / mp.mpf(_den)\n"
    "        if FLAGS['HW'] == 'int':\n"
    "            _s = _s - three / two\n"
    "        _af = mp.mpf(a_c)\n"
    "        _r2 = (three / five) * (r0_fcc ** 2) * (_af ** (two / three))\n"
    "        return (hbar_c ** 2 / m_p_pred) * _s / (_af * _r2)\n"
    "    RESULTS['hw_check'] = {k: (_hw_cm_ratio(k)) for k in ()}\n" + HOOKS[5][1],
)
HOOKS[-1] = (
    HOOKS[-1][0],
    HOOKS[-1][1]
    .replace("for _arm_id, _rec, _proj, _desc in LH_ARMS:\n", "for _arm_id, _rec, _proj, _hw, _desc in LH_ARMS:\n        FLAGS['HW'] = _hw\n")
    .replace("    return 0\n", "    FLAGS['HW'] = 'asym'\n    for _hwm in ('lab', 'int'):\n        FLAGS['HW'] = _hwm\n        RESULTS.setdefault('hw_ratio', {})[_hwm] = {str(k): _hw_cm(k) / a_pows[k][4] for k in (2, 3, 4, 5, 8, 16, 56, 208)}\n    FLAGS['HW'] = 'asym'\n    return 0\n"),
)
HOOKS.append(
    (
        "                cm = -three_quarters * hw_a\n",
        "                cm = -three_quarters * _hw_cm(a)\n",
    )
)

ARMS = [
    ("R0_no_recoil", "off", "heavy2", "asym", "no recoil at any A (= L1)"),
    ("R1_lab_every_A", "all", "heavy2", "lab", "oscillator recoil, lab virial with exact S(A), every A >= 2"),
    ("R2_intrinsic_every_A", "all", "heavy2", "int", "oscillator recoil, intrinsic virial S(A)-3/2, every A >= 2"),
    ("R3_intrinsic_every_A_three_term", "all", "all3", "int", "R2 with the three-term projection over all closures"),
    ("C0_arm2_reference", "prod", "heavy2", "asym", "wave-2 arm_2 unchanged (reference, not an R arm)"),
]


def _run() -> dict:
    text = base.SRC.read_text(encoding="utf-8")
    for old, new in HOOKS:
        c = text.count(old)
        if c != 1:
            raise SystemExit(f"hook anchor matched {c} times: {old[:60]!r}")
        text = text.replace(old, new)
    text = text.replace("    RESULTS['hw_check'] = {k: (_hw_cm_ratio(k)) for k in ()}\n", "")
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(base.SRC), "LH_ARMS": ARMS, "SQ": SQ}
    exec(compile(text, str(base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = ARMS
    ns["main"]()
    return ns


def main() -> int:
    t0 = time.monotonic_ns()
    ns = _run()
    mp = ns["mp"]
    res = ns["RESULTS"]
    arms = res["arms"]

    def f(arm, key):
        return mp.mpf(arms[arm][key])

    light = {a: f(a, "band_A_2_16_median_pct") for a in arms}
    heavy = {a: f(a, "band_A_151_270_median_pct") for a in arms}
    allm = {a: f(a, "binding_2542_median_pct") for a in arms}

    rs = [a for a in arms if a.startswith("R") and a != "R0_no_recoil"]
    ratio = res["hw_ratio"]
    preds = {
        "Q0_hw_limit_matches_producer_at_208": abs(ratio["lab"]["208"] - mp.mpf("1.0132")) < mp.mpf("0.001"),
        "Q1_R1_light_ge_28": light["R1_lab_every_A"] >= 28,
        "Q2_R2_light_ge_25": light["R2_intrinsic_every_A"] >= 25,
        "Q3_R2_heavy_within_0p02_of_arm2": abs(heavy["R2_intrinsic_every_A"] - heavy["C0_arm2_reference"]) <= mp.mpf("0.02"),
        "Q5_R1_R2_leave_2H_unbound": all(mp.mpf(arms[a]["landmarks"]["2H"]["B_pred_MeV"]) < 0 for a in ("R1_lab_every_A", "R2_intrinsic_every_A")),
        "Q4_no_R_arm_meets_target": not any(
            light[a] <= 10 and heavy[a] <= mp.mpf("0.12") and allm[a] <= mp.mpf("0.20") for a in arms if a.startswith("R")
        ),
    }

    from _precision import fmt  # noqa: E402
    from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
    from witness_base import WitnessBuilder  # noqa: E402
    import hashlib

    keep = ("binding_2542_median_pct", "band_A_2_16_median_pct", "band_A_17_56_median_pct",
            "band_A_57_150_median_pct", "band_A_151_270_median_pct",
            "qbeta_1009_bare_two_mass_median_pct", "qalpha_1051_bare_two_mass_median_pct", "landmarks")
    arms_out = {a: {k: v[k] for k in keep} | {"description": v["description"]} for a, v in arms.items()}
    t_ms = (time.monotonic_ns() - t0) // 1_000_000
    wb = WitnessBuilder("oscillator-recoil-every-a", engine="mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 2: the wave-2 producer with the oscillator centre-of-mass recoil -(3/4)hbar*omega "
        "applied by one rule at every A >= 2, hbar*omega from the oscillator virial relation with the exact "
        "filled-shell sum S(A) (lab) or S(A)-3/2 (intrinsic). fitted_parameters = 0. Scope (a), nothing wired."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", 95)
    wb.add_parameter("duration_ms", int(t_ms))
    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0, "selected": "none", "q0Anchor": "proton",
        "preregistration": str(PREREG.relative_to(HERE.parent.parent)),
        "lean": "folio/quantum-observable-universe/lean/QOU/Nuclear/OscillatorRecoilShellSum.lean",
        "audit_doc": "docs/audits/2026-12-29-light-heavy-one-binding-model.md",
        "source_producer": base.SRC.name,
        "source_producer_sha256_12": hashlib.sha256(base.SRC.read_bytes()).hexdigest()[:12],
    })
    wb.add_data("hw_ratio_to_producer", {m: {k: fmt(v, 30) for k, v in d.items()} for m, d in ratio.items()})
    wb.add_data("arms", arms_out)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {
        "role": "experimental_comparison_target_only",
        "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)",
    })
    wb.add_assertion("Q0_hw_limit_matches_producer_at_208", 1 if preds["Q0_hw_limit_matches_producer_at_208"] else 0, 1, 0,
                     source="lab hbar*omega over the producer's at A=208 equals S/S_asym = 1.0132")
    out = wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})
    print(f"Wrote {out}")
    for a in arms:
        print(f"  2H B={mp.nstr(mp.mpf(arms[a]['landmarks']['2H']['B_pred_MeV']), 5)} MeV  4He B={mp.nstr(mp.mpf(arms[a]['landmarks'].get('4He', {}).get('B_pred_MeV', 'nan')), 5)}")
        print(f"  {a:34s} light={mp.nstr(light[a], 5)}% heavy={mp.nstr(heavy[a], 4)}% all={mp.nstr(allm[a], 4)}%"
              f" A17-56={mp.nstr(f(a, 'band_A_17_56_median_pct'), 4)}% A57-150={mp.nstr(f(a, 'band_A_57_150_median_pct'), 4)}%")
    for m, d in ratio.items():
        print("  hw ratio", m, {k: mp.nstr(v, 4) for k, v in d.items()})
    for k, v in preds.items():
        print(f"  {k}: {'HOLDS' if v else 'FAILS'}")
    print(f"wall {(time.monotonic_ns() - t0) / 1e9:.1f} s")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
