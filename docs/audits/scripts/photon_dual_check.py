"""Exact checks for 2027-01-02-the-dual-of-the-photon-trace.md (Temperley-Lieb algebra, loop d = [2])."""
import sympy as sp
from fractions import Fraction as F
def nb(n, q): return sum(q**(n-1-2*i) for i in range(n))
# a diagram on n strands: tuple m of length 2n, tops 0..n-1, bottoms n..2n-1, m[i] = partner
def one(n): return tuple(range(n, 2*n))+tuple(range(n))
def gen(n, i):
    m = list(one(n)); m[i], m[i+1] = i+1, i; m[n+i], m[n+i+1] = n+i+1, n+i; return tuple(m)
def mul(a, b):
    n = len(a)//2; out = [None]*(2*n); seen = set()
    for s in range(2*n):
        top = s < n; x = s
        while True:
            y = a[x] if top else b[x]
            if top and y < n or not top and y >= n: break
            k = y-n if top else y; seen.add(k); x = k if top else k+n; top = not top
        out[s] = y
    loops = 0
    for k in range(n):
        if k not in seen:
            loops += 1; j = k
            while j not in seen:
                seen.add(j); i = a[j+n]-n; seen.add(i); j = b[i]
    return tuple(out), loops
def close(a):
    n = len(a)//2; seen = set(); c = 0
    for s in range(2*n):
        if s in seen: continue
        c += 1; x = s
        while x not in seen: seen.add(x); y = a[x]; seen.add(y); x = (y+n) % (2*n)
    return c
def basis(n):
    B = [one(n)]; S = set(B); g = [gen(n, i) for i in range(n-1)]
    for b in B:
        for e in g:
            c = mul(b, e)[0]
            if c not in S: S.add(c); B.append(c)
    return B
def solve(G, v):
    n = len(G); M = [list(map(F, r))+[F(x)] for r, x in zip(G, v)]
    for i in range(n):
        p = next(r for r in range(i, n) if M[r][i]); M[i], M[p] = M[p], M[i]; iv = 1/M[i][i]; M[i] = [x*iv for x in M[i]]
        for r in range(n):
            if r != i and M[r][i]: f = M[r][i]; M[r] = [x-f*y for x, y in zip(M[r], M[i])]
    return [r[-1] for r in M]
def chain(n, rev=False):
    w = one(n)
    for i in (reversed(range(n-1)) if rev else range(n-1)): w = mul(w, gen(n, i))[0]
    return w
def expo(a, b): c, l = mul(a, b); return close(c)+l
for n in (3, 4):
    B = basis(n)
    for a in B:
        for b in B:
            assert expo(a, b) == expo(b, a)
            for c in B:
                x, l = mul(a, b); y, m = mul(b, c); u, k = mul(x, c); v, r = mul(a, y); assert (u, l+k) == (v, m+r)
cat = [1, 1, 2, 5, 14, 42, 132]
for n in range(2, 7):
    B = basis(n); assert len(B) == cat[n]; E = [[expo(a, b) for b in B] for a in B]
    for q in (F(2), F(3, 2)):
        d = q+1/q; x = solve([[d**e for e in r] for r in E], [1]+[0]*(len(B)-1))
        assert x[0] == 1/nb(n+1, q)
        for rev in (False, True): assert x[B.index(chain(n, rev))] == F((-1)**(n-1))/(nb(n, q)*nb(n+1, q))
        others = [B[i] for i, v in enumerate(x) if abs(v) == 1/(nb(n, q)*nb(n+1, q))]
    print(f'n={n}: inverse form (1, e_0 e_1 ... e_{n-2}) = (-1)^{n-1}/([n][n+1]); entries of this size in the row of 1: {len(others)}')
D = sp.symbols('d'); cheb = [sp.Integer(0), sp.Integer(1)]
for i in range(9): cheb.append(sp.expand(D*cheb[-1]-cheb[-2]))
from sympy.polys.matrices import DomainMatrix
for n in range(2, 5):
    B = basis(n); G = DomainMatrix.from_Matrix(sp.Matrix(len(B), len(B), lambda i, j: D**expo(B[i], B[j]))).convert_to(sp.QQ.frac_field(D))
    den = sp.Integer(1)
    for v in G.inv().to_Matrix(): den = sp.lcm(den, sp.fraction(sp.cancel(v))[1])
    want = sp.Integer(1)
    for k in range(2, n+2): want = sp.lcm(want, cheb[k])
    print(f'n={n}: common denominator', sp.factor(den), '; lcm of [2]..[n+1]:', sp.expand(den-want) == 0)
# the photon's own basis at n = 3
q = sp.symbols('q'); B = basis(3); dq = q+1/q; e0, e1 = gen(3, 0), gen(3, 1); e01, e10 = mul(e0, e1)[0], mul(e1, e0)[0]
ix = [B.index(v) for v in (one(3), e0, e1, e01, e10)]; G = sp.Matrix(5, 5, lambda i, j: dq**expo(B[ix[i]], B[ix[j]]))
# columns: 1, s0 = q-e0, s1 = q-e1, s0 s1^-1 = (q-e0)(1/q-e1), s1 s0^-1 = (q-e1)(1/q-e0)
P = sp.Matrix([[1, q, q, 1, 1], [0, -1, 0, -1/q, -q], [0, 0, -1, -q, -1/q], [0, 0, 0, 1, 0], [0, 0, 0, 0, 1]])
I = (P.T*G*P).inv().applyfunc(lambda v: sp.factor(sp.cancel(v*nb(3, q)*nb(4, q))))
print('photon basis 1, s0, s1, s0s1^-1, s1s0^-1: inverse form times [3][4] ='); [print('  ', list(I.row(i))) for i in range(5)]
# the order of the word matters from n = 4 on
from itertools import permutations
for n in (4, 5):
    Q = F(2); B = basis(n); x = solve([[(Q+1/Q)**expo(a, b) for b in B] for a in B], [1]+[0]*(len(B)-1)); u = F((-1)**(n-1))/(nb(n, Q)*nb(n+1, Q)); R = {}
    for p in permutations(range(n-1)):
        w = one(n)
        for i in p: w = mul(w, gen(n, i))[0]
        R.setdefault(x[B.index(w)]/u, []).append(p)
    print(f'n={n}, q=2: entry for each order of the word, over the one in line order:', {str(k): v[0] for k, v in R.items()}); assert set(R[1]) == {tuple(range(n-1)), tuple(reversed(range(n-1)))}
