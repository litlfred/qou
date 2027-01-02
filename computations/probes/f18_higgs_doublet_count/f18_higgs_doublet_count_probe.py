#!/usr/bin/env python3
"""F18 probe: number of Higgs doublets N_H (preregistered, see PREREGISTRATION.md).

Exact integer arithmetic only. No measured value. Prints each check and writes a witness JSON.
"""
import itertools
import json
def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a
import os
from collections import Counter

from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB

OUT = {}
FAIL = []


def check(name, got, expected):
    ok = got == expected
    print(f"[{'PASS' if ok else 'FAIL'}] {name}: got {got!r}, expected {expected!r}")
    OUT[name] = {"got": repr(got), "expected": repr(expected), "pass": ok}
    if not ok:
        FAIL.append(name)


def two_genus(p, k):
    # fibre of x^p - y^k: chi = p + k - pk, gcd(p,k) boundary components
    return p * k - p - k + 2 - _gcd(p, k)


# P1: torus links T(p,k), 2 <= p <= k <= 40, with 1 <= g <= 3
window = [(p, k) for p in range(2, 41) for k in range(p, 41) if 2 <= two_genus(p, k) <= 6]
check("P1 window torus links", window,
      [(2, 3), (2, 4), (2, 5), (2, 6), (2, 7), (2, 8), (3, 3), (3, 4), (4, 4)])

# P2: given W = T(2,4) (g=1), Z = T(2,6) (g=2), third carrier with total genus 6
third = [(p, k) for (p, k) in window if two_genus(p, k) // 2 == 6 - 1 - 2]
check("P2 genus-3 third carriers", third, [(2, 7), (2, 8), (3, 4), (4, 4)])
# doublet carriers: component count gcd = 2N, N >= 1, one component per weight of V
doublet = {f"T({p},{k})": _gcd(p, k) // 2 for (p, k) in third
           if _gcd(p, k) >= 2 and _gcd(p, k) % 2 == 0}
check("P2 doublet carriers and N", doublet, {"T(2,8)": 1, "T(4,4)": 2})

# P3: multisets of two-component carriers containing W, Z, H, total genus 6
two_comp = {"W": 1, "Z": 2, "H": 3}  # T(2,4), T(2,6), T(2,8)
sols_mult, sols_set = [], []
for nW in range(0, 7):
    for nZ in range(0, 4):
        for nH in range(0, 3):
            if min(nW, nZ, nH) < 1:
                continue
            if nW * 1 + nZ * 2 + nH * 3 == 6:
                sols_mult.append((nW, nZ, nH))
            # set reading: only distinct genera counted
            if 1 + 2 + 3 == 6:
                sols_set.append((nW, nZ, nH))
check("P3 multiplicity reading solutions", sols_mult, [(1, 1, 1)])
check("P3 set reading admits nH = 2", any(s[2] == 2 for s in sols_set), True)


# P4: Lucas even-twist trace, d = 3 (q^2 + q^-2 = 7), genus g at index g + 1
def lucas(n):
    a, b = 2, 7
    for _ in range(n):
        a, b = b, 7 * b - a
    return a


parts = []
def partitions(n, maxpart):
    if n == 0:
        yield ()
        return
    for p in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - p, p):
            yield (p,) + rest
totals = {pt: sum(lucas(g + 1) for g in pt) for pt in partitions(6, 3)}
best = max(totals, key=totals.get)
check("P4 count-free maximiser", (best, totals[best]), ((3, 3), 4414))
check("P4 (3,2,1) total", totals[(3, 2, 1)], 2576)

# P5: Lambda^* 5, strands 0,1,2 colour (6Y = -2), 3,4 weak (6Y = +3)
def y6(S):
    return sum(-2 if i < 3 else 3 for i in S)
states = [S for r in range(6) for S in itertools.combinations(range(5), r)]
weak1 = [S for S in states if sum(1 for i in S if i >= 3) == 1]
by_y = Counter(y6(S) for S in weak1)
check("P5 states with weak count 1 and 6Y=+3", by_y[3], 2)
check("P5 states with weak count 1 and 6Y=-3", by_y[-3], 2)
check("P5 doublet multiplicities by 6Y", {y: c // 2 for y, c in sorted(by_y.items())},
      {-3: 1, -1: 3, 1: 3, 3: 1})
check("P5 6Y=+3 doublet is colour singlet",
      all(all(i >= 3 for i in S) for S in weak1 if y6(S) == 3), True)

here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "f18-higgs-doublet-count.witness.json"), "w") as fh:
    json.dump(_WB.stamp_staleness_metadata(q0_stamped({"probe": "f18_higgs_doublet_count", "checks": OUT, "failures": FAIL},
                         "independent", "exact integer counts over the SU(5) states; reads no q0"), script_path=__file__, engine=None, q0_anchor=False), fh, indent=2)
print(f"{len(OUT) - len(FAIL)} / {len(OUT)} as preregistered")
