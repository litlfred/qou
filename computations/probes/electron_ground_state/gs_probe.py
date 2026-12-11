from qou_substrate.constants import Q_MP  # noqa: E402
import mpmath as mp, sys
sys.path.insert(0, '../electron_thermal_hn')
src = open('../electron_thermal_hn/hn_probe.py').read().split('def run')[0]
exec(src)
def gs(n, q):
    best = None
    for sh in shapes(n):
        cs, sig = build(sh, q); d = len(cs); I = mp.eye(d)
        H = -sum((q*I - s for s in sig), mp.zeros(d, d)); w, V = mp.eigsy(H)
        if best is None or w[0] < best[0]: best = (w[0], sh, cs, H, V[:, 0])
    return best
for n in (3, 4):
    for q in (Q_MP, mp.mpf(2), mp.mpf(3)):
        E0, sh, cs, H, psi = gs(n, q)
        L = {}
        for k in range(2, n+1):
            X = mp.diag([c[k-1] for c in cs]); C = X*(H*X-X*H)-(H*X-X*H)*X
            L[k] = (psi.T*C*psi)[0]/2
        s = sum(L.values())
        LU1 = 1/(2*q**3*(q-1)); LU2 = (q**2+1)**2/(2*q**5*(q**4+1))
        print(f'n={n} q={mp.nstr(q,8)} shape={sh} E0={mp.nstr(E0,6)} ' + ' '.join(f'L{k}={mp.nstr(v,6)}' for k, v in L.items())
              + f' sum={mp.nstr(s,6)} sum/LU1={mp.nstr(s/LU1,5)} sum/LU2={mp.nstr(s/LU2,5)} L{n}/LU1={mp.nstr(L[n]/LU1,5)} L{n}/LU2={mp.nstr(L[n]/LU2,5)}')
