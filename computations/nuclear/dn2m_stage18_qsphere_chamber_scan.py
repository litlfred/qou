import sys; sys.path.insert(0,'.'); sys.path.insert(0,'nuclear')
import _path_bridge
import mpmath as mp
from q_parameter import q_at
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30 as L
mp.mp.dps=30
q=q_at(30); h=mp.mpf(1)/2
qn=lambda x:(q**x-q**(-x))/(q-1/q)
rho=mp.sqrt(qn(2)*qn(3)/qn(4)); CK=rho*(q-1)/2; DT=(q-1)/(4*q*q)
def cas(x,qm): return qn(x)*qn(x+1) if qm else mp.mpf(x)*(x+1)
def order(C,D,orbq,soq):
    sp=[]
    for N in range(10):
        ls=list(range(N%2,N+1,2)); mc=mp.fsum((2*l+1)*cas(l,orbq) for l in ls)/sum(2*l+1 for l in ls)
        for l in ls:
            for al in ((True,) if l==0 else (True,False)):
                j=l+(h if al else -h)
                ls2=(cas(j,1)-cas(l,1)-cas(h,1)) if soq else (j*(j+1)-l*(l+1)-mp.mpf(3)/4)
                sp.append(((2*N-2*(cas(l,orbq)-mc)*D-2*C*ls2)/2,(N,l,al)))
    sp.sort(key=lambda t:t[0]); return [t[1] for t in sp]
def inchamber(C,D,o,s): return order(C,D,o,s)[:30]==list(L)
for o,s,name in ((0,0,"classical"),(1,0,"q-orbit"),(0,1,"q-l.s"),(1,1,"full q")):
    ok=[k/4000 for k in range(0,400) if inchamber(mp.mpf(k)/4000,DT,o,s)]
    print(f"{name:10s} chamber C-window at D_Thomas: {(min(ok),max(ok)) if ok else None}")
print("C_K", mp.nstr(CK,6), " C_D=(q-1)/2", mp.nstr((q-1)/2,6), " ln q/2", mp.nstr(mp.log(q)/2,6))
print("2D scan C in (0,0.1], D in (0,0.04]:")
for o,s,name in ((0,0,"classical"),(1,0,"q-orbit"),(0,1,"q-l.s"),(1,1,"full q")):
    pts=[(c/1000,d/2000) for c in range(30,101,2) for d in range(10,81,2) if inchamber(mp.mpf(c)/1000,mp.mpf(d)/2000,o,s)]
    if pts:
        print(f"  {name:10s} n={len(pts)} C [{min(p[0] for p in pts)},{max(p[0] for p in pts)}] D [{min(p[1] for p in pts)},{max(p[1] for p in pts)}]")
    else: print(f"  {name:10s} EMPTY")
