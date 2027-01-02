"""Exploratory: q-orbit oscillator plus classical spin-orbit kappa*l.s (kappa multiplies l.s, not 2l.s; units hbar omega_0). Run: python3 q_oscillator_scan.py <q0>."""
import math
def qn(x,q): return (q**x-q**-x)/(q-1/q)
def E(N,l,sg,q,kap):
    base=qn(N,q)*q**(N+1) - q*(q-1/q)/(q+1/q)*qn(l,q)*qn(l+1,q)
    ls = l/2 if sg>0 else -(l+1)/2
    return base - kap*ls
levels=[(N,l,sg) for N in range(12) for l in range(N,-1,-2) for sg in (1,-1) if not(l==0 and sg<0)]
g=lambda L: 2*L[1]+2 if L[2]>0 else 2*L[1]
sets=[lambda L,k=k: L[0]<=k for k in (0,1,2)]+[lambda L,N=N: L[0]<=N-1 or L==(N,N,1) for N in (3,4,5,6)]
def ok(q,kap):
    for S in sets:
        ins=[E(*L,q,kap) for L in levels if S(L)]; outs=[E(*L,q,kap) for L in levels if not S(L)]
        if max(ins)>=min(outs): return False
    return True
for tau in [0.005,0.01,0.015,0.02,0.022,0.025,0.03,0.035,0.04,0.05,0.07,0.09,0.1045,0.12]:
    q=math.exp(tau); ks=[k/1000 for k in range(0,2000) if ok(q,k/1000)]
    print(tau, (min(ks),max(ks)) if ks else None)
import sys
def window(tau,step=0.0005):
    q=math.exp(tau); ks=[k*step for k in range(1,int(0.4/step)) if ok(q,k*step)]
    return (min(ks),max(ks)) if ks else None
lo,hi=0.05,0.07
while hi-lo>1e-5:
    m=(lo+hi)/2
    if window(m,0.001): lo=m
    else: hi=m
print("threshold tau",lo,hi)
q0=float(sys.argv[1]) if len(sys.argv)>1 else 1.1099785827513808
for name,t in [("q0",math.log(q0)),("q0^(1/2)",math.log(q0)/2),("q0^2",2*math.log(q0))]:
    print(name,t,window(t))
