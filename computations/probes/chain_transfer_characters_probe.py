"""Exact two-row characters of the N-particle chain word, linear in N, by transfer matrices.

Thread "Prove the bond rule for any number of particles" (2026-11-29).  Lean:
QOU.Confinement.BondRuleGeneralN, QOU.Confinement.ChainILPOptimum, QOU.Confinement.ChainTransfer.

Method (exact arithmetic throughout; python-flint fmpq / fmpq_poly, no float):
  * quantum Schur-Weyl: on (C^2)^{(x)n} with the TL generator E = [[q,-1],[-1,1/q]] on
    span{|01>,|10>}, sigma = qI - E, sigma^{-1} = q^{-1}I - E, and
    tr(z^{#down} W) = sum_j z^j tr_j(W),  chi_{(n-j,j)}(W) = tr_j - tr_{j-1}  (j <= n/2).
  * the chain word is reordered to V0 (V1 B0) (V2 B1) ... (ChainTransfer.chainWord_eq_orderedChain);
    each step acts on at most 5 strands and overlaps its neighbours in 2, so the trace is a
    product of 16 x 16 transfer matrices with entries in Q[z].
  * q0 is the exact rational value of the 50-digit decimal pin Q_50_DIGIT_STR (proton pin).
  * reading 3 of the ILP: every two-row block >= 0; window k in {3,6}, bond m in {1,2,3},
    cost 2 sum k + 4 sum m.

Usage: python3 chain_transfer_characters_probe.py N [K1,K2,...]
Mathematics only; model units.  Prints results, writes no witness.
"""
import sys,time,collections
from pathlib import Path
from flint import fmpq, fmpq_poly, fmpq_mat
from itertools import product
_ROOT=Path(__file__).resolve().parents[2]
for p in ('tools/qou-substrate/python','computations/substrate','computations'): sys.path.insert(0,str(_ROOT/p))
from q_parameter import Q_50_DIGIT_STR
def local_E(q, nloc, g):
    d=2**nloc; M=fmpq_mat(d,d)
    for s in range(d):
        bits=[(s>>(nloc-1-t))&1 for t in range(nloc)]
        a,b=bits[g],bits[g+1]
        if a==b: continue
        s01=list(bits); s01[g],s01[g+1]=0,1; s10=list(bits); s10[g],s10[g+1]=1,0
        i01=int(''.join(map(str,s01)),2); i10=int(''.join(map(str,s10)),2)
        col = i01 if (a,b)==(0,1) else i10
        # E|01> = q|01> - |10>, E|10> = -|01> + q^-1|10>
        if (a,b)==(0,1): M[i01,col]+=q; M[i10,col]+=-1
        else: M[i01,col]+=-1; M[i10,col]+=1/q
    return M
def ident(d):
    I=fmpq_mat(d,d)
    for i in range(d): I[i,i]=1
    return I
class Chain:
    def __init__(s,q,N):
        s.q=q; s.N=N; s.n=3*N
        s.cache={}
    def sup(s,i): return list(range(0,3)) if i==0 else list(range(3*i-2,3*i+3))
    def gen(s,i,g,inv):
        key=(i,g,inv)
        if key not in s.cache:
            sp=s.sup(i); nl=len(sp); d=2**nl
            E=local_E(s.q,nl,g-sp[0]); I=ident(d)
            s.cache[key]= I*( (1/s.q) if inv else s.q) - E
        return s.cache[key]
    def word_mat(s,i,letters):
        sp=s.sup(i); M=ident(2**len(sp))
        for g,inv in letters: M=M*s.gen(i,g,inv)
        return M
    def step(s,i,k,m):
        """S_i = V_i^k B_{i-1}^m as a dense matrix on sup(i)."""
        L=[(3*i,0),(3*i+1,1)]*k
        if i>0: L+= [(3*i-1,0),(3*i,1),(3*i-2,0),(3*i-1,1)]*m
        return s.word_mat(i,L)
def transfer(S,nloc,Lw,Rw):
    """T[cin][cout] (fmpq_poly in z). Local strand layout: first Lw strands = left-shared, last Rw = right-shared."""
    Mw=nloc-Lw-Rw
    T={}
    for xL in product((0,1),repeat=Lw):
      for yL in product((0,1),repeat=Lw):
        for xR in product((0,1),repeat=Rw):
          for yR in product((0,1),repeat=Rw):
            tot=fmpq_poly([])
            for xM in product((0,1),repeat=Mw):
                out=int(''.join(map(str,yL+xM+xR)) or '0',2); inn=int(''.join(map(str,xL+xM+yR)) or '0',2)
                v=S[out,inn]
                if v!=0:
                    w=sum(xL)+sum(xM); tot+=fmpq_poly([0]*w+[v])
            if tot!=0: T[(xL+yL),(xR+yR)]=T.get(((xL+yL),(xR+yR)),0)+tot
    return T
