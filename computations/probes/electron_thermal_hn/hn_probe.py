from qou_substrate.constants import Q_MP  # noqa: E402
import mpmath as mp, itertools
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
def tableaux(shape):
    n = sum(shape); res = []
    def rec(rows, k):
        if k == n: res.append(tuple(path)); return
        for r in range(len(shape)):
            if rows[r] < shape[r] and (r == 0 or rows[r-1] > rows[r]):
                rows[r] += 1; path.append((r, rows[r]-1)); rec(rows, k+1); path.pop(); rows[r] -= 1
    path = []; rec([0]*len(shape), 0); return res
def content(T): return [c - r for (r, c) in T]
def shapes(n): return [(n-b, b) if b else (n,) for b in range(0, n//2+1)]
def build(shape, q):
    Ts = tableaux(shape); cs = [content(T) for T in Ts]; idx = {tuple(c): i for i, c in enumerate(cs)}
    d = len(Ts); n = sum(shape); sig = []
    for i in range(n-1):
        M = mp.zeros(d, d)
        for a, c in enumerate(cs):
            rho = c[i+1]-c[i]
            M[a, a] = (q-1/q)/(1-q**(-2*rho))
            c2 = list(c); c2[i], c2[i+1] = c2[i+1], c2[i]; b = idx.get(tuple(c2))
            if b is not None and abs(rho) != 1:
                dp = (q-1/q)/(1-q**(2*rho))
                M[a, b] = mp.sqrt(1 + M[a, a]*dp)
        sig.append(M)
    return cs, sig
def yw(shape, q):
    n = sum(shape); a, b = shape[0], shape[1] if len(shape) > 1 else 0
    t = q**2; h = sum(t**i for i in range(a-b+1)); return (t**b)*h/(1+t)**n
def run(n, q, beta):
    num = {k: mp.mpf(0) for k in range(2, n+1)}; Z = mp.mpf(0)
    for sh in shapes(n):
        cs, sig = build(sh, q); d = len(cs); I = mp.eye(d)
        H = -sum((q*I - s for s in sig), mp.zeros(d, d)); w, V = mp.eigsy(H)
        rho = V*mp.diag([mp.exp(-beta*x) for x in w])*V.T
        rh = V*mp.diag([mp.exp(-beta*x/2) for x in w])*V.T
        y = yw(sh, q); Z += y*sum(rho[i, i] for i in range(d))
        for k in num:
            X = mp.diag([c[k-1] for c in cs]); C = X*(H*X-X*H)-(H*X-X*H)*X
            num[k] += y*sum((rh*C*rh)[i, i] for i in range(d))
    return {k: v/(2*Z) for k, v in num.items()}
for n in (3, 4):
    for q in (Q_MP, mp.mpf(2), mp.mpf(3)):
        LU1 = 1/(2*q**3*(q-1)); LU2 = (q**2+1)**2/(2*q**5*(q**4+1))
        for name, beta in (('ln q', mp.log(q)), ('2 ln q', 2*mp.log(q)), ('1', mp.mpf(1))):
            L = run(n, q, beta); s = sum(L.values())
            print(f'n={n} q={mp.nstr(q,8)} b={name:6s} ' + ' '.join(f'L{k}={mp.nstr(v,6)}' for k, v in L.items())
                  + f' sum={mp.nstr(s,6)} sum/LU1={mp.nstr(s/LU1,5)} sum/LU2={mp.nstr(s/LU2,5)} L{n}/LU2={mp.nstr(L[n]/LU2,5)}')
