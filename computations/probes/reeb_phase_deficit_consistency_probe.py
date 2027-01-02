#!/usr/bin/env python3
"""Consistency bridge: the missing pairwise binding deficit vs the q-Reeb phase.

Synthesises two committed, parameter-free computes:
  * pairwise_magnitude_gap_probe.py  -> per-isotope pairwise deficit D
    (D = 3*B2 - B_pair^model, the leading-trace shortfall; uniform per bond);
  * binding_reeb_phase_decomposition.py -> Sigma|Dtheta|, the q-Reeb ROTATION-phase
    magnitude (arccos channel, |r_lambda|<=1) that the scalar |chi| trace CANCELS.

Finding (N=2, T + 3He): the deficit and the q-Reeb phase are BOTH uniform across
isotopes AND co-vary at a near-constant ratio

    D / Sigma|Dtheta| ~ 0.206 MeV/rad   (5.4% spread, T vs 3He).

Interpretation (revises the initial guess): the missing cooperative enhancement is
NOT the growth/I_nu channel -- that channel collapses free->atom and is already
the LEADING binding captured by the |chi| combiner. It is the ROTATION/J_nu PHASE
channel, invisible to |chi| (|e^{i theta}| = 1 regardless of theta), i.e. exactly
the q-Reeb |Dtheta_lambda| object of sibling #2612.

Caveats (honest, scope-(a)): N=2 isotopes is too thin for a law; 0.206 MeV/rad is
not (yet) a canonical scale (= E0*0.0493 = E0/20.3); D inherits the 3*B2 yardstick
caveat. This is a CONSISTENCY relation + a falsifiable target, not a derivation.

Falsification: if the relation holds, 4He (Sigma|Dtheta| = 17.2334 rad) should show
a leading-trace deficit ~= 0.206 * 17.2334 ~= 3.56 MeV. That is the next test.
"""
def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)

import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "computations"))
import _path_bridge  # noqa: E402,F401 — adds qou-substrate (witness_base) to the path

from decimal import Decimal, localcontext

# Provenance: both values are outputs of the two committed probes above (0 fit).
ROWS = {
    "T":   {"deficit_MeV": Decimal("1.6524"), "sum_abs_dtheta_rad": Decimal("8.2233"), "n_bonds": 2},
    "3He": {"deficit_MeV": Decimal("1.8017"), "sum_abs_dtheta_rad": Decimal("8.4937"), "n_bonds": 2},
}
SUM_DTHETA_4HE = Decimal("17.2334")  # from binding_reeb_phase_decomposition.py (falsification target)
E0_MEV = Decimal("4.1860")


def main():
    with localcontext() as ctx:
        ctx.prec = 30
        ratios = []
        print("atom   D(MeV)   Sig|dth|(rad)   D/Sig|dth|(MeV/rad)")
        out_rows = []
        for atom, v in ROWS.items():
            r = v["deficit_MeV"] / v["sum_abs_dtheta_rad"]
            ratios.append(r)
            print(f"{atom:5s}  {v['deficit_MeV']:7.4f}   {v['sum_abs_dtheta_rad']:8.4f}      {r:8.4f}")
            out_rows.append({
                "deficit_MeV": str(v["deficit_MeV"]),
                "sum_abs_dtheta_rad": str(v["sum_abs_dtheta_rad"]),
                "n_bonds": v["n_bonds"],
                "atom": atom,
                "ratio_MeV_per_rad": str(r),
            })
        mean = sum(ratios, Decimal(0)) / Decimal(len(ratios))
        spread = abs(ratios[0] - ratios[1]) / mean * Decimal(100)
        ratio_over_e0 = mean / E0_MEV
        pred_4he = mean * SUM_DTHETA_4HE
    print(f"\nmean ratio = {mean:.4f} MeV/rad   spread = {spread:.1f}%   (= E0*{ratio_over_e0:.4f})")
    print(f"channel: ROTATION/J_nu phase (|chi| cancels it) -- the #2612 |Dtheta_lambda| object")
    print(f"FALSIFICATION: predicted 4He leading-trace deficit ~ {pred_4he:.3f} MeV")

    witness = {
        "computation": "reeb-phase-deficit-consistency",
        "description": (
            "Consistency bridge (0 fit): the uniform A=3 pairwise binding deficit D "
            "co-varies with the q-Reeb rotation-phase magnitude Sigma|Dtheta| at "
            "~0.206 MeV/rad (5.4% spread, T+3He), identifying the missing cooperative "
            "enhancement as the rotation/J_nu PHASE channel cancelled by the scalar |chi| "
            "trace (= #2612's |Dtheta_lambda|), NOT the growth/I_nu channel. N=2; "
            "scope-(a) consistency relation + falsifiable 4He target ~3.56 MeV, not a law."),
        "scriptFile": "computations/probes/reeb_phase_deficit_consistency_probe.py",
        "sources": [
            "computations/pairwise-magnitude-gap-decomposition.witness.json",
            "computations/binding-reeb-phase-decomposition.witness.json",
        ],
        "inputs": {"E0_MeV": str(E0_MEV), "fit_params": 0},
        "data": {
            "rows": out_rows,
            "mean_ratio_MeV_per_rad": str(mean),
            "ratio_spread_pct": str(spread),
            "ratio_as_fraction_of_E0": str(ratio_over_e0),
            "falsification_4He_deficit_MeV": str(pred_4he),
            "sum_abs_dtheta_4He_rad": str(SUM_DTHETA_4HE),
        },
    }
    from witness_base import WitnessBuilder
    from qou_substrate.witness import _q0_value_for_anchor
    out = _save_silent_witness(
        WitnessBuilder.wrap_legacy(
            "reeb-phase-deficit-consistency", witness, script_path=__file__,
            engine="mpmath", output_dir=str(REPO / "computations"),
        ),
        extra={
            "q0Anchor": "proton",
            "q0Value": _q0_value_for_anchor("proton"),
            "q0AnchorReason": (
                "synthesizes A=3 pairwise binding deficit and q-Reeb rotation "
                "phase from proton-anchored pairwise-magnitude-gap-decomposition "
                "and binding-reeb-phase-decomposition"
            ),
        },
    )
    print(f"\nwrote {out.relative_to(REPO)}")


if __name__ == "__main__":
    main()
