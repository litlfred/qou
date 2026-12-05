"""sequential_capture_bound_probe.py: rigorous fixed-A bound on the normalised product-rule
defect R = X / (V h^6 free^|S|) on q in [1, q0], z = z_D (exploratory, preregistered round 3 in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-03).

X, V, free are exact polynomials in Q[h, z]. Substituting h = (q^2-1)/q, z = q^3/(q^2+1) turns
each into an exact rational function of q (python-flint fmpq_poly). On a piece [l, l + w] a
polynomial p is enclosed by its Taylor shift at l: |p| lies in [|c0| - T, |c0| + T] with
T = sum_{k>=1} |c_k| w^k. (A first version bounded the two-variable polynomial by sign-split
monomials; the cancellation among ~3600 terms made it 3000x too loose, so it was replaced.) All
arithmetic is Fraction; q0 enters as the exact 50-digit proton-pin rational. No floats
except display.

The bound is proved on [1, 111/100], which contains [1, q0]; q0 enters only through the check
q0 < 111/100, so the grid has small denominators.

Checks:
  B1  inf |free| > 0 on [1, q0]
  B2  sup |R| <= 2 m on [1, q0] for every same-receiver set (m >= 1)
  B3  R(q = 1) = m exactly
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time
from fractions import Fraction

from flint import fmpq, fmpq_poly

HERE = os.path.dirname(os.path.abspath(__file__))
_src = open(os.path.join(HERE, "sequential_capture_variance_probe.py")).read().split('if __name__')[0]
_g = {"__name__": "scv_lib", "__file__": os.path.join(HERE, "sequential_capture_variance_probe.py")}
exec(_src, _g)
F, V, trace, sets, pairs, q0_exact = _g["F"], _g["V"], _g["trace"], _g["sets"], _g["pairs"], _g["q0_exact"]
N = int(os.environ.get("NPIECES", "64"))
T0 = time.time()


def terms(p, shift_h=0):
    return [(int(a) - shift_h, int(b), Fraction(int(c.numer()), int(c.denom())))
            for (a, b), c in p.to_dict().items()]


QX = fmpq_poly([0, 1])
HN, ZD = QX ** 2 - 1, QX ** 2 + 1  # h = HN / q, z = q^3 / ZD


def in_q(t):
    """Exact rational function of q: returns (num, a, b) with value num / (q^a ZD^b)."""
    A = max(a for a, _, _ in t)
    B = max(b for _, b, _ in t)
    lowq = min(3 * b - a + A for a, b, _ in t)
    num = fmpq_poly([0])
    for a, b, c in t:
        num += fmpq(c.numerator, c.denominator) * HN ** a * QX ** (3 * b - a + A - lowq) * ZD ** (B - b)
    return num, A - lowq, B


def coeffs_at(poly, x0):
    return [Fraction(int(c.p), int(c.q)) for c in poly(fmpq_poly([x0, 1])).coeffs()]


def enclose_abs(poly, x0, w):
    """Rigorous (min, max) of |poly| on [x0, x0 + w] by the Taylor shift at x0."""
    c = coeffs_at(poly, fmpq(x0.numerator, x0.denominator))
    tail = sum(abs(ck) * w ** k for k, ck in enumerate(c) if k > 0)
    c0 = abs(c[0]) if c else Fraction(0)
    return max(Fraction(0), c0 - tail), c0 + tail


def run(A, order, variant, grid):
    n = 3 * A - 2
    free = trace(n, F.atom_word(order, [], variant, start=1))
    fnum, fa, fb = in_q(terms(free))
    single = {b: trace(n, F.atom_word(order, [b], variant, start=1)) for b in pairs(A)}
    pieces = list(zip(grid[:-1], grid[1:]))
    fenc = [enclose_abs(fnum, l, r - l) for l, r in pieces]
    # |free| = |fnum| / (q^fa ZD^fb); on [l, r] the denominator lies in [l^fa (l^2+1)^fb, r^fa (r^2+1)^fb]
    inf_free = min(lo / (r ** fa * (r * r + 1) ** fb) for (lo, _), (l, r) in zip(fenc, pieces))
    rows = []
    for name, S in sets(A).items():
        m = sum(1 for a, b in itertools.combinations(S, 2) if a[1] == b[1])
        if m == 0:
            continue
        atom = trace(n, F.atom_word(order, S, variant, start=1))
        P = single[S[0]]
        for b in S[1:]:
            P = P * single[b]
        X = atom * free ** (len(S) - 1) - P
        Q, rem = divmod(X, V)
        assert rem == 0
        tq = terms(Q, shift_h=6)
        assert min(a for a, _, _ in tq) >= 0
        qnum, qa, qb = in_q(tq)
        k = len(S)
        # R = qnum * q^(k fa - qa) * ZD^(k fb - qb) / fnum^k
        ea, eb = k * fa - qa, k * fb - qb
        sup, inf = Fraction(0), None
        for (l, r), (flo, fhi) in zip(pieces, fenc):
            nlo, nhi = enclose_abs(qnum, l, r - l)
            dl, dr = l ** ea * (l * l + 1) ** eb, r ** ea * (r * r + 1) ** eb
            fac_lo, fac_hi = min(dl, dr), max(dl, dr)
            hi = nhi * fac_hi / flo ** k if flo > 0 else Fraction(10 ** 30)
            lo = nlo * fac_lo / fhi ** k
            sup = max(sup, hi)
            inf = lo if inf is None else min(inf, lo)
        R1 = qnum(1) * fmpq(2) ** eb / fnum(1) ** k
        R1 = Fraction(int(R1.p), int(R1.q))
        rows.append({"A": A, "order": order, "variant": variant, "set": name, "m": m,
                     "sup_R_upper": f"{float(sup):.6f}", "inf_R_lower": f"{float(inf):.6f}",
                     "sup_over_m": f"{float(sup / m):.6f}", "inf_over_m": f"{float(inf / m):.6f}",
                     "R_at_q1": str(R1), "B2": sup <= 2 * m, "B3": R1 == m})
    print(f"[{time.time() - T0:7.1f}s] A={A} {order} {variant} inf|free|>={float(inf_free):.4g}", flush=True)
    return rows, inf_free > 0


if __name__ == "__main__":
    q0, q0src = q0_exact()
    QMAX = Fraction(111, 100)  # rational cover of the proton pin: [1, q0] is inside [1, QMAX]
    assert q0 < QMAX
    qs = [1 + (QMAX - 1) * Fraction(i, N) for i in range(N + 1)]
    grid = qs
    rows, b1 = [], []
    for order in ["".join(t) for t in itertools.product("pn", repeat=3)]:
        for v in ("over", "under"):
            r, ok = run(3, order, v, grid); rows += r; b1.append(ok)
    for order in ("ppnn", "pnpn"):
        for v in ("over", "under"):
            r, ok = run(4, order, v, grid); rows += r; b1.append(ok)
    checks = {"B1_free_nonzero": f"{sum(b1)}/{len(b1)}",
              "B2_sup_le_2m": f"{sum(r['B2'] for r in rows)}/{len(rows)}",
              "B3_R_q1_eq_m": f"{sum(r['B3'] for r in rows)}/{len(rows)}",
              # the per-row strings, compared exactly (no float round trip)
              "max_sup_over_m": max((r["sup_over_m"] for r in rows), key=Fraction),
              "min_inf_over_m": min((r["inf_over_m"] for r in rows), key=Fraction)}
    print(checks)
    for r in rows:
        if not (r["B2"] and r["B3"]):
            print("MISS", r)
    with open(os.path.join(HERE, "sequential-capture-bound.witness.json" if N == 64 else f"sequential-capture-bound-n{N}.witness.json"), "w") as fh:
        json.dump({"qMax": "111/100", "q0Anchor": "proton", "q0Source": q0src, "pieces": N,
                   "description": __doc__.strip(), "engine": "python-flint exact Q[h, z] -> Q(q) + Taylor-shift enclosure",
                   "exploratory": True, "checks": checks, "rows": rows}, fh, indent=1)
