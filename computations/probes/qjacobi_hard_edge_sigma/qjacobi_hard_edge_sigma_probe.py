"""σ from the little q-Jacobi hard edge (n = 0, Jackson measure on x = Q^k, Q = q0^-2).
Preregistered in PREREGISTRATION.md. Closed forms only; mpmath evaluation. Nothing is wired."""
from __future__ import annotations

import json
from qou_substrate.witness import q0_stamped  # noqa: E402  (q0-anchor refill ratchet)
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "tools" / "qou-substrate" / "python", ROOT / "computations", ROOT / "computations" / "substrate"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps(40)


def helm_s(k4):
    lo, hi = mp.mpf(25) / 21, mp.mpf(5) / 3
    if not lo <= k4 <= hi:
        return None
    a2, a1, a0 = 15 - 9 * k4, 6 - 18 * k4 / 5, mp.mpf(3) / 7 - 9 * k4 / 25
    roots = [(-a1 + g * mp.sqrt(a1 ** 2 - 4 * a2 * a0)) / (2 * a2) for g in (1, -1)]
    good = [r for r in roots if r >= 0]
    return min(good) if good else None


def main():
    q0 = q_at(40)
    Q = 1 / q0 ** 2
    cf = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
    out = {"Q": mp.nstr(Q, 15)}
    for lab, e in (("A_volume", mp.mpf(1) / 3), ("B_area", mp.mpf(1) / 2)):
        u = Q ** e
        m2 = (1 - Q) / (1 - Q * u ** 2)
        m4 = (1 - Q) / (1 - Q * u ** 4)
        k4 = m4 / m2 ** 2
        s = helm_s(k4)
        # sigma/lambda_pi at A = 40 with R0 = c_fcc * lambda * 40^(1/3); law H sigma = 0.5879 lambda
        ratio = None if s is None else mp.sqrt(s) * cf * mp.cbrt(40) / mp.mpf("0.5879")
        row = {"kappa4": mp.nstr(k4, 12), "s": None if s is None else mp.nstr(s, 12),
               "sigma_over_R0": None if s is None else mp.nstr(mp.sqrt(s), 12),
               "sigma_ratio_to_lawH_A40": None if ratio is None else mp.nstr(ratio, 10)}
        if lab == "A_volume":
            f = (1 - Q ** 2) / (2 * (1 - Q ** (mp.mpf(5) / 3))) * mp.sqrt((1 - Q) / (1 - Q ** (mp.mpf(5) / 3)))
            row["f"] = mp.nstr(f, 12)
        out[lab] = row
        print(lab, row)
    rA = out["A_volume"]["sigma_ratio_to_lawH_A40"]
    checks = {"J1_A_within_15pct": rA is not None and abs(mp.mpf(rA) - 1) <= mp.mpf("0.15"),
              "J2_sigma_A_independent": False}
    print(json.dumps(checks, default=_mpf_strict_json_default))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"id": "qjacobi-hard-edge-sigma", "prereg": "PREREGISTRATION.md", "data": out, "checks": checks}, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (HERE / "qjacobi-hard-edge-sigma.witness.json").write_text(json.dumps(_payload, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
