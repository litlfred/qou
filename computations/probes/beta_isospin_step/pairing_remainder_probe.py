"""Diagnostic: split the beta-minus remainder (after production + Pauli ladder) into a smooth base and a pair bonus P.

P is a measurement of the target, not a fit that enters anything. per_transition.json comes from the step probe."""
import json,statistics as st
O=json.load(open(__import__('pathlib').Path(__file__).with_name('per_transition.json')))
eps=float(__import__('json').load(open(__import__('pathlib').Path(__file__).resolve().parents[2] / 'pauli-ladder-conditional.witness.json'))['data']['inputs']['eps_F_MeV'])
def lad(n,d): m=n//2; return d*m*(m-1) if n%2==0 else d*m*m
def sh(N,Z):
    a=N+Z; d=8*eps/(3*a); mr=a/4; return lad(N,d)+lad(Z,d)-2*d*mr*(mr-1)
for o in O:
    o['left']=o['need']-(o['dEpn']+o['dF']+o['dT']+o['dH'])-(sh(o['N'],o['Z'])-sh(o['N']-1,o['Z']+1))
    o['s']=1 if (o['Z']%2 and o['N']%2) else (-1 if (o['Z']%2==0 and o['N']%2==0) else 0)
import numpy as np
for lo,hi in [(2,16),(17,56),(57,150),(151,300),(2,300)]:
    rs=[o for o in O if lo<=o['A']<=hi]
    X=np.array([[1,o['s']] for o in rs]); y=np.array([o['left'] for o in rs])
    c,res,_,_=np.linalg.lstsq(X,y,rcond=None)
    odd=[o['left'] for o in rs if o['s']==0]
    Am=st.mean(o['A'] for o in rs)
    print(f"A {lo}-{hi} n={len(rs)} base={c[0]:.3f} P={c[1]:.3f} oddA mean={st.mean(odd):.3f}  P*A^(1/3)={c[1]*Am**(1/3):.2f} P*sqrtA={c[1]*Am**.5:.2f} rms before {np.sqrt(np.mean(y**2)):.2f} after {np.sqrt(np.mean((y-X@c)**2)):.2f}")
