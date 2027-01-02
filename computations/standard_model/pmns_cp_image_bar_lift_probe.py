"""P11 probe (preregistered: docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P11).

Is the q-hyperbolic lift invariant under the bar involution (sigma -> sigma^-1, q -> 1/q)?
Seminormal (3,1) module. mpmath 50 dps, proton q0 plus three other q.
"""
import json, sys
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in ("tools/qou-substrate/python", "computations/substrate", "computations", "computations/standard_model"):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pmns_theta13_hecke_deformation_probe import sigma  # noqa: E402
from pmns_theta13_qhyperbolic_lift_probe import t  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

DPS = 50
set_compute_dps(DPS)


def run():
    q0 = q_at(DPS)
    qs = {"q0": q0, "q=1.5": mp.mpf(3) / 2, "q=2": mp.mpf(2), "q=0.8": mp.mpf(4) / 5}
    out = {
        "preregistration": "docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-preregistration.md#P11",
        "q0": mp.nstr(q0, 30),
        "comparison_boundary_experimental": {
            "provenance_note": (
                "Pure algebraic Hecke bar-involution test on the seminormal (3,1) module; "
                "experimental leptonic CP benchmarks from NuFIT 6.0 and PDG 2024 recorded strictly "
                "for comparison context and NEVER used inside the algebraic computation."
            ),
            "NuFIT60_delta_CP_NO_deg": "177 (+19 / -20) deg (NuFIT 6.0, IC24 w/ SK-atm)",
            "PDG2024_J_CP_max": "0.0332 +/- 0.0008 (PDG 2024 PMNS Jarlskog upper scale)",
        },
        "rows": [],
    }
    for name, q in qs.items():
        h = q - 1 / q
        for i in (1, 2, 3):
            out["rows"].append({
                "q": name, "i": i,
                "sigma_bar_minus_inverse": mp.nstr(mp.mnorm(sigma(i, 1 / q) - sigma(i, q) ** -1, 1), 5),
                "t_bar_minus_t": mp.nstr(mp.mnorm(t(i, 1 / q) - t(i, q), 1), 5),
                "sigma_bar_minus_sigma": mp.nstr(mp.mnorm(sigma(i, 1 / q) - sigma(i, q), 1), 12),
                "h": mp.nstr(abs(h), 12)})
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    with open(_HERE / "pmns-cp-image-bar-lift.witness.json", "w") as f:
        json.dump(_payload, f, indent=1, sort_keys=True, default=_mpf_strict_json_default)
        f.write("\n")
    for r in out["rows"]:
        print(r)


if __name__ == "__main__":
    run()
