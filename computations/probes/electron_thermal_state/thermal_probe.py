from qou_substrate.constants import Q_MP  # noqa: E402
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
def run(q, beta):
    s1 = mp.diag([q, -1/q])
    b, c = 1, (q**4+q**2+1)/(q**2+1)**2
    r = mp.sqrt(b/c); D = mp.diag([1, r])
    s2 = D*mp.matrix([[-1/(q**3+q), 1],[c, q**3/(q**2+1)]])*mp.inverse(D)
    I = mp.eye(2)
    H = -((q*I-s1)+(q*I-s2))
    y3, y21 = (q**4+1)/(q**2+1)**2, q**2/(q**2+1)**2
    w, V = mp.eigsy(H)
    rho = V*mp.diag([mp.exp(-beta*x) for x in w])*V.T
    rh = V*mp.diag([mp.exp(-beta*x/2) for x in w])*V.T
    X = mp.diag([-1, 1])
    C = X*(H*X-X*H) - (H*X-X*H)*X
    num = y21*sum((rh*C*rh)[i,i] for i in range(2))
    Z = y3 + y21*sum(rho[i,i] for i in range(2))
    return num/(2*Z)
for q in (Q_MP, mp.mpf(2), mp.mpf(3)):
    LU1 = 1/(2*q**3*(q-1)); LU2 = (q**2+1)**2/(2*q**5*(q**4+1))
    for name, beta in (('ln q', mp.log(q)), ('2 ln q', 2*mp.log(q)), ('1', mp.mpf(1))):
        L = run(q, beta)
        print(f'q={mp.nstr(q,8)} beta={name:6s} L={mp.nstr(L,10)} L/LU1={mp.nstr(L/LU1,8)} L/LU2={mp.nstr(L/LU2,8)}')
print('q->1 check', mp.nstr(run(mp.mpf('1.000001'), mp.mpf(1)),8))
