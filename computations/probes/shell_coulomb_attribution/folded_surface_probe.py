#!/usr/bin/env python3
"""D9a (preregistered addendum): edge thickness of a uniform sphere folded with the bond range.

V(r) is the uniform sphere R = lambda_bar_pi A^(1/3) folded with a Yukawa of range lambda_bar_pi
(closed form). The edge thickness is read as the Woods-Saxon diffuseness a = (r10 - r90) / (4 ln 3),
where r_p is the radius at which V falls to p % of V(0); for a Woods-Saxon profile that is exact.
No fitted constant. Literature diffuseness enters only as comparison. mpmath only.
"""
from __future__ import annotations

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def folded(r, R, mu):
    """Uniform unit-density sphere of radius R folded with exp(-mu s)/s (up to 4 pi / mu^2)."""
    if r == 0:
        return 1 - (1 + mu * R) * mp.exp(-mu * R)
    x = mu * r
    if r < R:
        return 1 - (1 + mu * R) * mp.exp(-mu * R) * mp.sinh(x) / x
    return (mu * R * mp.cosh(mu * R) - mp.sinh(mu * R)) * mp.exp(-x) / x


def radius_at(frac, R, mu):
    v0 = folded(mp.mpf(0), R, mu)
    lo, hi = mp.mpf(0), R + 40 / mu
    for _ in range(200):
        mid = (lo + hi) / 2
        if folded(mid, R, mu) > frac * v0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def main():
    mp.dps = 40
    lam = P.ce.LAMBDA_BAR_PI_FM
    mu = 1 / lam
    out = {}
    for A in (16, 40, 90, 208):
        R = lam * mp.cbrt(A)
        r10, r50, r90 = (radius_at(mp.mpf(f), R, mu) for f in ("0.1", "0.5", "0.9"))
        out[str(A)] = dict(R=R, r50=r50, a=(r10 - r90) / (4 * mp.log(3)))
    return out


if __name__ == "__main__":
    o = main()
    for k, v in o.items():
        print(k, {kk: mp.nstr(vv, 6) for kk, vv in v.items()})
    a208 = o["208"]["a"]
    pred = a208 >= 1
    print("P9 (a >= 1.0 fm at A=208):", pred)
    w = WitnessBuilder("shell-coulomb-attribution-folded-surface", engine="mpmath")
    w.set_description("D9a: Woods-Saxon diffuseness of a uniform sphere folded with a pion-range "
                      "Yukawa (production radius); nothing wired.")
    for k, v in P._fmt(o).items():
        w.add_data(k, v)
    w.add_assertion("prediction_P9", 1 if pred else 0, 1, tolerance=0,
                    source="PREREGISTRATION.md addendum D9")
    w.save()
