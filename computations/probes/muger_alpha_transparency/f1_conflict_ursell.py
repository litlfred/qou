#!/usr/bin/env python3
"""F1: connected three-bond coefficient of a hard-core gas on the bond-conflict graph.

Preregistered (PREREGISTRATION.md, Follow-ups). Exact (sympy rationals). Under port rule P1
the strand-conflict graph has no edges, so Z factorises and every connected coefficient is 0.
For nucleon sharing the conflict graph on three bonds is a path or a triangle; the Ursell
coefficient [z1 z2 z3] log Z is printed. The corpus maps it to binding with a minus sign
(b3 = -phi^T_3, UrsellPartitionFunctionB3), so a positive phi^T_3 is a negative b3.
"""
import itertools

import sympy as sp

z = sp.symbols("z1:4")


def Z(conflicts):
    tot = 0
    for r in range(4):
        for S in itertools.combinations(range(3), r):
            if all((a, b) not in conflicts and (b, a) not in conflicts for a, b in itertools.combinations(S, 2)):
                tot += sp.Mul(*[z[i] for i in S])
    return tot


def phi3(conflicts):
    s = sp.expand(Z(conflicts) - 1)
    logZ = sp.expand(s - s**2 / 2 + s**3 / 3)
    return sp.Poly(logZ, *z).coeff_monomial(z[0] * z[1] * z[2])


for name, conf in (("P1 strand conflicts (none)", set()), ("path 1-2-3", {(0, 1), (1, 2)}),
                   ("triangle", {(0, 1), (1, 2), (0, 2)})):
    print(f"{name}: phi^T_3 = {phi3(conf)}  ->  b3 = {-phi3(conf)}")
