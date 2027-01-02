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
def laurent_in_q(expr):
    # a polynomial in s and x whose coefficients are Laurent polynomials in q:
    # after cancelling, the denominator is a constant times a power of q
    num, den = sp.fraction(sp.cancel(sp.together(expr)))
    den_ok = sp.Poly(den, q, s, x).is_monomial and sp.Poly(den, q, s, x).degree(s) == 0 \
        and sp.Poly(den, q, s, x).degree(x) == 0
    return bool(den_ok)
def defect(n, part, xx):
    c = crossing(n, part, xx); I = sp.eye(n)
    c12 = sp.kronecker_product(c, I); c23 = sp.kronecker_product(I, c)
    return (c12*c23*c12 - c23*c12*c23).applyfunc(sp.simplify)
for d, e in [(1, 1), (2, 1), (1, 2), (2, 2), (3, 1)]:
    for arr in sorted(set(itertools.permutations('V'*d + 'W'*e))):
        D = defect(d + e, arr, x)
        mult = all(v == 0 or laurent_in_q(v/(s**3*h**2*x*(x - 1))) for v in D)
        zero01 = all(sp.simplify(v.subs(x, 0)) == 0 and sp.simplify(v.subs(x, 1)) == 0 for v in D)
        nonzero_half = any(sp.simplify(v.subs(x, sp.Rational(1, 2))) != 0 for v in D)
        check(f'd={d}, e={e}, {"".join(arr)}: defect = s^3 h^2 x(x-1) * (...); zero at x=0,1; not at x=1/2',
              mult and zero01 and nonzero_half)
# the two-letter entry used in Lean: coordinate (a,b,b) with input e_a e_b e_b, a > b, parts differ
D = defect(2, ('V', 'W'), x)
idx3 = lambda a, b, c: a*4 + b*2 + c
check('two letters: entry at (1,0,0) = s^3 q h^2 x (x-1)', sp.simplify(D[idx3(1, 0, 0), idx3(1, 0, 0)] - s**3*q*h**2*x*(x - 1)) == 0)
# a larger family: the swaps between the parts are free numbers a (i < j) and b (i > j),
# and the extra term between the parts is a free number k. For three letters with both
# parts present, k != 0 (k t = 1) forces a b = s^2 and k q s = (q^2 - 1) s^2, i.e. k = s h.
a, b, k, t = sp.symbols('a b k t')
def crossing_free(n, part):
    N = n*n; M = sp.zeros(N, N); idx = lambda i, j: i*n + j
    for i in range(n):
        for j in range(n):
            col = idx(i, j)
            if i == j: M[idx(i, i), col] += s*q
            elif part[i] == part[j]:
                M[idx(j, i), col] += s
                if i > j: M[idx(i, j), col] += s*h
            elif i < j: M[idx(j, i), col] += a
            else:
                M[idx(j, i), col] += b; M[idx(i, j), col] += k
    return M
for part in [('V', 'V', 'W'), ('V', 'W', 'W'), ('V', 'W', 'V')]:
    c = crossing_free(3, part); I = sp.eye(3)
    c12 = sp.kronecker_product(c, I); c23 = sp.kronecker_product(I, c)
    eqs = [sp.numer(sp.together(v)) for v in (c12*c23*c12 - c23*c12*c23) if sp.simplify(v) != 0]
    G = sp.groebner(eqs + [k*t - 1], t, a, b, k, s, q, order='lex')
    red = lambda f: G.reduce(sp.expand(f))[1] == 0
    check(f'free swaps a, b and extra term k, letters {"".join(part)}: k != 0 forces ab = s^2 and kqs = (q^2-1)s^2',
          red(a*b - s**2) and red(k*q*s - (q**2 - 1)*s**2))
print(f'{sum(ok)}/{len(ok)} PASS')
