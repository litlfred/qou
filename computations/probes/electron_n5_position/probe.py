import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import Q_50_DIGIT_STR
set_compute_dps(40)
src = open('../electron_thermal_hn/hn_probe.py').read().split('def run')[0]
exec(src)
def run(n, q, beta, jm):
    num = {k: mp.mpf(0) for k in range(2, n+1)}; Z = mp.mpf(0)
    for sh in shapes(n):
        cs, sig = build(sh, q); d = len(cs); I = mp.eye(d)
        H = -sum((q*I - s for s in sig), mp.zeros(d, d)); w, V = mp.eigsy(H)
        rho = V*mp.diag([mp.exp(-beta*x) for x in w])*V.T
        rh = V*mp.diag([mp.exp(-beta*x/2) for x in w])*V.T
        y = yw(sh, q); Z += y*sum(rho[i, i] for i in range(d))
        for k in num:
            X = mp.diag([(q**(2*c[k-1]) if jm else c[k-1]) for c in cs]); C = X*(H*X-X*H)-(H*X-X*H)*X
            num[k] += y*sum((rh*C*rh)[i, i] for i in range(d))
    return {k: v/(2*Z) for k, v in num.items()}
qs = (mp.mpf(Q_50_DIGIT_STR), mp.mpf(2), mp.mpf(3))
hits = []
for jm, ns in ((0, (5, 6)), (1, (3, 4, 5, 6))):
    for n in ns:
        for bn in ('ln q', '2 ln q', '1'):
            rows = []
            for q in qs:
                beta = {'ln q': mp.log(q), '2 ln q': 2*mp.log(q), '1': mp.mpf(1)}[bn]
                L = run(n, q, beta, jm); L['sum'] = sum(L.values())
                LU1 = 1/(2*q**3*(q-1)); LU2 = (q**2+1)**2/(2*q**5*(q**4+1)); rows.append((L, LU1, LU2))
            for key in rows[0][0]:
                for t, ti in (('U1', 1), ('U2', 2)):
                    r = [x[0][key]/x[ti] for x in rows]
                    ok = all(abs(v-1) < 0.05 for v in r)
                    print(f'jm={jm} n={n} b={bn:6s} k={key} vs {t}: ' + ' '.join(mp.nstr(v, 5) for v in r) + (' TRACKS' if ok else ''))
                    if ok: hits.append((jm, n, bn, key, t))
print('HITS', hits)
