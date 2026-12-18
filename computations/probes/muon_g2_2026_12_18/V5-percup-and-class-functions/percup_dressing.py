import sympy as sp, os
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'percup_genuine.py')).read().split("V=[(0,1),(1,-1)]")[0])
def neg(x): return {k:-v for k,v in x.items()}
def comm(x,y): return add(mul(x,y),neg(mul(y,x)))
Vw=word([(0,1),(1,-1)])
Xs={'s0':word([(0,1)]),'s1':word([(1,1)]),'V':Vw}
words={'e=s0s1s0':[(0,1),(1,1),(0,1)],'e=s1s0s1':[(1,1),(0,1),(1,1)],
 'mu=s0^4s1^-1':[(0,1)]*4+[(1,-1)],'mu conj s1(.)s1^-1':[(1,1)]+[(0,1)]*4+[(1,-1),(1,-1)],
 'tau=s0^6s1^-1':[(0,1)]*6+[(1,-1)]}
for n,l in words.items():
    L=word(l); LV=mul(L,Vw)
    tot=sum(kappa(mul(L,comm(X,comm(X,Vw)))) for X in Xs.values())/2
    c=sp.simplify(tot/kappa(LV))
    print(f'{n:22s} c_kappa = {sp.factor(c)}   q->1: {sp.limit(c,q,1)}')
