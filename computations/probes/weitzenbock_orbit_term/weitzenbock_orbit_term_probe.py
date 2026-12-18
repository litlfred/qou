#!/usr/bin/env python3
"""Orbit term from the degree-zero part of the q-Dirac square (preregistered, PREREGISTRATION.md, qou-nk50).

Scalar sector on R^3 fibred by r; constant q-hat = q0; flat codifferential; oscillator 1/2 r^2 added;
l.s held at the production C_K(q0). Readings R-fib (vertical = angular) and R-rad (vertical = radial).
Exact spectra in mpmath. Nothing wired.
"""
from __future__ import annotations

from pathlib import Path
import sys

from mpmath import mp
from qou_substrate.precision import set_compute_dps  # noqa: E402

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "spin_orbit_from_twist"))
import spin_orbit_from_twist_probe as T  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(40)
Q0 = T.Q0
RHO_Q1 = mp.sqrt(T.qn(2, Q0) * T.qn(3, Q0) / T.qn(4, Q0))
C_K = RHO_Q1 * (Q0 - 1) / 2
D_N = mp.mpf(11) / 500
NMAX = 12


def lam(l, factor):
    """lambda >= 0 with lambda(lambda+1) = factor * l(l+1)."""
    return (-1 + mp.sqrt(1 + 4 * factor * l * (l + 1))) / 2


def ls_val(l, jj):
    return (jj * (jj + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2


def levels(reading):
    out = []
    for n in range(NMAX + 1):
        for l in range(n % 2, n + 1, 2):
            nr = (n - l) // 2
            for jj, d in T.channels(l):
                so = -2 * C_K * ls_val(l, jj)
                if reading == "R-fib":
                    e = Q0 ** (-mp.mpf(1) / 2) * (2 * nr + lam(l, Q0) + mp.mpf(3) / 2) + so
                elif reading == "R-rad":
                    e = 2 * nr + lam(l, 1 / Q0) + mp.mpf(3) / 2 + so
                else:  # production Nilsson point (machinery check)
                    e = n + mp.mpf(3) / 2 - D_N * (l * (l + 1) - mp.mpf(n * (n + 3)) / 2) + so
                out.append((e, d))
    out.sort(key=lambda t: t[0])
    return out


def shape(reading):
    """First-order shape coefficient (lambda - l)(2l+1)/(l(l+1)) at l = 1..6, and the N = 6 shell spread."""
    f = Q0 if reading == "R-fib" else 1 / Q0
    coef = {l: (lam(l, f) - l) * (2 * l + 1) / (l * (l + 1)) for l in range(1, 7)}
    spread6 = (lam(6, f) - 6) - (lam(0, f) - 0)
    return coef, spread6


def main():
    out = {}
    for r in ("production", "R-fib", "R-rad"):
        out[r] = T.gap_score(levels(r))
        print(r, out[r])
    shp = {r: shape(r) for r in ("R-fib", "R-rad")}
    for r, (c, s6) in shp.items():
        print(r, "shape coef", {k: mp.nstr(v, 8) for k, v in c.items()}, "N=6 spread l=6 vs l=0", mp.nstr(s6, 8))
    print("Nilsson production N=6 spread l=6 vs l=0:", mp.nstr(-D_N * 42, 8), " C_K =", mp.nstr(C_K, 10))
    preds = {
        "P-W1": out["R-fib"]["hits"] <= 3,
        "P-W2": out["R-rad"]["hits"] <= 5,
        "P-W3": all(abs(v / (1 / Q0 - 1) - 1) < mp.mpf("0.1") for v in shp["R-rad"][0].values()),
        "machinery_7of7": out["production"]["hits"] == 7,
    }
    print("predictions", preds)
    w = WitnessBuilder("weitzenbock-orbit-term", engine="mpmath")
    w.set_description("qou-nk50: degree-zero part of the q-Dirac square on 0-forms (R-fib, R-rad), C_K l.s, "
                      "crude gap test; nothing wired.")
    w.add_data("C_K", mp.nstr(C_K, 20))
    for r, v in out.items():
        w.add_data(f"gap_{r}", v)
    for r, (c, s6) in shp.items():
        w.add_data(f"shape_{r}", {str(k): mp.nstr(v, 15) for k, v in c.items()})
        w.add_data(f"spread_N6_{r}", mp.nstr(s6, 15))
    for k, v in preds.items():
        w.add_assertion(f"prediction_{k}", 1 if v else 0, 1, tolerance=0, source="PREREGISTRATION.md")
    w.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR})


if __name__ == "__main__":
    main()
