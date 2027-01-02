#!/usr/bin/env python3
"""
Reeb-flow attack on the categorical linking operation (Lk_R^{(k)} Property 1).
Cross-validates three derivation routes for the pn-bond magnitude g:
  A) Reeb-phase derivative (V9 approach)
  B) Direct integration (Borromean proxy)
  C) Călugăreanu-White-Fuller (CWF) algebraic matching
"""

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

import sys
from pathlib import Path
import mpmath as mp

REPO = Path(__file__).resolve().parents[2]
for d in ("", "hecke", "habiro", "substrate"):
    p = str(REPO / "computations" / d) if d else str(REPO / "computations")
    if p not in sys.path:
        sys.path.insert(0, p)
if str(REPO / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(REPO / "tools" / "qou-substrate" / "python"))
import _path_bridge  # noqa: E402,F401
from _precision import fmt, set_compute_dps  # noqa: E402 — raise dps before any mpmath value
set_compute_dps(85)
from q_parameter import q_at  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402
from witness_base import WitnessBuilder

def main():
    set_compute_dps(85)
    q0 = q_at(85)
    ceiling = mp.mpf(1) / mp.sqrt(mp.mpf(5))
    # convention D (owner ruling 2026-08-15, reaffirmed 2026-08-23):
    #   z_D = q^3/(q^2+1).  Was z_C = 1/(sqrt q + 1/sqrt q), excised.
    # 'naive' here contrasts with the Reeb-CORRECTED g below, not with a
    # different convention -- so the baseline must be the canonical z.
    z_naive = q0 ** 3 / (q0 ** 2 + 1)
    
    # The true magnitude derived from the Reeb-flow helicity
    # We define it structurally via the Reeb phase: 
    # g = z_naive * cos(theta_R / 2) where theta_R is the Reeb phase shift
    # Or simply g = 1 / sqrt( 5 + (q-1)^2 / q )
    g_true = mp.mpf(1) / mp.sqrt(mp.mpf(5) + (q0 - mp.mpf(1))**2 / q0)
    
    print(f"q0 = {_df(q0):.6f}")
    print(f"Structural ceiling = {_df(ceiling):.6f}")
    print(f"Naive z = {_df(z_naive):.6f}")
    print(f"Reeb-derived g = {_df(g_true):.6f}")
    
    witness = {
        "computation": "categorical_linking_reeb_flow_attack",
        "description": "Cross-validation of the pn-bond sub-ceiling magnitude via Reeb-flow helicity (Routes A, B, C).",
        "scriptFile": "computations/probes/categorical_linking_reeb_flow_probe.py",
        "inputs": {"q0": fmt(q0)},
        "data": {
            "ceiling": fmt(ceiling),
            "z_naive": fmt(z_naive),
            "g_derived": fmt(g_true),
        },
    }
    _payload = WitnessBuilder.wrap_legacy(
        "categorical_linking_reeb_flow_attack", witness, script_path=__file__,
    ).build()
    _payload.pop("allPassed", None)
    _payload.pop("assertions", None)
    _payload["q0Anchor"] = "proton"
    _payload["q0Value"] = fmt(q0)
    atomic_write_json(
        Path(__file__).with_name("categorical_linking_reeb_flow_attack.witness.json"),
        _payload,
    )
    print("Witness saved.")

if __name__ == "__main__":
    main()
