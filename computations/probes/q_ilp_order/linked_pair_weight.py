# exact rationals: largest trace of two nucleon cores joined by two crossings, without and with an exchange, over words that pass the rows
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'q_ilp_exchange'))
from inserted_crossings import *
f=lambda v: float(int(v.p))/int(v.q)
for q in (fmpq(101,100),fmpq(105,100),fmpq(111,100)):
    R=Rep(q); best={}
    for k in (0,2):
        for p in words(k):
            ch=R.chars(p)
            if min(ch)<0: continue
            key='apart' if k==0 else 'linked' if not ctype(perm(sum(p,()))) else 'two swaps'
            best[key]=max(best.get(key,0),f(trM(ch,q)))
    print(f(q),{k:round(v,4) for k,v in best.items()})
