"""zf1b predictions: hydrogen oscillator strengths from the exact dipole table (Gamma-moment sums).
f(nl -> n'l') = (2/3) dE * (max(l,l')/(2l+1)) * R^2, dE = (1/n^2 - 1/n'^2)/2 Hartree, R = radial <n'l'|r|nl> in a0.
Shell-averaged f(n -> n') = sum_l (2l+1)/n^2 sum_{l'=l+-1} f(nl -> n'l'). Pure numbers, no constants, no measured input.
Written and committed BEFORE any NIST data is fetched. Scope (a)."""
import json, sys
import sympy as sp
from sympy import Rational as Q, factorial as f, binomial as C

def radial_poly(n, l):
    k = n - l - 1
    c = [(-1) ** j * C(k + 2 * l + 1, k - j) * Q(2, n) ** j / f(j) for j in range(k + 1)]
    a = Q(2, n)
    norm = sum(x * y * f(2 * l + i + j + 2) / a ** (2 * l + i + j + 3) for i, x in enumerate(c) for j, y in enumerate(c))
    return 1 / norm, c

def R2(n, l, n2, l2):
    N2a, ca = radial_poly(n, l); N2b, cb = radial_poly(n2, l2)
    a = Q(1, n) + Q(1, n2)
    tot = sum(x * y * f(l + i + l2 + j + 3) / a ** (l + i + l2 + j + 4) for i, x in enumerate(ca) for j, y in enumerate(cb))
    return tot ** 2 * N2a * N2b           # exact rational: R^2

def f_line(n, l, n2, l2):
    dE = (Q(1, n**2) - Q(1, n2**2)) / 2
    return Q(2, 3) * dE * Q(max(l, l2), 2 * l + 1) * R2(n, l, n2, l2)

def f_shell(n, n2):
    return sum(Q(2 * l + 1, n**2) * f_line(n, l, n2, l2) for l in range(n) for l2 in (l - 1, l + 1) if 0 <= l2 < n2)

out = {"lines_nl": {}, "shell": {}}
for n in range(1, 4):
    for n2 in range(n + 1, 9):
        out["shell"][f"{n}->{n2}"] = {"exact": str(f_shell(n, n2)), "float": float(f_shell(n, n2))}
for (n, l, n2, l2) in [(1,0,2,1),(1,0,3,1),(1,0,4,1),(2,0,3,1),(2,1,3,0),(2,1,3,2),(2,0,4,1),(2,1,4,0),(2,1,4,2)]:
    out["lines_nl"][f"{n}{'spdf'[l]}->{n2}{'spdf'[l2]}"] = {"exact": str(f_line(n, l, n2, l2)), "float": float(f_line(n, l, n2, l2))}
json.dump(out, open(sys.argv[1], "w"), indent=1)
for k, v in out["shell"].items(): print(k, v["float"])
