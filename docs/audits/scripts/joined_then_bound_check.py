"""Exact checks for docs/audits/2027-01-02-joined-then-bound.md (sympy, no floats)."""
import itertools, sympy as sp
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)
q, s, x = sp.symbols('q s x', nonzero=True)
h = q - 1/q
def crossing(n, part, xx):
    N = n*n; M = sp.zeros(N, N); idx = lambda i, j: i*n + j
    for i in range(n):
        for j in range(n):
            col = idx(i, j)
            if i == j: M[idx(i, i), col] += s*q
            elif i < j: M[idx(j, i), col] += s
            else:
                M[idx(j, i), col] += s
                M[idx(i, j), col] += s*h*(1 if part[i] == part[j] else xx)
    return M
def defect(n, part, xx):
    c = crossing(n, part, xx); I = sp.eye(n)
    c12 = sp.kronecker_product(c, I); c23 = sp.kronecker_product(I, c)
    return (c12*c23*c12 - c23*c12*c23).applyfunc(sp.simplify)
for d, e in [(1, 1), (2, 1), (1, 2), (2, 2), (3, 1)]:
    for arr in sorted(set(itertools.permutations('V'*d + 'W'*e))):
        D = defect(d + e, arr, x)
        mult = all(sp.simplify(v/(s**3*h**2*x*(x - 1))).is_polynomial(s) or v == 0 for v in D)
        zero01 = all(sp.simplify(v.subs(x, 0)) == 0 and sp.simplify(v.subs(x, 1)) == 0 for v in D)
        nonzero_half = any(sp.simplify(v.subs(x, sp.Rational(1, 2))) != 0 for v in D)
        check(f'd={d}, e={e}, {"".join(arr)}: defect = s^3 h^2 x(x-1) * (...); zero at x=0,1; not at x=1/2',
              mult and zero01 and nonzero_half)
# the two-letter entry used in Lean: coordinate (a,b,b) with input e_a e_b e_b, a > b, parts differ
D = defect(2, ('V', 'W'), x)
idx3 = lambda a, b, c: a*4 + b*2 + c
check('two letters: entry at (1,0,0) = s^3 q h^2 x (x-1)', sp.simplify(D[idx3(1, 0, 0), idx3(1, 0, 0)] - s**3*q*h**2*x*(x - 1)) == 0)
print(f'{sum(ok)}/{len(ok)} PASS')
