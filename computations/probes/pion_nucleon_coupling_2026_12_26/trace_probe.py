"""Exact test of the candidates R1-R6 in PREREGISTRATION.md. Works over Q(q); reads no measured value."""
import json
from itertools import product
from pathlib import Path

import sympy as sp

q = sp.symbols("q")
h, two, three = q - 1 / q, q + 1 / q, q**2 + 1 + q**-2
I2 = sp.eye(2)
K = sp.diag(q, 1 / q)
UP = sp.Matrix([[0, 1], [0, 0]])  # d -> u
DOWN = UP.T  # u -> d
# Basis uu, ud, du, dd; same crossing as crossOne in NucleonCovariantAxial.lean.
S = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])


def simp(m):
    return m.applyfunc(sp.cancel)


def kron(*ms):
    return sp.kronecker_product(*ms)


def on(i, a):
    return kron(*[a if k == i else I2 for k in range(3)])


def fac(x):
    return str(sp.factor(sp.cancel(x)))


Si = simp(S.inv())
s = [kron(S, I2), kron(I2, S)]
si = [kron(Si, I2), kron(I2, Si)]
K3 = kron(K, K, K)
x = simp(s[0] * si[1])
B = simp(simp(x * x) * x)
LABELS = list(product("ud", repeat=3))


def tr(m, sector=None):
    d = K3 * m
    return sp.cancel(sum(d[k, k] for k in range(8) if sector is None or sorted(LABELS[k]) == sorted(sector)))


out, checks = {}, {}
checks["hecke"] = simp(S * S - h * S - sp.eye(4)) == sp.zeros(4)
checks["braid"] = simp(s[0] * s[1] * s[0] - s[1] * s[0] * s[1]) == sp.zeros(8)
checks["trace_is_cyclic_on_words"] = sp.cancel(tr(s[0] * B) - tr(B * s[0])) == 0
part = simp(kron(I2, K) * S)
checks["markov"] = sp.cancel(part[0, 0] + part[1, 1] - part[2, 2] - part[3, 3]) == 0
out["markov_z"] = fac((part[0, 0] + part[1, 1]) / two)

# R1
tB = tr(B)
out["trB"] = fac(tB)
r1 = {}
for i in (0, 1):
    for name, w in (("+2", s[i] * s[i]), ("-2", si[i] * si[i])):
        full = sp.cancel(tr(B * w) / tB)
        r1[f"strands {i+1}{i+2}, sigma^{name}"] = {
            "ratio": fac(full), "connected": fac(full - 1),
            "connected at q=1": str(sp.cancel(full - 1).subs(q, 1))}
out["R1"] = r1
out["R1_distinct"] = len({v["ratio"] for v in r1.values()})
out["R1_preserves_labels"] = all(
    simp(m)[a, b] == 0
    for m in s + si for a in range(8) for b in range(8) if LABELS[a].count("u") != LABELS[b].count("u"))

# R2: the second component of the pion word closes around one strand.
loop = simp(kron(I2, K) * S * S)
L = sp.Matrix(2, 2, lambda a, b: sp.cancel(sum(loop[2 * a + c, 2 * b + c] for c in range(2))))
out["R2"] = {"operator": [fac(e) for e in L], "scalar": sp.cancel(L[0, 0] - L[1, 1]) == 0 and L[0, 1] == L[1, 0] == 0,
             "value/[2]": fac(L[0, 0] / two)}

# R3
out["R3"] = [fac(tr(B * on(i, UP))) for i in range(3)]

# R4
free = sp.cancel((K * UP * DOWN).trace())
tp = tr(B, "uud")
r4 = {f"{i+1}{j+1}": sp.cancel(tr(B * on(i, UP) * on(j, DOWN), "uud") / tp / free) for i in range(3) for j in range(3)}
out["R4"] = {k: {"value": fac(v), "at q=1": str(v.subs(q, 1))} for k, v in r4.items()}
out["R4_distinct"] = len({v["value"] for v in out["R4"].values()})

# R5
u, w = [-two, q**2, q], [0, 1, -q]
psi = sp.Matrix(3, 3, lambda i, j: u[i] * u[j] + three * w[i] * w[j])
z = [-q, 1 / q, 1 / q]
norm = sum(psi[i, j] ** 2 for i in range(3) for j in range(3))
ax = sum(z[i] * z[j] * psi[i, j] ** 2 for i in range(3) for j in range(3))
elt = sp.cancel(3 * ax / norm)  # the three strands give equal elements (transport_expectation)
Z = sp.diag(1 / q, -q)
leg = sp.cancel((K * Z * Z).trace())
checks["Z_traceless"] = sp.cancel((K * Z).trace()) == 0
r5 = {}
for sname, two_pt in (("sum over states", leg**2), ("per state", (leg / two) ** 2)):
    for cname, c in (("no colour factor", 1), ("colour singlet", 3)):
        g2 = sp.cancel(elt**2 / two_pt / c)
        r5[f"{sname}, {cname}"] = {"g^2": fac(g2), "at q=1": str(g2.subs(q, 1))}
t = sp.symbols("t")
out["R5"] = {"element": fac(elt), "two_point_leg": fac(leg), "variants": r5,
             "rescaling_invariant": sp.cancel((t * elt) ** 2 / (t**2 * leg**2) - elt**2 / leg**2) == 0}

# R6: the two channels of the pion word.
P1 = (S + sp.eye(4) / q) / two
v1, v0 = q**2, q**-2
checks["R6_spectral"] = simp(S * S - v1 * P1 - v0 * (sp.eye(4) - P1)) == sp.zeros(4)
out["R6"] = {"channel gap": fac(v1 - v0), "at q=1": "0"}

out["checks"] = checks
# q0 anchor: exact rational functions of a formal q, read only at q=1; never reads q0.
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "exact rational functions of formal q (values at q=1 only); never evaluates at q0"
text = json.dumps(out, indent=1, default=str)
Path(__file__).with_suffix(".witness.json").write_text(text + "\n")
print(text)
assert all(checks.values())
