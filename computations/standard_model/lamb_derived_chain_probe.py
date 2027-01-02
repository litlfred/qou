"""Hydrogen 2S1/2 - 2P1/2 Lamb shift along the derived chain, with the two alpha(Z alpha)^5 terms.

The scorecard row "Bound-state QED: H Lamb shift" adds a finite-size piece to a published QED
total (1057.7066 MHz, Eides-Grotch-Shelyuto / CODATA 2022). This producer scores the chain the
repository derives instead:

  * leading order alpha(Z alpha)^4: the analytic Bethe term recorded by
    `bound_state_qed_positronium_lamb_bridge_probe.py` (`E_H_1L_Bethe_MHz`, Form C alpha);
  * vacuum polarisation at alpha(Z alpha)^5, 5 pi/48 (`QOU.StandardModel.LambUehlingCusp`,
    conditional on the Uehling premises U-a..U-d);
  * self-energy at alpha(Z alpha)^5, (139/32 - 2 ln 2) pi
    (`QOU.StandardModel.LambSelfEnergyRealState`, conditional on the class `RealStateCutMoment`,
    supported to 2.5e-22 by `computations/probes/lamb_selfenergy_a50_realstate/`).

The alpha(Z alpha)^5 unit alpha^6 m_e c^2 (m_r/m_e)^3 / (8h) is read from the same producer's
`E_H_BBF_a6_MHz`, which is that unit times (427/96 - 2 ln 2); so all three terms share one set of
inputs. Terms of higher order (two-loop, recoil, (Z alpha)^6, proton size) are not added; they are
listed in the witness as the open remainder. Every number is an `arb` ball (python-flint), so each printed digit is proved,
given the recorded inputs; the bounds are in `error_bounds`. They cover arithmetic and the rounding of
the recorded inputs, not the physics left out.
"""
from __future__ import annotations

import hashlib
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

from flint import arb, ctx

ctx.dps = 60

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "substrate"))
from witness_base import WitnessBuilder  # noqa: E402
SRC = HERE / "bound-state-qed-positronium-lamb-bridge.witness.json"
OUT = HERE / "lamb-derived-chain.witness.json"

EXP_MHZ = arb("1057.845")       # Lundeen & Pipkin 1981, comparison only
EXP_SIGMA_MHZ = arb("0.009")


def read_decimal(s: str, digits: int) -> arb:
    """A value recorded to `digits` significant digits, as a ball: plus or minus one unit in the
    last of them. `digits` is passed because the witnesses strip trailing zeros."""
    head = s.lstrip("-").partition(".")[0].lstrip("0")
    return arb(arb(s).mid(), arb(10) ** (len(head) - digits))


def fmt(x: arb, digits: int) -> str:
    """`digits` significant digits, refused unless the ball proves them all."""
    if x.rad() != 0 and not x.rad() * arb(10) ** digits < abs(x):
        raise ArithmeticError(f"ball too wide for {digits} digits: {x}")
    return x.str(digits, radius=False)


def bound(x: arb) -> str:
    """A proved upper bound for the arithmetic error of the ball's midpoint."""
    return (x.rad() * arb("1.01")).str(3, radius=False)   # 1.01 covers rounding to 3 digits


def main() -> None:
    w = json.loads(SRC.read_text())["data"]["lamb_shift_muH_and_H_85dps"]
    e_lo = read_decimal(w["E_H_1L_Bethe_MHz"], 85)
    e_bbf = read_decimal(w["E_H_BBF_a6_MHz"], 85)
    ln2 = arb(2).log()
    c_total = arb(427) / 96 - 2 * ln2          # (427/96 - 2 ln 2), Lean total_a50
    c_se = arb(139) / 32 - 2 * ln2             # (139/32 - 2 ln 2), Lean selfEnergy_a50_eq
    c_vp = arb(5) / 48                         # 5/48, Lean cusp_chain
    unit = e_bbf / c_total
    e_vp = unit * c_vp
    e_se = unit * c_se
    total = e_lo + e_vp + e_se
    resid = total - EXP_MHZ
    checks = {
        "split_adds_up": ((c_se + c_vp) - c_total).contains(0) and (c_se + c_vp - c_total).rad() < arb(10) ** -55,
        "se_size_about_6p89": abs(e_se - arb("6.886")) < arb("0.01"),
        "vp_size_about_0p2425": abs(e_vp - arb("0.2425")) < arb("0.0005"),
    }
    out = {
        "q0Anchor": "independent",
        "q0AnchorReason": "pure QED/python-flint H 2S1/2-2P1/2 Lamb-shift derived chain at classical coupling; never reads q0",
        "description": "H 2S1/2-2P1/2 Lamb shift: derived chain, leading order plus the alpha(Z alpha)^5 "
                       "vacuum-polarisation (5 pi/48) and real-state self-energy ((139/32 - 2 ln 2) pi) terms",
        "producer": "computations/standard_model/lamb_derived_chain_probe.py",
        "scriptFile": Path(__file__).name,
        "scriptHash": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()[:12],
        "computedAt": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "inputs": {
            "source_witness": str(SRC.relative_to(HERE.parent.parent)),
            "E_H_1L_Bethe_MHz": fmt(e_lo, 30),
            "E_H_BBF_a6_MHz": fmt(e_bbf, 30),
        },
        "alpha_Za5_unit_MHz": fmt(unit, 30),
        "terms_MHz": {
            "leading_alpha_Za4": fmt(e_lo, 20),
            "vacuum_polarisation_5pi_over_48": fmt(e_vp, 20),
            "self_energy_real_state": fmt(e_se, 20),
        },
        "lamb_before_MHz": fmt(e_lo, 12),
        "lamb_with_vp_MHz": fmt(e_lo + e_vp, 12),
        "lamb_derived_MHz": fmt(total, 12),
        "lamb_derived_MHz_30_digits": fmt(total, 30),
        "experiment_MHz": "1057.845(9)",
        "residual_MHz": fmt(resid, 8),
        "residual_rel_pct": fmt(100 * resid / EXP_MHZ, 6),
        "residual_sigma_exp": fmt(resid / EXP_SIGMA_MHZ, 6),
        "error_bounds": {
            "scope": "arithmetic and the last recorded digit of each input; not the uncertainty of the theory",
            "lamb_derived_MHz": bound(total),
            "residual_MHz": bound(resid),
            "residual_sigma_exp": bound(resid / EXP_SIGMA_MHZ),
        },
        "status": "Conditional",
        "conditional_on": [
            "QOU.StandardModel.LambSelfEnergyRealState.RealStateCutMoment",
            "Uehling premises U-a..U-d (QOU.StandardModel.LambUehlingCusp)",
        ],
        "open_remainder": "recoil (Salpeter) +0.36, (Z alpha)^6 self-energy -0.40, proton size +0.14, two-loop +0.06 MHz "
                          "(CODATA 2022 budget, about +0.16 MHz in all); not added",
        "checks": {k: bool(v) for k, v in checks.items()},
        "allPassed": all(checks.values()),
    }
    WitnessBuilder.stamp_staleness_metadata(out, script_path=__file__, engine="python-flint", q0_anchor="independent", q0_anchor_reason=out["q0AnchorReason"])
    OUT.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
    print(json.dumps(out, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
