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
print(f'{sum(ok)}/{len(ok)} PASS')
