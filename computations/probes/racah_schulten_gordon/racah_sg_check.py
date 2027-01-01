#!/usr/bin/env python3
"""Exact check of the q-Schulten-Gordon recursion in Racah form (QSchultenGordon in
QOU/MassTheory/RacahSchultenGordon.lean), and of the balanced/unbalanced mismatch.

Exact rational arithmetic (fractions.Fraction) at several rational q, plus exact
symbolic q (sympy) on a subset. This is a finite check of instances, not a proof:
the Lean file keeps the recursion as a cited named hypothesis.
No empirical value enters; nothing is fitted.
"""
import json, itertools, sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
_SUBSTRATE_PY = HERE.parents[2] / "tools" / "qou-substrate" / "python"
if _SUBSTRATE_PY.is_dir() and str(_SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE_PY))
from qou_substrate.witness import WitnessBuilder, atomic_write_json  # noqa: E402

def make(q):
    one = q / q
    def qi(n):
        return (q**n - q**(-n)) / (q - q**(-1)) if n else 0 * one
    fcache = {}
    def qf(n):
        if n not in fcache:
            r = one
            for k in range(1, n + 1): r = r * qi(k)
            fcache[n] = r
        return fcache[n]
    return qi, qf

def tri(a, b, c): return a <= b + c and b <= a + c and c <= a + b

def racah(qi, qf, j1, j2, j3, j4, j5, j6):
    a = [j1+j2+j3, j1+j5+j6, j2+j4+j6, j3+j4+j5]; b = [j1+j2+j4+j5, j1+j3+j4+j6, j2+j3+j5+j6]
    tot = 0
    for z in range(max(a), min(b) + 1):
        den = 1
        for x in a: den = den * qf(z - x)
        for x in b: den = den * qf(x - z)
        tot = tot + (-1)**z * qf(z + 1) / den
    return tot

def residual(qi, qf, j, j2, j3, j4, j5, j6):
    col = lambda jj: racah(qi, qf, jj, j2, j3, j4, j5, j6) if jj >= 0 and tri(jj, j2, j3) and tri(jj, j5, j6) else 0
    up = lambda b, c: qi(j+1+b-c) * qi(j+1-b+c)
    dn = lambda b, c: qi(b+c+1-j) * qi(b+c+1+j)
    P = (qi(2*j)*qi(2*j+1)*qi(2*j+2)*qi(j4+j3+j5+1)*qi(j3+j5-j4)
         - qi(2*j)*qi(j2+j3-j)*qi(j2+j-j3+1)*qi(j6+j5-j)*qi(j6+j-j5+1)
         - qi(2*j+2)*qi(j2+j+j3+1)*qi(j3+j-j2)*qi(j6+j5+j+1)*qi(j5+j-j6))
    return qi(2*j)*up(j2, j3)*up(j5, j6)*col(j+1) + P*col(j) + qi(2*j+2)*dn(j2, j3)*dn(j5, j6)*col(j-1)

def cases(maxl):
    for j2, j3, j4, j5, j6 in itertools.product(range(maxl + 1), repeat=5):
        if not (tri(j2, j4, j6) and tri(j3, j4, j5)): continue
        for j in range(0, 2 * maxl + 1):
            if tri(j, j2, j3) and tri(j, j5, j6): yield (j, j2, j3, j4, j5, j6)

out = {"recursion": {}, "symbolic": None}
for qs in ["3/2", "5/7", "2"]:
    qi, qf = make(F(qs))
    n = bad = 0
    for c in cases(3):
        n += 1
        if residual(qi, qf, *c) != 0: bad += 1
    out["recursion"][qs] = {"cases": n, "nonzero": bad}
try:
    import sympy as sp
    q = sp.symbols('q')
    qi0, qf0 = make(q)
    qi = lambda n: sp.cancel(qi0(n)); 
    n = bad = 0
    for c in list(cases(2)):
        n += 1
        if sp.cancel(residual(qi, qf0, *c)) != 0: bad += 1
    out["symbolic"] = {"cases": n, "nonzero": bad}
except ImportError:
    pass
# PR 11348's racahSum uses unbalanced [[n]] = 1+X+...+X^(n-1), X=q^2. Its ratio to the balanced
# Racah sum is a power of q only if every term carries the same power; check at q=3/2.
q = F(3, 2); qi, qf = make(q)
def uq(n): return sum((q*q)**i for i in range(n))
def uf(n):
    r = F(1)
    for k in range(1, n + 1): r *= uq(k)
    return r
J = (3, 2, 3, 2, 3, 2)
a = [J[0]+J[1]+J[2], J[0]+J[4]+J[5], J[1]+J[3]+J[5], J[2]+J[3]+J[4]]
b = [J[0]+J[1]+J[3]+J[4], J[0]+J[2]+J[3]+J[5], J[1]+J[2]+J[4]+J[5]]
ratios = []
for z in range(max(a), min(b) + 1):
    ps = [z - x for x in a] + [x - z for x in b]
    tb = qf(z + 1); tu = uf(z + 1)
    for x in ps: tb /= qf(x); tu /= uf(x)
    r = tb / tu; e = 0
    while r != 1: r *= q; e += 1
    ratios.append({"z": z, "balanced/unbalanced term": f"q^-{e}"})
out["unbalanced_vs_balanced"] = {"labels": J, "per_term": ratios,
    "constant_power": len({r["balanced/unbalanced term"] for r in ratios}) == 1}
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "symbolic q and the test value q = 3/2 only; never evaluates at the aether modulus q0"
out["scriptFile"] = "computations/probes/racah_schulten_gordon/racah_sg_check.py"
WitnessBuilder.stamp_staleness_metadata(
    out, script_path=__file__, engine="sympy", q0_anchor=False
)
atomic_write_json(HERE / "racah_sg_check.witness.json", out, indent=1, ensure_ascii=False)
print(json.dumps(out, indent=1))
