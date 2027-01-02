"""Exact checks for docs/audits/2027-01-02-chain-response.md (sympy, no floats)."""
import itertools, sympy as sp
ok = []
def check(name, cond):
    ok.append(bool(cond)); print(('PASS' if cond else 'FAIL'), name)
t, q = sp.symbols('t q', nonzero=True)
def A(n):
    V = sp.eye(n)
    for i in range(n - 1): V[i, i + 1] = -1
    return V + t * V.T
D = lambda n: sum(t**k for k in range(n + 1))
qn = lambda n: sum(q**(n - 1 - 2*k) for k in range(n))
for n in range(1, 10):
    M = A(n); Mi = M.inv()
    check(f'n={n}: det = 1 + ... + t^n', sp.expand(M.det() - D(n)) == 0)
    check(f'n={n}: response (A^-1)_11 = D_(n-1)/D_n', sp.simplify(Mi[0, 0] - D(n - 1)/D(n)) == 0)
    check(f'n={n}: cofactors (A^-1)_1n = 1/D, (A^-1)_n1 = t^(n-1)/D, (A^-1)_nn = D_(n-1)/D',
          sp.simplify(Mi[0, n-1] - 1/D(n)) == 0 and sp.simplify(Mi[n-1, 0] - t**(n-1)/D(n)) == 0
          and sp.simplify(Mi[n-1, n-1] - D(n-1)/D(n)) == 0)
    check(f'n={n}: Casoratian D_n^2 - D_(n-1) D_(n+1) = t^n', sp.expand(D(n)**2 - D(n-1)*D(n+1) - t**n) == 0)
    Rn = D(n-1)/D(n); Rn1 = D(n)/D(n+1)
    check(f'n={n}: step = t^n/(D_n D_(n+1))', sp.simplify(Rn1 - Rn - t**n/(D(n)*D(n+1))) == 0)
    check(f'n={n}: at t=q^2 step = 1/(q [n+1][n+2])', sp.simplify((Rn1 - Rn).subs(t, q**2) - 1/(q*qn(n+1)*qn(n+2))) == 0)
    check(f'n={n}: at t=q^-2 step = q/([n+1][n+2])', sp.simplify((Rn1 - Rn).subs(t, q**-2) - q/(qn(n+1)*qn(n+2))) == 0)
    check(f'n={n}: at t=q^2 response = [n]/(q[n+1])', sp.simplify(Rn.subs(t, q**2) - qn(n)/(q*qn(n+1))) == 0)
# 7. trees with n curves: V upper triangular, 1 on the diagonal, -1 on each edge (i<j)
import networkx as nx
def classify(n):
    out = []
    for T in nx.nonisomorphic_trees(n):
        E = list(T.edges())
        V = sp.eye(n)
        for i, j in E:
            a, b = min(i, j), max(i, j); V[a, b] = -1
        S = V + V.T
        posdef = all(S[:k, :k].det() > 0 for k in range(1, n + 1))
        skew = (V - V.T).det()
        if posdef and skew == 1:
            deg = sorted(dict(T.degree()).values())
            out.append(deg)
    return out, len(list(nx.nonisomorphic_trees(n)))
def name(n, deg):
    if max(deg) <= 2: return f'A{n}'
    return f'E{n}' if n in (6, 7, 8) else f'D{n}?'
res8, count8 = classify(8)
print('   trees with 8 curves:', count8, 'kept:', [name(8, d) for d in res8])
check('23 trees with 8 curves', count8 == 23)
check('with 8 curves exactly A8 and E8 are positive definite with det(V - V^T) = 1', sorted(name(8, d) for d in res8) == ['A8', 'E8'])
expect = {2: ['A2'], 4: ['A4'], 6: ['A6', 'E6'], 8: ['A8', 'E8'], 10: ['A10']}
for n, e in expect.items():
    r, _ = classify(n)
    check(f'{n} curves (genus {n//2}): {e}', sorted(name(n, d) for d in r) == e)
print(f'{sum(ok)}/{len(ok)} PASS')
