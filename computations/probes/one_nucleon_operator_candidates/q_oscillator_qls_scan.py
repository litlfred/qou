"""Exploratory: q-oscillator with the q-deformed spin-orbit term of Raychev et al. (eq. 48).
Run: python3 q_oscillator_qls_scan.py <q>. kappa multiplies the q-deformed L.S scalar."""
import math, sys
def qn(x,q): return (q**x-q**-x)/(q-1/q)
def qls(l,j,q):
    return qn(j,q)*qn(j+1,q)-qn(l,q)*qn(l+1,q)-qn(.5,q)*qn(1.5,q)-(q-1/q)**2/(q+1/q)*qn(l,q)*qn(l+1,q)*qn(.5,q)*qn(1.5,q)
def E(N,l,sg,q,k):
    j=l+0.5*sg
    return qn(N,q)*q**(N+1)-q*(q-1/q)/(q+1/q)*qn(l,q)*qn(l+1,q)-k*qls(l,j,q)
levels=[(N,l,sg) for N in range(12) for l in range(N,-1,-2) for sg in (1,-1) if not(l==0 and sg<0)]
sets=[lambda L,k=k: L[0]<=k for k in (0,1,2)]+[lambda L,N=N: L[0]<=N-1 or L==(N,N,1) for N in (3,4,5,6)]
def ok(q,k):
    for S in sets:
        if max(E(*L,q,k) for L in levels if S(L))>=min(E(*L,q,k) for L in levels if not S(L)): return False
    return True
q0=float(sys.argv[1])
for name,q in [("q0",q0),("q0^(1/2)",q0**.5),("q0^2",q0**2)]:
    ks=[i/4000 for i in range(1,2000) if ok(q,i/4000)]
    print(name,q,(min(ks),max(ks)) if ks else None)
