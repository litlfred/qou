"""Owner's plan rank 4 (qou-brng): which Markov parameter z puts the Ocneanu trace on the
k-row (sl_k) quotient?  The trace factors through the sl_N quotient iff it kills the
antisymmetrizer on N+1 strands.  Exact over Q(q, z): tau(A_k), A_k = sum_w (-q)^{-l(w)} T_w,
T^2 = hT + 1, h = q - 1/q, tau(a T_{n-1} b) = z tau(a b).  Compares the roots with
z_D = q^3/(q^2+1), the convention-D value used everywhere in the paper.  No measured input.
Run: python3 computations/probes/sl4_quotient/antisymmetrizer_trace_roots.py
"""
import itertools
from functools import lru_cache
import sympy as sp

q, z = sp.symbols('q z', positive=True)
h = q - 1/q
zD = q**3/(q**2 + 1)
Q0 = sp.Rational('1.109978582751380808')


def rmul(x, g):
    out = {}
    for w, c in x.items():
        ws = list(w); ws[g], ws[g+1] = ws[g+1], ws[g]; ws = tuple(ws)
        out[ws] = out.get(ws, 0) + c
        if w[g] > w[g+1]:
            out[w] = out.get(w, 0) + h*c
    return out


@lru_cache(maxsize=None)
def tb(w):
    n = len(w)
    if n <= 1:
        return sp.Integer(1)
    if w[-1] == n-1:
        return tb(w[:-1])
    p = w.index(n-1); u = list(w)
    for j in range(p, n-1):
        u[j], u[j+1] = u[j+1], u[j]
    x = {tuple(u[:-1]): sp.Integer(1)}
    for j in range(n-3, p-1, -1):
        x = rmul(x, j)
    return sp.expand(z*sum(c*tb(v) for v, c in x.items()))


def inv(w):
    return sum(1 for i in range(len(w)) for j in range(i+1, len(w)) if w[i] > w[j])


for k in range(2, 6):
    t = sum((-q)**(-inv(w))*tb(w) for w in itertools.permutations(range(k)))
    f = sp.factor(sp.together(t))
    print(f"k={k}: tau(A_k) = {f}")
    print(f"      at z_D: {sp.factor(sp.together(f.subs(z, zD)))}")
    roots = sp.solve(sp.numer(sp.together(f)), z)
    print(f"      roots in z: {[sp.factor(r) for r in roots]}")
    print(f"      roots at q0: {[sp.N(r.subs(q, Q0), 15) for r in roots]};  z_D(q0) = {sp.N(zD.subs(q, Q0), 15)}")

# Closed form check: the k-th factor's root is z_k = q^k/[k]_q
qint = lambda k: sum(q**(k-1-2*i) for i in range(k))
print("z_k = q^k/[k]_q matches:", [sp.simplify(q**k/qint(k) - r) == 0 for k, r in
      zip((1, 2, 3, 4), (q, q**3/(q**2+1), q**5/((q**2-q+1)*(q**2+q+1)), q**7/((q**2+1)*(q**4+1))))])

# Side probe (no paper change): the antisymmetrizer idempotent e_k = A_k / c_k,
# c_k = sum_w q^{-2 l(w)}, and its trace at the sl_2 point z_2 = z_D and the sl_4 point z_4.
print()
print(" k   tau(e_k) at z_2 (=z_D)      tau(e_k) at z_4        -ln tau(e_k)/k at z_4")
for k in range(1, 6):
    perms = list(itertools.permutations(range(k)))
    t = sum((-q)**(-inv(w))*tb(w) for w in perms)
    c = sum(q**(-2*inv(w)) for w in perms)
    e = sp.together(t/c)
    v2 = sp.N(e.subs(z, zD).subs(q, Q0), 15)
    v4 = sp.N(e.subs(z, q**4/qint(4)).subs(q, Q0), 15)
    lnv = (-sp.log(v4)/k).evalf(15) if v4 > 0 else "n/a"
    print(f" {k}   {v2!s:>22}   {v4!s:>22}   {lnv}")
