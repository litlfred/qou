"""sequential_capture_locality_a5_probe.py: are triple, triangle and long-pair cumulants unchanged
when untouched nucleons sit between the bonded ones? A = 5 against the smaller nucleus with those
nucleons removed (exploratory; preregistered round 6 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-03).

K(T) = prod_{U subset T} tr(Y g_U)^{(-1)^{|T|-|U|}}  (the tr(Y) normalisations cancel for |T| >= 1).
Exact over Q[h, z]; the comparison is a polynomial identity num_big * den_small == num_small * den_big.
  T6a  triple into one receiver, one untouched nucleon between
  T6b  triangle, two untouched nucleons
  T6c  pair, two untouched nucleons between donor and receiver
"""
from __future__ import annotations

import itertools
import json
import os
import time

HERE = os.path.dirname(os.path.abspath(__file__))
_g = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split("if __name__")[0], _g)
F, trace = _g["F"], _g["trace"]
T0 = time.time()

CASES = [
    ("T6a", ("pppnn", [(0, 4), (1, 4), (3, 4)]), ("ppnn", [(0, 3), (1, 3), (2, 3)])),
    ("T6b", ("pnpnp", [(0, 2), (0, 4), (2, 4)]), ("ppp", [(0, 1), (0, 2), (1, 2)])),
    ("T6c", ("ppnnp", [(0, 4), (3, 4)]), ("pnp", [(0, 2), (1, 2)])),
]


def K(order, T, variant):
    n = 3 * len(order) - 2
    num, den = 1, 1
    for k in range(len(T) + 1):
        for U in itertools.combinations(T, k):
            t = trace(n, F.atom_word(order, list(U), variant, start=1))
            if (len(T) - k) % 2 == 0:
                num = num * t
            else:
                den = den * t
    return num, den


if __name__ == "__main__":
    rows = []
    for name, big, small in CASES:
        for v in ("over", "under"):
            nb, db = K(*big, v)
            ns, ds = K(*small, v)
            ok = bool(nb * ds == ns * db)
            rows.append({"case": name, "big": [big[0], [list(b) for b in big[1]]],
                         "small": [small[0], [list(b) for b in small[1]]], "variant": v, "equal": ok})
            print(f"[{time.time() - T0:7.1f}s]", rows[-1], flush=True)
    checks = {c: f"{sum(r['equal'] for r in rows if r['case'] == c)}/2" for c, _, _ in CASES}
    print(checks)
    with open(os.path.join(HERE, "sequential-capture-locality-a5.witness.json"), "w") as fh:
        json.dump({"q0Anchor": "independent", "q0AnchorReason": "exact Q[h, z]; q0 never read",
                   "description": __doc__.strip(), "engine": "python-flint exact Q[h, z]",
                   "exploratory": True, "checks": checks, "rows": rows}, fh, indent=1)
