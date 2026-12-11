"""M1 rank-4 cell candidates, C1: Racah-Wigner q-6j {j j j; j j j} (preregistered in PREREGISTRATION.md).
Exact: the symbol is computed as a rational function of q with sympy (for equal spins the four Delta factors pair into
a rational square), then evaluated at the proton pin q0 in ball arithmetic (flint arb), with the energy unit E0 of
PR 13472 (bond_word_cupcap_probe.E0T). Classical check at q = 1: {1 1 1;1 1 1} = 1/6 exactly.
Run from repo root: python3 -I computations/probes/m1_rank4_cell/probe.py"""
import sys
from pathlib import Path
import sympy as sp
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "bond_word_cupcap"))
import bond_word_cupcap_probe as B  # noqa: E402
from flint import arb  # noqa: E402

Q = sp.symbols("q", positive=True)


def qint(n):
    return sp.cancel((Q ** n - Q ** (-n)) / (Q - 1 / Q)) if n else sp.Integer(0)


def qfact(n):
    out = sp.Integer(1)
    for i in range(1, n + 1):
        out *= qint(i)
    return out


def sixj_equal(j):
    """{j j j; j j j}_q, integer spin j: the four Delta factors are equal, so their product is Delta^4 (rational)."""
    delta_sq = qfact(j) ** 3 / qfact(3 * j + 1)
    s = sp.Integer(0)
    for z in range(3 * j, 4 * j + 1):
        s += (-1) ** z * qfact(z + 1) / (qfact(z - 3 * j) ** 4 * qfact(4 * j - z) ** 3)
    return sp.factor(sp.cancel(delta_sq ** 2 * s))


E0 = B.E0T
for j in (0, 1):
    expr = sixj_equal(j)
    classical = sp.nsimplify(sp.limit(expr, Q, 1))
    num, den = sp.fraction(sp.together(expr))
    pn, pd = sp.Poly(num, Q), sp.Poly(den, Q)
    ev = lambda p: sum((arb(int(c)) * B.q ** int(e[0]) for e, c in p.terms()), arb(0))
    v = ev(pn) / ev(pd)
    print(f"C1 j={j}: 6j_q = {expr}   (q=1: {classical})")
    print(f"     at q0: {v.str(15)}   cell term E0*ln|6j| = {(E0 * abs(v).log()).str(10)} MeV")