def chars(q,N,ks,ms):
    C=Chain(q,N); vec={():fmpq_poly([1])}
    for i in range(N):
        S=C.step(i,ks[i],ms[i-1] if i>0 else 0)
        nl=len(C.sup(i)); Lw=0 if i==0 else 2; Rw=0 if i==N-1 else 2
        T=transfer(S,nl,Lw,Rw); new={}
        for (cin,cout),p in T.items():
            if cin in vec: new[cout]=new.get(cout,fmpq_poly([]))+vec[cin]*p
        vec=new
    F=vec.get((),fmpq_poly([]))
    n=3*N; c=[F.coeffs()[j] if j<len(F.coeffs()) else fmpq(0) for j in range(n+1)]
    return [c[j]-(c[j-1] if j else 0) for j in range(n//2+1)]

if __name__=="__main__":
    a,_,b=Q_50_DIGIT_STR.strip().partition('.'); q0=fmpq(int(a+b),10**len(b))
    N=int(sys.argv[1]) if len(sys.argv)>1 else 4; n=3*N; KS=(3,6); MS=(1,2,3)
    KS=tuple(int(x) for x in sys.argv[2].split(',')) if len(sys.argv)>2 else KS
    t0=time.time(); C=Chain(q0,N); T={}
    for i in range(N):
        nl=len(C.sup(i)); Lw=0 if i==0 else 2; Rw=0 if i==N-1 else 2
        for k in KS:
            for m in (MS if i>0 else (0,)):
                T[(i,k,m)]=transfer(C.step(i,k,m),nl,Lw,Rw)
    print("transfer matrices built",round(time.time()-t0,1),"s",flush=True)
    def apply(vec,Tm):
        new={}
        for (cin,cout),p in Tm.items():
            if cin in vec: new[cout]=new.get(cout,fmpq_poly([]))+vec[cin]*p
        return new
    res={}
    level={((),()):{():fmpq_poly([1])}}
    for i in range(N):
        nxt={}
        for (ks,ms),vec in level.items():
            for k in KS:
                for m in (MS if i>0 else (0,)):
                    nxt[(ks+(k,),ms+((m,) if i>0 else ()))]=apply(vec,T[(i,k,m)])
        level=nxt
    for s,vec in level.items():
        F=vec.get((),fmpq_poly([])); cs=F.coeffs(); c=[cs[j] if j<len(cs) else fmpq(0) for j in range(n+1)]
        res[s]=[c[j]-(c[j-1] if j else 0) for j in range(n//2+1)]
    print("states",len(res),round(time.time()-t0,1),"s",flush=True)
    feas={s for s,v in res.items() if all(x>0 for x in v)}
    zero=[s for s,v in res.items() if any(x==0 for x in v)]
    print("feasible",len(feas),"exact zeros",len(zero))
    by=collections.defaultdict(set)
    for s in res: by[s[1]].add(s in feas)
    kdep=[ms for ms,v in by.items() if len(v)>1]
    print("bond patterns whose feasibility depends on k:",len(kdep),sorted(kdep)[:10])
    FB=sorted(ms for ms,v in by.items() if True in v); IB=sorted(ms for ms,v in by.items() if v=={False})
    print("feasible bond patterns",len(FB),"of",len(by)); print("infeasible:",IB)
    cost=lambda s:2*sum(s[0])+4*sum(s[1]); c=min(cost(s) for s in feas)
    print("ILP optimum",c,"at",sorted(s for s in feas if cost(s)==c),"floor 10N-4 =",10*N-4)
    # r-locality test of the bond set (on patterns feasible for all k)
    Fset=set(ms for ms,v in by.items() if v=={True})
    for r in range(2,N):
        W=set(ms[j:j+r] for ms in Fset for j in range(len(ms)-r+1))
        clo={ms for ms in by if all(ms[j:j+r] in W for j in range(len(ms)-r+1))}
        print(f"{r}-window closure size",len(clo),"equals feasible set:",clo==Fset)
