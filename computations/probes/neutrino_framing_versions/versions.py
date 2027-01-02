"""Every version (k, n, eps) of the neutrino mixing matrix F10.

First step  z12 = v^k h/[2] e^{-2 pi i/5},  second step  z23 = eps n h/(2[2][3]),
framing k in {-1, 0, 1}, multiple n in {1, 2}, sign eps.  The closed forms are the
cleared identities of QOU.StandardModel.BringCurvePMNSClosure.  No measured value is
read and no version is removed.  Writes versions.json.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "computations" / "substrate")]

import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402

set_compute_dps(60)


def angles(a, c, cos5):
    """sin^2 of the three angles for z12 = a e^{-2 pi i/5}, z23 = c (real)."""
    n, a1 = a * a, a * cos5
    den = 1 + n + c * c
    s13 = 2 * n * (1 + c) ** 2 / den**2
    octant = 2 * (1 - c * c) * (n - 2 * c) / den**2  # |U_tau3|^2 - |U_mu3|^2
    solar = (8 * n * c + 4 * a1 * (1 - c) * (1 - n + c * c)) / den**2
    return s13, (1 - solar) / (3 * (1 - s13)), (1 - octant / (1 - s13)) / 2


def main() -> None:
    q = q_at(60)
    v, h, two = mp.sqrt(q), q - 1 / q, q + 1 / q
    half = h / (2 * two * (two**2 - 1))
    cos5 = (mp.sqrt(5) - 1) / 4
    rows = []
    for k in (-1, 0, 1):
        for n in (1, 2):
            for eps in (1, -1):
                s13, s12, s23 = angles(v**k * h / two, eps * n * half, cos5)
                rows.append({"k": k, "n": n, "eps": eps, "sin2_theta13": mp.nstr(s13, 20),
                             "sin2_theta12": mp.nstr(s12, 20), "sin2_theta23": mp.nstr(s23, 20)})
                print(k, n, eps, *(mp.nstr(x, 6) for x in (s13, s12, s23)))
    (HERE / "versions.json").write_text(json.dumps({"versions": rows}, indent=2) + "\n")


if __name__ == "__main__":
    main()
