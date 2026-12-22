#!/usr/bin/env python3
"""Network-impedance readouts of the edge share (PREREGISTRATION_IMPEDANCE.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
from qou_substrate.witness import q0_stamped
import statistics, json, sys
from common import *
from flint import arb_mat, arb, ctx
ctx.prec=128
def reff(comp,A):
    ed=[(u,v) for u,v,_ in comp["edge_caps"]]
    L=arb_mat(A,A,[0]*(A*A))
    for u,v in ed:
        L[u,u]+=1; L[v,v]+=1; L[u,v]-=1; L[v,u]-=1
    M=arb_mat(A-1,A-1,[L[i,j] for i in range(1,A) for j in range(1,A)]).inv()
    def m(i,j): return arb(0) if i==0 or j==0 else M[i-1,j-1]
    out=[]
    for u,v in ed:
        r=m(u,u)+m(v,v)-2*m(u,v)
        out.append(mp.mpf(r.mid().str(40,radius=False)))
    return out
cache={}
def lev(A):
    if A not in cache: cache[A]=reff(ev.complex_for_a(A),A)
    return cache[A]
ent=json.loads((COMP/"data"/"ame2020.json").read_text(),parse_float=str)["entries"]
pop=[(int(e["Z"]),int(e["N"])) for e in ent if int(e["A"])>=2 and not e.get("binding_energy_per_A_estimated") and int(e["Z"])>=1 and int(e["N"])>=1]
rows={}; skipped=0
for (Z,N) in pop:
    A=Z+N; B=ame.get((Z,N))
    if B is None: skipped+=1; continue
    try:
        e,c,co=parts(Z,N); r=ev.evaluate(Z,N); comp=ev.complex_for_a(A); R=lev(A)
    except Exception: skipped+=1; continue
    pp,npf=comp["p_pref"],comp["n_pref"]; is_p=[False]*A
    for i in (pp[:Z] if Z<=len(pp) else pp+npf[:Z-len(pp)]): is_p[i]=True
    ecap=mp.fsum(ce*(b_pair if is_p[u]!=is_p[v] else b_like) for u,v,ce in comp["edge_caps"])
    bs=r["b_strong_MeV"]; cells=bs-ecap
    bw=[x[3] for x in e]; S=mp.fsum(bw); ne=len(e); nt=len(comp["tri_caps"])
    sh={"R0":mp.mpf(1)/2,"R1":zD,"N1":zD**min(mp.mpf(1),mp.mpf(nt)/ne),
        "NL":mp.fsum(b*r_ for b,r_ in zip(bw,R))/S,
        "NZ1":mp.fsum(b*zD**(1-r_) for b,r_ in zip(bw,R))/S,
        "NZ4":zD**(mp.mpf(ne-(A-1))/ne)}
    d={k:(v*S+cells-co-B)/B*100 for k,v in sh.items()}
    d["P"]=(bs-co-B)/B*100; d["share"]=dict(sh); d["ne"]=ne
    rows[(Z,N)]=d
print("population",len(pop),"scored",len(rows),"skipped",skipped)
KEYS=("R0","R1","N1","NL","NZ1","NZ4","P")
out={"n_population":len(pop),"n_scored":len(rows),
     "light":{n:{k:mp.nstr(rows[zn][k],4) for k in KEYS} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)),("16O",(8,8)),("40Ca",(20,20)),("208Pb",(82,126))) if zn in rows}}
for nm,sel in (("all",lambda Z,N:True),("A5_40",lambda Z,N:5<=Z+N<=40),("A41_100",lambda Z,N:41<=Z+N<=100),("A101_295",lambda Z,N:Z+N>=101)):
    pop_={k:v for k,v in rows.items() if sel(*k) and sum(k)>=5}
    if not pop_: continue
    o={"n":len(pop_)}
    for k in KEYS:
        e=[v[k] for v in pop_.values()]
        o[k]={"mean_abs":mp.nstr(sum(abs(x) for x in e)/len(e),4),"med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4)}
    byA={}
    for (Z,N),v in pop_.items(): byA.setdefault(Z+N,[]).append(v)
    o["max_perA_band"]={k:mp.nstr(max(abs(statistics.median([x[k] for x in vs])) for A,vs in byA.items() if A>=7),4) for k in KEYS if any(A>=7 for A in byA)}
    out[nm]=o
def mmean(xs):
    xs=list(xs); return mp.fsum(xs)/len(xs)
out["mean_share_by_A"]={str(A):{k:mp.nstr(mmean(rows[z]["share"][k] for z in rows if sum(z)==A),6) for k in ("N1","NL","NZ1","NZ4")} for A in (3,4,8,16,28,40,60,100,150,208,260)}
print(json.dumps(out,indent=1,default=str))
(HERE/"impedance.witness.json").write_text(json.dumps(q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/impedance_probe.py","audit_only":True,"free_parameters":0,"coulomb":"coulomb_energy.coulomb_energy_mev (corpus, labelled)","arithmetic":"python-flint arb 128-bit + mpmath 30 dps; shares kept as mpf, statistics.median on mpf lists, serialised as strings","result":out},"proton"),indent=1,default=str)+"\n")
