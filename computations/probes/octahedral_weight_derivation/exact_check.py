#!/usr/bin/env python3
"""Part A of PREREGISTRATION.md: exact checks in Q(q) (sympy), no measured value, no float.

A1 rho^2 = [2][3]/[4] = 1 + 1/(q^2+q^-2); A2 affine exponent family; A3 Kenyon ladder
continuation and [2]^2[5] - [4]^2 = [5] - [1]; A4 cable ratios c_k = [2][k+1]/[k+2],
[k+1]^2 - [k][k+2] = 1.  Numerical values at q0 are printed for reading only.
"""
import sympy as sp

q = sp.symbols("q", positive=True)
def n(k): return sp.cancel((q**k - q**-k) / (q - 1 / q))
zero = lambda e: sp.simplify(sp.together(e)) == 0
out = []
rho2 = n(2) * n(3) / n(4)
out.append(("A1 rho^2 = 1 + 1/(q^2+q^-2)", zero(rho2 - (1 + 1 / (q**2 + q**-2)))))
# A2: f = aV + bd + c through face (3,2)->1 and tet (4,3)->2
a, b, c = sp.symbols("a b c")
sol = sp.solve([3*a + 2*b + c - 1, 4*a + 3*b + c - 2], [b, c], dict=True)[0]
f_oct = sp.expand((6*a + 3*b + c).subs(sol))
out.append(("A2 f_oct = 2 + 2a (a free)", sp.simplify(f_oct - (2 + 2*a)) == 0))
out.append(("A2 per-vertex a=1 -> 4, per-dimension a=0 -> 2", (f_oct.subs(a, 1), f_oct.subs(a, 0)) == (4, 2)))
# A3: cot^2 a_k = [k]/[k+2]; ladder^2(V) = cot^2 a_{V-1}/cot^2 a_1
cot2 = lambda k: n(k) / n(k + 2)
lad2 = lambda V: sp.cancel(cot2(V - 1) / cot2(1))
out.append(("A3 ladder face^2 = rho^2", zero(lad2(3) - rho2)))
out.append(("A3 ladder tet^2 = [3]^2/[5]", zero(lad2(4) - n(3)**2 / n(5))))
out.append(("A3 ladder oct^2 = [3][5]/[7]", zero(lad2(6) - n(3) * n(5) / n(7))))
out.append(("A3 [2]^2[5] - [4]^2 = [5] - [1]", zero(n(2)**2 * n(5) - n(4)**2 - (n(5) - 1))))
out.append(("A3 rho^4 - ladder tet^2 = [3]^2([5]-[1])/([4]^2[5])",
            zero(rho2**2 - lad2(4) - n(3)**2 * (n(5) - 1) / (n(4)**2 * n(5)))))
# A4: cable ratios
ck = lambda k: n(2) * n(k + 1) / n(k + 2)
out.append(("A4 c_2 = rho^2", zero(ck(2) - rho2)))
for k in range(1, 8):
    out.append((f"A4 [k+1]^2 - [k][k+2] = 1 at k={k}", zero(n(k + 1)**2 - n(k) * n(k + 2) - 1)))
out.append(("A4 c_{k+1} - c_k = [2]/([k+2][k+3]) at k=1..6",
            all(zero(ck(k + 1) - ck(k) - n(2) / (n(k + 2) * n(k + 3))) for k in range(1, 7))))
ok = all(v for _, v in out)
for s, v in out: print(("PASS " if v else "FAIL ") + s)
q0 = sp.Rational("1.10997858275138080759166909561")
num = lambda e: sp.N(sp.sympify(e).subs(q, q0), 15)
print("reading only, at q0: rho^2 =", num(rho2), " rho^4 =", num(rho2**2),
      " ladder oct =", num(sp.sqrt(lad2(6))), " ladder tet =", num(sp.sqrt(lad2(4))))
print("ALL PASS" if ok else "SOME FAIL")
