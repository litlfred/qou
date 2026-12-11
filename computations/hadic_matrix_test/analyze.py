import json, collections, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
REF = sys.argv[1] if len(sys.argv) > 1 else None   # optional: reading2-full-pass-states-A3.json from the collisions thread
R=[json.loads(l) for l in open(f'{HERE}/ladder_K30.jsonl')]
R={tuple(r["state"]):r for r in R}
print("states",len(R))
def truth(r):
    if any(sg==-1 for K,sg in r["alone"]): return -1
    return 1 if all(b["truth"]==1 for b in r["blocks"].values()) else (-1 if any(b["truth"]==-1 for b in r["blocks"].values()) else 0)
def cert(r):
    """(order, verdict) of the state, or (None,0)"""
    fails=[K for K,sg in r["alone"] if sg==-1]+[b["order"] for b in r["blocks"].values() if b["verdict"]==-1]
    if fails: return min(fails),-1
    if all(sg==1 for K,sg in r["alone"]) and all(b["verdict"]==1 for b in r["blocks"].values()):
        return max([K for K,_ in r["alone"]]+[b["order"] for b in r["blocks"].values()]),1
    return None,0
T={s:truth(r) for s,r in R.items()}; C={s:cert(r) for s,r in R.items()}
print("exact truth at q0: pass",sum(v==1 for v in T.values()),"fail",sum(v==-1 for v in T.values()),"boundary/undecided",sum(v==0 for v in T.values()))
mine={s for s,v in T.items() if v==1}
if REF:
    ref={tuple(x["state"]) for x in json.load(open(REF))}
    print("agrees with MPFR pass list:",mine==ref, "only mine",sorted(mine-ref),"only ref",sorted(ref-mine))
bad=[s for s in R if C[s][1]!=0 and C[s][1]!=T[s]]; print("certified verdict contradicting exact truth:",bad)
und=[s for s in R if C[s][1]==0]; print("undecided at K<=30:",len(und),sorted(und)[:10])
hf=collections.Counter(C[s][0] for s in R if C[s][1]==-1); hp=collections.Counter(C[s][0] for s in R if C[s][1]==1)
print("fail certified at order K:",sorted(hf.items())); print("pass certified at order K:",sorted(hp.items()))
cost={s:R[s]["cost"] for s in R}
def ilp(K,pos):
    S=[s for s in R if (min(s[:3])>=1 if pos else True)]
    st={s:(C[s][1] if C[s][0] is not None and C[s][0]<=K else 0) for s in S}
    feas=[s for s in S if st[s]==1]
    if not feas: return None
    c=min(cost[s] for s in feas)
    return c, sorted(s for s in feas if cost[s]==c), sum(1 for s in S if st[s]==0 and cost[s]<=c)
for pos in (False,True):
    print("k>=1 only" if pos else "k in 0..6")
    prev=None
    for K in range(31):
        r=ilp(K,pos)
        if r!=prev: print("  K",K,"->",r)
        prev=r
        if r and r[2]==0: print("  minimizer certified at K =",K); break
# naive truncation (no tail) minimizer stability: use ladder? report per pass state block orders
for s in sorted(mine,key=lambda s:(cost[s],s)):
    r=R[s]; print(s,cost[s],"alone",[K for K,_ in r["alone"]],"blocks",[b["order"] for b in r["blocks"].values()])
