"""Exact checks for 2027-01-02-nine-as-a-gear-with-carry.md: 1/d turn and full turn of d strands on every channel
of the Hecke algebra (eigenvalues q, -1/q), Young's seminormal form, at rational values of q."""
from fractions import Fraction as F
def parts(n, m=None):
    m = m or n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in parts(n-k, k): yield (k,)+p
def tableaux(la):
    n = sum(la)
    if n == 0: yield {}; return
    for r in range(len(la)):
        if r == len(la)-1 or la[r] > la[r+1]:
            mu = tuple(x for x in la[:r]+(la[r]-1,)+la[r+1:] if x)
            for t in tableaux(mu): yield {**t, n: (r, la[r]-1)}
def mul(A, B): return [[sum(a*B[k][j] for k, a in enumerate(r) if a) for j in range(len(B[0]))] for r in A]
def gens(la, q):
    T = list(tableaux(la)); n = sum(la); idx = {tuple(sorted(t.items())): i for i, t in enumerate(T)}; out = []
    for i in range(1, n):
        M = [[F(0)]*len(T) for _ in T]
        for a, t in enumerate(T):
            c = lambda k: t[k][1]-t[k][0]
            d = (q-1/q)/(1-q**(2*(c(i)-c(i+1)))); M[a][a] = d
            s = dict(t); s[i], s[i+1] = t[i+1], t[i]; b = idx.get(tuple(sorted(s.items())))
            if b is not None: M[b][a] = d+1/q
        out.append(M)
    return out
def nb(n, p): return sum(p**(n-1-2*i) for i in range(n))
for q in (F(2), F(5, 3)):
    for d in range(2, 7):
        full, gear = [], F(0)
        for la in parts(d):
            G = gens(la, q); m = len(G[0]); I = [[F(i == j) for j in range(m)] for i in range(m)]
            for g in G:
                g2 = mul(g, g); assert all(g2[i][j] == (q-1/q)*g[i][j]+I[i][j] for i in range(m) for j in range(m))
            for g, h in zip(G, G[1:]): assert mul(mul(g, h), g) == mul(mul(h, g), h)
            D = I
            for g in G: D = mul(D, g)
            P = I
            for _ in range(d): P = mul(P, D)
            s = P[0][0]; assert all(P[i][j] == s*I[i][j] for i in range(m) for j in range(m))
            tr = sum(D[i][i] for i in range(m)); hook = len(la) < 2 or la[1] == 1; k = len(la)-1
            if hook:
                assert tr == (-1)**k*q**(d-1-2*k) and s == q**(d*(d-1-2*k)); full.append(s); gear += (-1)**k*tr
            else: assert tr == 0
        assert len(full) == d and sum(full) == nb(d, q**d) and gear == nb(d, q) and gear*sum(full) == nb(d*d, q)
        print(f'q={q} d={d}: gear trace lives on {d} of {len(list(parts(d)))} channels; full turn there sums to [d]_(q^d); product is [d^2]')
