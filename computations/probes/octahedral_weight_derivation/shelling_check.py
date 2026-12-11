#!/usr/bin/env python3
"""Shelling route (PREREGISTRATION-shelling.md): exact enumeration + sympy, no measured value.

S1 simplices: every order gives back-degrees 0..n-1.  S2 octahedron K_{2,2,2}: all back-degree
multisets over the 720 orders; order independence of C*prod f(d) forces f geometric.  S3 with
edge b, face b*rho, tetrahedron b*rho^2 the octahedron is b*rho^4.
"""
import itertools
import sympy as sp

def multisets(n, adj):
    out = {}
    for o in itertools.permutations(range(n)):
        d = tuple(sorted(sum(adj(o[i], o[j]) for j in range(i)) for i in range(n)))
        out[d] = out.get(d, 0) + 1
    return out

res = []
for n in (2, 3, 4):
    m = multisets(n, lambda u, v: u != v)
    res.append((f"S1 K_{n}: only (0..{n-1})", list(m) == [tuple(range(n))]))
octm = multisets(6, lambda u, v: u != v and v != (u + 3) % 6)
expect = {(0,1,2,2,3,4), (0,1,1,3,3,4), (0,1,1,2,4,4), (0,0,2,3,3,4), (0,0,2,2,4,4)}
res.append(("S2 octahedron multisets are the five preregistered", set(octm) == expect and sum(octm.values()) == 720))
C, b, rho = sp.symbols("C b rho", positive=True)
f = sp.symbols("f0:5", positive=True)
prods = [C * sp.Mul(*[f[d] for d in m]) for m in sorted(octm)]
# geometric: substitute f_d = f0 * r^d and check all products agree
r = sp.symbols("r", positive=True)
geo = {f[d]: f[0] * r**d for d in range(5)}
res.append(("S2 geometric f makes every order agree", len({sp.simplify(p.subs(geo)) for p in prods}) == 1))
# converse: solve the order-independence equations for f1..f4 given f0
sol = sp.solve([sp.Eq(prods[0], p) for p in prods[1:]], [f[1], f[2], f[3], f[4]], dict=True)
res.append(("S2 every positive solution is geometric",
            all((lambda g: sp.simplify(g(2) * f[0] - g(1)**2) == 0 and sp.simplify(g(3) * g(1) - g(2)**2) == 0
                 and sp.simplify(g(4) * g(2) - g(3)**2) == 0)(lambda d: s.get(f[d], f[d])) for s in sol) and len(sol) >= 1))
# S3: fit edge, face, tetrahedron with geometric f
eqs = [sp.Eq(C * f[0]**2 * r, b), sp.Eq(C * f[0]**3 * r**3, b * rho), sp.Eq(C * f[0]**4 * r**6, b * rho**2)]
s3 = sp.solve(eqs, [C, f[0], r], dict=True)
W = [sp.simplify((C * f[0]**6 * r**12).subs(s)) for s in s3]
res.append(("S3 r = 1, f0 = rho, octahedron = b*rho^4", len(s3) == 1 and s3[0][r] == 1 and s3[0][f[0]] == rho
            and sp.simplify(W[0] - b * rho**4) == 0))
for s, v in res: print(("PASS " if v else "FAIL ") + s)
print("octahedron multiset counts:", dict(sorted(octm.items())))
print("ALL PASS" if all(v for _, v in res) else "SOME FAIL")
