"""Exact vertices of the 7/7 zero-false-positive chamber at omega = 1 and the ratio mu = D/C.

Facets are those of `InZeroFPSevenMagicGapChamber` (RibbonTwistSpinOrbitShapeAndWindow.lean).
Exact rational arithmetic only (fractions.Fraction); no measured value is used.
"""
from fractions import Fraction as F
from itertools import combinations

UPPER = [(12, 5), (8, 18), (-3, 47)]   # a*C + b*D < omega
LOWER = [(14, 6), (8, 23), (5, 33)]    # omega < a*C + b*D


def in_closure(c, d):
    return all(a * c + b * d <= 1 for a, b in UPPER) and all(a * c + b * d >= 1 for a, b in LOWER)


verts = set()
for (a1, b1), (a2, b2) in combinations(UPPER + LOWER, 2):
    det = a1 * b2 - a2 * b1
    if det == 0:
        continue
    c, d = F(b2 - b1, det), F(a1 - a2, det)
    if in_closure(c, d):
        verts.add((c, d))

print("vertex C, D, mu = D/C")
for c, d in sorted(verts):
    print(c, d, d / c)
mus = [d / c for c, d in verts]
print("mu range over the closed hexagon:", min(mus), max(mus))
print("Thomas ray mu = 1/2 inside:", min(mus) < F(1, 2) < max(mus))
