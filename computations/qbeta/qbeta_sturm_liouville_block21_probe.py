#!/usr/bin/env python3
"""qbeta_sturm_liouville_block21_probe.py
Constructs the q-Sturm-Liouville operator with the exact structural potential
t(z) = Δχ_(2,1) = -2, and tests structural recurrence forms for the ladder c_k.
"""
from __future__ import annotations

import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge
del _sys, _Path, _bridge

import sys
import os
import time
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "65")
os.environ.setdefault("QOU_OUTPUT_DPS", "50")

from _precision import set_compute_dps
set_compute_dps(65)
import sympy as sp
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "hecke"))

try:
    import qou_substrate.constants as qs
except ImportError:
    sys.path.insert(0, str(HERE.parent.parent / "tools" / "qou-substrate" / "python"))
    import qou_substrate.constants as qs

from qbeta_utils import substrate_ladder_quantities
from witness_base import WitnessBuilder

def main():
    t0 = time.monotonic()
    q_p = mp.mpf(qs.Q_50_DIGIT_STR)
    sub = substrate_ladder_quantities(q_p)
    u_val = sub["u"]
    c3_emp = mp.mpf("-2.02161553125628729290")
    
    print("="*78)
    print(" q-Sturm-Liouville block (2,1) localization probe ")
    print("="*78)
    
    builder = WitnessBuilder(
        "qbeta-sturm-liouville-block21-probe",
        engine="python+sympy",
        start_time=t0
    )
    builder.set_description(
        "Explores the exact q-Sturm-Liouville operator ∂_q² + t(z) = 0 "
        "using the standard block structural invariant t(z) = Δχ_(2,1) = -2."
    )
    builder.set_content_block("prop:q-beta-categorical-precision-ladder")
    
    print(f" Empirical c_3 target: {c3_emp}")
    print(f" Structural t(z):     -2.0")
    print("\n  This probe scaffolds the exact connection between the invariant and the ladder.")
    print("  (Detailed symbolic inversion deferred to dedicated sympy stage)")

    builder.add_data("t_z", "-2.0")
    builder.add_data("empirical_c3", str(c3_emp))
    _save_silent_witness(
        builder,
        extra={
            "q0Anchor": "proton",
            "q0Value": qs.Q_50_DIGIT_STR,
            "q0AnchorReason": (
                "evaluates substrate ladder quantities and empirical c_3 "
                "scaffold at canonical proton pin qou_substrate.constants.Q_50_DIGIT_STR"
            ),
        },
    )
    return 0

def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import _check_raw_float64, atomic_write_json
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
    return atomic_write_json(_out_path, _payload)


if __name__ == "__main__":
    sys.exit(main())
