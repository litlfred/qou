"""Hecke relations as graph operators on the flag complex (Iwahori 1964).
Flags of F_q^n; A_i = adjacency 'differ only in the i-th subspace'.
Checks: A_i^2=(q-1)A_i+q, braid, far-commutation, and that a word's product of
A's equals sum_w c_w T_w (T_w = Weyl-distance-w relation) with c_w from the
completed Bokut-Shiao / Kang-Lee-Lee-Oh rewriting system (Iwahori normalisation).
Exact integer arithmetic only."""
import itertools, random, sys
import numpy as np
from gsrewrite import GS, perm_of_word

def span(vecs,q,n):
    S={tuple([0]*n)}
    for v in vecs:
        S={tuple((a+c*b)%q for a,b in zip(s,v)) for s in S for c in range(q)}
    return frozenset(S)

def flags(q,n):
    vecs=[v for v in itertools.product(range(q),repeat=n) if any(v)]
    out=[]
    def rec(chain,basis):
        if len(chain)==n-1: out.append(tuple(chain)); return
        cur=chain[-1] if chain else frozenset({tuple([0]*n)})
        seen=set()
        for v in vecs:
            if v in cur: continue
            W=span(basis+[v],q,n)
            if W in seen: continue
            seen.add(W); rec(chain+[W],basis+[v])
    rec([],[]); return out

def logq(m,q):
    d=0
    while m>1: m//=q; d+=1
    return d

def relpos(F,G,q,n):
    full=None
    def V(F,a):
        if a==0: return frozenset({tuple([0]*n)})
        if a==n: return 'all'
        return F[a-1]
    def d(a,b):
        A,B=V(F,a),V(G,b)
        if A=='all': return b
        if B=='all': return a
        return logq(len(A&B),q)
    w=[None]*n
    for a in range(1,n+1):
        for b in range(1,n+1):
            if d(a,b)-d(a-1,b)-d(a,b-1)+d(a-1,b-1)==1: w[a-1]=b-1
    return tuple(w)

def run(q,n,trials=30,seed=1):
    Fl=flags(q,n); N=len(Fl); idx={F:k for k,F in enumerate(Fl)}
    A=[np.zeros((N,N),dtype=object) for _ in range(n-1)]
    T={}
    for x,F in enumerate(Fl):
        for y,G in enumerate(Fl):
            w=relpos(F,G,q,n)
            T.setdefault(w,np.zeros((N,N),dtype=object))[x,y]=1
            diff=[k for k in range(n-1) if F[k]!=G[k]]
            if len(diff)==1: A[diff[0]][x,y]=1
    I=np.eye(N,dtype=object)
    ok=all(((A[i]@A[i])==((q-1)*A[i]+q*I)).all() for i in range(n-1))
    ok&=all(((A[i]@A[i+1]@A[i])==(A[i+1]@A[i]@A[i+1])).all() for i in range(n-2))
    ok&=all(((A[i]@A[j])==(A[j]@A[i])).all() for i in range(n-1) for j in range(i+2,n-1))
    # identify T_{s_i} with A_i and T_w for every w
    assert len(T)==len(list(itertools.permutations(range(n))))
    gs=GS(n,h=q-1,q0=q)
    rng=random.Random(seed); agree=0
    for t in range(trials):
        word=[rng.randrange(n-1) for _ in range(rng.randrange(1,9))]
        P=I.copy()
        for i in word: P=P@A[i]
        nf=gs.reduce({tuple(word):1})
        S=np.zeros((N,N),dtype=object)
        for u,c in nf.items():
            M=I.copy()
            for i in u: M=M@A[i]          # u is reduced, so this is T_perm(u)
            # check M is a single Weyl-distance class
            assert any((M==Tw).all() for Tw in T.values()), u
            S=S+c*M
        agree+= (S==P).all()
    return N,ok,agree,trials

if __name__=="__main__":
    import json, os
    rows=[]
    for q,n in [(2,3),(3,3),(2,4),(5,3)]:
        N,ok,agree,tr=run(q,n)
        rows.append({"q":q,"n":n,"flags":N,"relations_hold":bool(ok),"words_agree":int(agree),"words":tr})
        print(f"q={q} n={n}: {N} flags; relations hold: {ok}; GS normal form = Weyl-distance expansion in {agree}/{tr} words")
    out=os.path.join(os.path.dirname(__file__),"flag-graph-gs.witness.json")
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    json.dump(_WB_prov.stamp_staleness_metadata({"schema":"qou-witness/v1","computation":"flag-graph-gs-normal-form","arithmetic":"exact integer",
               "seed":1,"q0Anchor":"independent","q0AnchorReason":"exact integer check at integer q (a prime power); not the physical q0","all_pass":all(r["relations_hold"] and r["words_agree"]==r["words"] for r in rows),"rows":rows}, script_path=__file__, engine=None),
              open(out,"w"),indent=2)
