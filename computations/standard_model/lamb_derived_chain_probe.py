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
listed in the witness as the open remainder. mpmath only, no float arithmetic.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp

mp.mp.dps = 60

HERE = Path(__file__).resolve().parent
SRC = HERE / "bound-state-qed-positronium-lamb-bridge.witness.json"
OUT = HERE / "lamb-derived-chain.witness.json"

EXP_MHZ = mp.mpf("1057.845")       # Lundeen & Pipkin 1981, comparison only
EXP_SIGMA_MHZ = mp.mpf("0.009")


def main() -> None:
    w = json.loads(SRC.read_text())["data"]["lamb_shift_muH_and_H_85dps"]
    e_lo = mp.mpf(w["E_H_1L_Bethe_MHz"])
    e_bbf = mp.mpf(w["E_H_BBF_a6_MHz"])
    ln2 = mp.log(2)
    c_total = mp.mpf(427) / 96 - 2 * ln2          # (427/96 - 2 ln 2), Lean total_a50
    c_se = mp.mpf(139) / 32 - 2 * ln2             # (139/32 - 2 ln 2), Lean selfEnergy_a50_eq
    c_vp = mp.mpf(5) / 48                         # 5/48, Lean cusp_chain
    unit = e_bbf / c_total
    e_vp = unit * c_vp
    e_se = unit * c_se
    total = e_lo + e_vp + e_se
    resid = total - EXP_MHZ
    checks = {
        "split_adds_up": abs((c_se + c_vp) - c_total) < mp.mpf(10) ** -55,
        "se_size_about_6p89": abs(e_se - mp.mpf("6.886")) < mp.mpf("0.01"),
        "vp_size_about_0p2425": abs(e_vp - mp.mpf("0.2425")) < mp.mpf("0.0005"),
    }
    out = {
        "q0Anchor": "independent",
        "description": "H 2S1/2-2P1/2 Lamb shift: derived chain, leading order plus the alpha(Z alpha)^5 "
                       "vacuum-polarisation (5 pi/48) and real-state self-energy ((139/32 - 2 ln 2) pi) terms",
        "producer": "computations/standard_model/lamb_derived_chain_probe.py",
        "scriptFile": Path(__file__).name,
        "scriptHash": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()[:12],
        "computedAt": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "inputs": {
            "source_witness": str(SRC.relative_to(HERE.parent.parent)),
            "E_H_1L_Bethe_MHz": mp.nstr(e_lo, 30),
            "E_H_BBF_a6_MHz": mp.nstr(e_bbf, 30),
        },
        "alpha_Za5_unit_MHz": mp.nstr(unit, 30),
        "terms_MHz": {
            "leading_alpha_Za4": mp.nstr(e_lo, 20),
            "vacuum_polarisation_5pi_over_48": mp.nstr(e_vp, 20),
            "self_energy_real_state": mp.nstr(e_se, 20),
        },
        "lamb_before_MHz": mp.nstr(e_lo, 12),
        "lamb_with_vp_MHz": mp.nstr(e_lo + e_vp, 12),
        "lamb_derived_MHz": mp.nstr(total, 12),
        "experiment_MHz": "1057.845(9)",
        "residual_MHz": mp.nstr(resid, 8),
        "residual_rel_pct": mp.nstr(100 * resid / EXP_MHZ, 6),
        "residual_sigma_exp": mp.nstr(resid / EXP_SIGMA_MHZ, 6),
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
    OUT.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
    print(json.dumps(out, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
