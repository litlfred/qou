"""Extension, run after the preregistered Verma part: degree 3 only, depth 18 at lambda = -1 (q = 2),
and depth 14 at two non-integral highest weights (t = q^lambda = 5 at q = 2; t = 7/2 at q = 3). Exact rationals.
"""
import sys; sys.path.insert(0,'.')
from fractions import Fraction as Fr
import n18_verma_fock_probe as V
from itertools import product
from collections import Counter
from n18_braided_fock_levels_probe import add
def run(q, N, t=None):
    V.N=N
    if t is not None:
        # generic highest weight: K v_i = t q^{-2i}; E v_i = [lambda-i+1] = (t q^{-i+1} - t^{-1} q^{i-1})/(q-q^{-1})
        V.K1=lambda i,q: t*q**(-2*i)
        V.E1=lambda i,q: (t*q**(-i+1)-q**(i-1)/t)/(q-1/q)
    S=V.S2(q); k=3
    words=[w for w in product(range(N+1),repeat=k) if sum(w)<=N]
    piv={}
    def ins(r):
        for p,pr in piv.items():
            if p in r:
                c=r[p]; r=add(r,{kk:-c*vv for kk,vv in pr.items()})
        if r:
            p=min(r); c=r[p]; piv[p]={kk:vv/c for kk,vv in r.items()}
    for a in range(2):
        for z in range(N+1):
            pre=(z,) if a==1 else (); post=() if a==1 else (z,)
            for s in S:
                if sum(next(iter(s)))+z>N: continue
                ins({pre+(x,y)+post:c for (x,y),c in s.items()})
    allc=Counter(sum(w) for w in words); relc=Counter(sum(p) for p in piv)
    return [allc[d]-relc[d] for d in range(N+1)]
import time
for args in [(Fr(2),18,None),(Fr(2),14,Fr(5)),(Fr(3),14,Fr(7,2))]:
    t0=time.time(); print(args, run(*args), round(time.time()-t0,1), flush=True)
