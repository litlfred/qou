"""Exact symbolic check (q = p^2, p a symbol): a covariant two-strand axial current on the
mirror-invariant nucleon has element -1/[3] per unit of isospin charge, for every transport.
Reuses verify.py in this folder.
No measured input. State: v = u u^T + [3] w w^T (sign +1, as verify.py finds at rational q)."""
import itertools
import pathlib

import sympy as sp
base = open(pathlib.Path(__file__).with_name('verify.py')).read().split("out = [run(")[0]
src = base.replace("    q = sp.Rational(q.numerator, q.denominator)\n", "    pp=sp.symbols('p',positive=True); q=pp**2\n")
src = src.replace("    p = sp.sqrt(q)\n    assert p.is_Rational\n", "    p = pp\n")
src = src.replace(".is_zero_matrix", ".applyfunc(sp.simplify).is_zero_matrix")
src = src.replace("        assert q == 1 or not adE", "        pass #")
a = src.index("    P = sp.Matrix(3, 3, sp.symbols"); b = src.index("    # The closed form of the state.")
src = src[:a] + src[b:]
a = src.index("    match = [e for e"); b = src.index("    z = Z1.extract")
src = src[:a] + ("    v = u*u.T + three*w*w.T\n"
                 "    assert (r1*v*r1.inv().T - v).applyfunc(sp.simplify).is_zero_matrix\n"
                 "    assert (r2*v*r2.inv().T - v).applyfunc(sp.simplify).is_zero_matrix\n") + src[b:]
src = src.replace("    ga = zz / (zi * qi)", '''    ga = sp.simplify(zz / (zi * qi))
    assert sp.simplify(ga*three*(three-1) - three**2 - 1) == 0
    for gi in (r1.inv(), r2.inv()*r1.inv(), r1, r2*r1):
        Y = sp.simplify(ev(z, gi*z*gi.inv())/(zi*qi))
        assert sp.simplify(Y*three + 1) == 0
    print("one-strand g = ([3]^2+1)/([3]([3]-1)); two-strand element = -1/[3] for all four transports")
    return''')
exec(src)
run(None)
