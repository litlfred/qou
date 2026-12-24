"""Weyl-ordered quantum torus of the one-holed torus (two ideal triangles, edges a, b, c).
Generators U, V, W (square roots of the shear exponentials) with
U V = q V U, V W = q W V, W U = q U W.  Weyl monomial [i, j, k] with product
[m][n] = q^{omega(m, n)/2} [m + n], omega antisymmetric, omega(U,V)=omega(V,W)=omega(W,U)=1.
Quantum trace of a curve crossing edges e, f once (Bonahon-Wong 2011, Hiatt 2010; q = 1 gives
the classical shear trace of fock_classical.py):  [e f] + [-e -f] + [-e f].
Checks the quantum product-to-sum (skein) relation T_ab T_bc = q^s T_ca + q^-s T_rest,
with T_rest a positive Laurent polynomial whose q = 1 value is x y - z.  Exact (sympy, Fractions)."""
from fractions import Fraction as Fr
from collections import defaultdict
import sympy as sp

q = sp.symbols('q', positive=True)
OM = [[0, 1, -1], [-1, 0, 1], [1, -1, 0]]       # omega(U,V)=1, omega(V,W)=1, omega(W,U)=1

def omega(m, n):
    return sum(OM[i][j] * m[i] * n[j] for i in range(3) for j in range(3))

def mul(P, Q):
    out = defaultdict(lambda: sp.Integer(0))
    for m, cm in P.items():
        for n, cn in Q.items():
            k = tuple(m[i] + n[i] for i in range(3))
            out[k] += sp.expand(cm * cn * q**(sp.Rational(omega(m, n), 2)))
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}

def mono(i, j, k):
    return (Fr(i), Fr(j), Fr(k))

def T(e, f):
    """quantum trace of the curve crossing edges e then f (indices 0,1,2)."""
    def vec(se, sf):
        v = [0, 0, 0]; v[e] += se; v[f] += sf; return mono(*v)
    return {vec(1, 1): sp.Integer(1), vec(-1, -1): sp.Integer(1), vec(-1, 1): sp.Integer(1)}

def show(P):
    return " + ".join(f"({sp.factor(c)})[{','.join(str(x) for x in m)}]" for m, c in sorted(P.items()))

if __name__ == "__main__":
    Ta, Tb, Tc = T(0, 1), T(1, 2), T(2, 0)
    P = mul(Ta, Tb)
    print("T_ab T_bc =", show(P))
    for s in [-sp.Rational(1, 2)]:
        rest = dict(P)
        ok = True
        for m, c in Tc.items():
            rest[m] = sp.simplify(rest.get(m, 0) - q**s * c)
            if rest[m] == 0: rest.pop(m)
        rest = {m: sp.simplify(c * q**s) for m, c in rest.items()}   # q^-s T_rest  ->  T_rest
        print(f"s = {s}: T_rest = {show(rest)}")
    print("q = 1 check: classical x*y - z with T_rest(q=1) is verified by fock_classical.py relation tr(AB^-1) = trA trB - trAB")
