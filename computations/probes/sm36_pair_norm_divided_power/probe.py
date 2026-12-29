from mpmath import mp, mpf
mp.dps=60
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
q=q_at(mp.dps)
def qi(n,x): return (x**n-x**-n)/(x-1/x)
def qfac(n,x):
    r=mpf(1)
    for k in range(1,n+1): r*=qi(k,x)
    return r
As=[4,8,17,56,57,150,300]
print("A  P1=1/[A]_{q^2}  P2=1/[A]_q  A*P1  A*P2")
d={}
for A in As:
    p1=1/qi(A,q*q); p2=1/qi(A,q); d[A]=(A*p1,A*p2)
    print(A,mp.nstr(p1,6),mp.nstr(p2,6),mp.nstr(A*p1,6),mp.nstr(A*p2,6))
for i in (0,1):
    v=[d[A][i] for A in (17,56,57)]
    print("arm",i+1,"max/min over 17,56,57:",mp.nstr(max(v)/min(v),6))
print("P3 = q^{2l}/[A]_{q^2}! label average: [A]_{q^2}! at A=17:",mp.nstr(qfac(17,q*q),6))
