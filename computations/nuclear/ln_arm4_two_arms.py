"""Two-arm reporting of a probe's own copy of the production Lipkin-Nogami arm_4.

Owner card 2026-12-27 18:07Z, "Yes, two arms for all five" (issue #20862, PR #20840). The pairing-arm
probes C2, C3 and dn2m stages 8, 19, 20 each rebuild the production LN arm_4 and used to gate on an
exact match with the LN witness. Production has since moved (LN at its fixed point, 42a734d853, and the
Form C re-run of the LN witness, 064c089fe1), so that gate no longer holds and a tolerance sized to the
miss would be a fit. Each probe now records, as data and not as a pass/fail gate, the residual of its
own arm_4 against:

  production   today's lipkin-nogami-shared-core-qbeta-qalpha.witness.json arm_4;
  comparison   the two frozen earlier bases in ../probes/comparison_bases/ (read from git by
               extract_ln_arm4_dec_bases.py): the arm_4 carried 2026-12-16 .. 12-25, and the arm_4
               at the LN fixed point before the Form C re-run (2026-12-26).

Each residual is the max over the keys the probe compares, the same quantity the old gate tested.
"""
from __future__ import annotations

import json
from pathlib import Path
from typing import Any, Callable

import mpmath as mp

_BASES = Path(__file__).resolve().parent.parent / "probes" / "comparison_bases"
COMPARISON_BASES = {
    "comparison_2026_12_16_to_25_pre_fixed_point_resid": "ln-arm4-2026-12-16-to-25-pre-fixed-point.json",
    "comparison_2026_12_26_fixed_point_pre_form_c_resid": "ln-arm4-2026-12-26-fixed-point-pre-form-c.json",
}


def _resid(own: dict[str, Any], ref: dict[str, str]) -> Any:
    return max(abs(mp.mpf(v) - mp.mpf(ref[k])) for k, v in own.items())


def arm4_two_arms(own: dict[str, Any], production: dict[str, str], fmt: Callable[[Any], str]) -> tuple[Any, dict[str, Any]]:
    """Return (production residual, data record) for the probe's own arm_4 values ``own``."""
    prod_resid = _resid(own, production)
    rec: dict[str, Any] = {
        "keys_compared": sorted(own),
        "production_ln_arm4_resid": fmt(prod_resid),
    }
    for field, name in COMPARISON_BASES.items():
        basis = json.loads((_BASES / name).read_text(encoding="utf-8"), parse_float=str)["arm_4"]
        rec[field] = fmt(_resid(own, basis))
        rec[field.replace("_resid", "_basis")] = f"probes/comparison_bases/{name}"
    rec["note"] = (
        "Owner card 2026-12-27 18:07Z: reported as data, not gated. The old gate required the production "
        "residual below 1e-60; production moved at 42a734d853 (LN fixed point) and 064c089fe1 (Form C re-run)."
    )
    return prod_resid, rec
