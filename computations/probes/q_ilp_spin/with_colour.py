# numeric: value of exchange words on two nucleons with colour, isospin (by the word) and spin (by the mirror word).
# colour scale r per crossing: 1 (Hecke), q^(-1/5) (strands bound to the line L), q^(-1/3) (determinant one), and lower powers to see where the order turns
import os, sys, itertools
H=os.path.dirname(os.path.abspath(__file__)); sys.path[:0]=[H,os.path.join(H,'..','q_ilp_exchange')]
import mirror_states as ms
# 'wider': the deuteron kind has both the least and the largest value of the class
from inserted_crossings import *
from isospin_values import idem, tr
f=lambda v: float(int(v.p))/int(v.q)
def colour(R,parts,P):
    M=P
    for s in parts: M=M*R.seg((2,2,2),s)
    return f(tr(M))
for x in (102,105,111,116):
    q=fmpq(x,100); R=Rep(q); st=ms.states(f(q))
    _,a,_=idem(R,(2,2,2),0,1); _,b,_=idem(R,(2,2,2),3,4); P=a*b
    four=[(tuple(zip((2,1,3,2),t)),) for t in itertools.product((1,-1),repeat=4)]
    one=[(((2,s),),) for s in (1,-1)]
    two=[p for p in words(2) if ctype(perm(sum(p,())))==(2,2)]
    nine=[(tuple((i,s) for i in (2,1,0,3,2,1,4,3,2)),) for s in (1,-1)]
    for nm,ws in (('one crossing',one),('two crossings',two),('four crossings',four),('whole nucleons',nine)):
        rows=[]
        for p in ws:
            w=list(sum(p,())); wr=sum(e for _,e in w); rows.append((wr,colour(R,p,P),ms.mean(f(q),w,1,0,st),ms.mean(f(q),w,0,1,st)))
        for lab,r in [(f'q^-{e:.2f}',f(q)**-e) for e in (0,.2,1/3,.6,1,2,3)]:
            D=[c*r**wr*d for wr,c,d,n in rows]; N=[c*r**wr*n for wr,c,d,n in rows]
            o='wider' if min(D)<min(N)-1e-12 and max(D)>max(N)+1e-12 else 'narrower' if min(D)>min(N)+1e-12 and max(D)<max(N)-1e-12 else 'mixed'
            print(o,f'q={f(q)} {nm:15s} {lab:8s} deuteron kind min {min(D):+.4f} max {max(D):+.4f} | two neutrons min {min(N):+.4f} max {max(N):+.4f}')
