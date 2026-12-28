"""T6 (qou-h1e0): does bar invariance orient the T4 cell-factor pair?

Preregistered in PREREGISTRATION.md, Addendum T6, before this file was run.
Exact sympy arithmetic in Q(q); no numeric value, measured quantity or fit.
"""
import json
from itertools import product
from pathlib import Path

import sympy as sp

q = sp.symbols("q", positive=True)


def qint(n):
    return sp.cancel((q**n - q**(-n)) / (q - 1 / q))


def qfact(n):
    out = sp.Integer(1)
    for k in range(1, n + 1):
        out *= qint(k)
    return out


def bar(f):
    return sp.cancel(f.subs(q, 1 / q))


T = sp.cancel(qint(2) ** 2 / qint(4))
O = sp.cancel(qint(4) / (q * qint(2) ** 2))


def admissible(a, b, c):
    # twice-spins
    return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b


def delta(a, b, c):
    return sp.sqrt(qfact((a + b - c) // 2) * qfact((a - b + c) // 2)
                   * qfact((-a + b + c) // 2) / qfact((a + b + c) // 2 + 1))


def sixj(j1, j2, j3, j4, j5, j6):
    """Symmetric quantum 6j {j1 j2 j3; j4 j5 j6} (Kirillov-Reshetikhin),
    arguments as twice-spins."""
    tri = [(j1, j2, j3), (j1, j5, j6), (j4, j2, j6), (j4, j5, j3)]
    if not all(admissible(*t) for t in tri):
        return None
    pref = 1
    for t in tri:
        pref *= delta(*t)
    a = [(t[0] + t[1] + t[2]) // 2 for t in tri]
    b = [(j1 + j2 + j4 + j5) // 2, (j2 + j3 + j5 + j6) // 2, (j3 + j1 + j6 + j4) // 2]
    s = 0
    for z in range(max(a), min(b) + 1):
        den = qfact(z - a[0]) * qfact(z - a[1]) * qfact(z - a[2]) * qfact(z - a[3])
        den *= qfact(b[0] - z) * qfact(b[1] - z) * qfact(b[2] - z)
        s += (-1) ** z * qfact(z + 1) / den
    return sp.simplify(pref * s)


def main():
    out = {"T_tetra_candidate": str(T), "O_octa_candidate": str(O)}
    out["bar_T_minus_T"] = str(sp.cancel(bar(T) - T))
    out["bar_O_minus_O"] = str(sp.cancel(bar(O) - O))
    out["bar_O_over_O"] = str(sp.cancel(bar(O) / O))
    out["T_bar_invariant"] = sp.cancel(bar(T) - T) == 0
    out["O_bar_invariant"] = sp.cancel(bar(O) - O) == 0

    # report-only: does either member equal a symmetric 6j with spins <= 3/2?
    hits = []
    n6 = 0
    for js in product(range(0, 4), repeat=6):
        v = sixj(*js)
        if v is None or v == 0:
            continue
        n6 += 1
        for name, f in (("T", T), ("O", O)):
            for sq in (1, 2):
                if sp.simplify(v ** sq - f) == 0 or sp.simplify(v ** sq + f) == 0:
                    hits.append({"member": name, "twice_spins": js, "power": sq})
        # all 6j are bar invariant? (report)
    out["sixj_nonzero_checked"] = n6
    out["sixj_matches"] = hits
    print(json.dumps(out, indent=1))
    Path(__file__).with_name("bar-orientation.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
