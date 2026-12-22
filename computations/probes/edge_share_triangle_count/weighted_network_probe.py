#!/usr/bin/env python3
"""Weighted / face / response-matrix network readouts (PREREGISTRATION_NETWORK_{W,F,C}.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
from qou_substrate.witness import q0_stamped
import statistics, json
from common import *
from flint import arb_mat, arb, ctx
import tetrahedral_3d_simplicial_binding as TT
from fcc_lattice_green_exact import WatsonFccExactEvaluator
ctx.prec=128
def A_(x): return arb(mp.nstr(x,38))
def to_mp(a): return mp.mpf(a.mid().str(40,radius=False))
def weighted_R(A,ed,cond):
    L=arb_mat(A,A,[0]*(A*A))
    for (u,v),c in zip(ed,cond):
        c=A_(c); L[u,u]+=c; L[v,v]+=c; L[u,v]-=c; L[v,u]-=c
    M=arb_mat(A-1,A-1,[L[i,j] for i in range(1,A) for j in range(1,A)]).inv()
    m=lambda i,j: arb(0) if i==0 or j==0 else M[i-1,j-1]
    return [to_mp(m(u,u)+m(v,v)-2*m(u,v)) for u,v in ed]
# response matrix
W=WatsonFccExactEvaluator(max_coord=16)
PTS=TT.build_fcc_shell_ordering(430,layers=False)
# S0 sanity: Poisson residual away from origin
nn=[(1,1,0),(1,-1,0),(-1,1,0),(-1,-1,0),(1,0,1),(1,0,-1),(-1,0,1),(-1,0,-1),(0,1,1),(0,1,-1),(0,-1,1),(0,-1,-1)]
def G(d): return W.I_fcc(*d)
S0=max(abs(12*G(r)-mp.fsum(G(tuple(a+b for a,b in zip(r,n_))) for n_ in nn)) for r in ((2,0,0),(1,1,2),(2,2,0)))
S0_0=12*G((0,0,0))-mp.fsum(G(n_) for n_ in nn)
def response(A):
    pts=PTS[:A]; ed=[(u,v) for u,v,_ in ev.complex_for_a(A)["edge_caps"]]
    Mm=arb_mat(A,A,[A_(G(tuple(a-b for a,b in zip(pts[i],pts[j])))) for i in range(A) for j in range(A)])
    K=Mm.inv(); out=[]; negs=0
    for u,v in ed:
        c=-K[u,v]; R=Mm[u,u]+Mm[v,v]-2*Mm[u,v]
        cm=to_mp(c)
        if cm<0: negs+=1
        out.append(to_mp(c*R))
    return out,negs
cacheF={}; cacheC={}
ent=json.loads((COMP/"data"/"ame2020.json").read_text(),parse_float=str)["entries"]
pop=[(int(e["Z"]),int(e["N"])) for e in ent if int(e["A"])>=2 and not e.get("binding_energy_per_A_estimated") and int(e["Z"])>=1 and int(e["N"])>=1]
rows={}; negcount=0
for (Z,N) in pop:
    A=Z+N; B=ame.get((Z,N))
    if B is None: continue
    try:
        e,c,co=parts(Z,N); r=ev.evaluate(Z,N); comp=ev.complex_for_a(A)
    except Exception: continue
    pp,npf=comp["p_pref"],comp["n_pref"]; is_p=[False]*A
    for i in (pp[:Z] if Z<=len(pp) else pp+npf[:Z-len(pp)]): is_p[i]=True
    ed=[(u,v) for u,v,_ in comp["edge_caps"]]
    ecap=mp.fsum(ce*(b_pair if is_p[u]!=is_p[v] else b_like) for u,v,ce in comp["edge_caps"])
    bs=r["b_strong_MeV"]; cells=bs-ecap
    bw=[x[3] for x in e]; S=mp.fsum(bw); ne=len(e); nt=len(comp["tri_caps"])
    # W
    cw=[b/b_pair for b in bw]; Rw=weighted_R(A,ed,cw); lw=[c_*r_ for c_,r_ in zip(cw,Rw)]
    # F (per A)
    if A not in cacheF:
        cf=[1+mp.mpf(x[0])/3 for x in e]; cacheF[A]=weighted_R(A,ed,cf)
    uf=cacheF[A]
    # C (per A)
    if A not in cacheC:
        cacheC[A]=response(A); negcount+=cacheC[A][1]
    dc=cacheC[A][0]
    wm=lambda f,xs: mp.fsum(b*f(x) for b,x in zip(bw,xs))/S
    sh={"R0":mp.mpf(1)/2,"R1":zD,"N1":zD**min(mp.mpf(1),mp.mpf(nt)/ne),
        "NZ4":zD**(mp.mpf(ne-(A-1))/ne),
        "WL":wm(lambda x:x,lw),"WZ1":wm(lambda x:zD**(1-x),lw),
        "FL":wm(lambda x:x,uf),"FZ1":wm(lambda x:zD**(1-x),uf),
        "CL":wm(lambda x:x,dc),"CZ1":wm(lambda x:zD**(1-x),dc)}
    d={k:(v*S+cells-co-B)/B*100 for k,v in sh.items()}
    d["share"]=sh; rows[(Z,N)]=d
KEYS=("R0","N1","NZ4","WL","WZ1","FL","FZ1","CL","CZ1")
def med(xs): return statistics.median(xs)
out={"n_scored":len(rows),"S0_max_residual_away_from_origin":mp.nstr(S0,5),"S0_scale_at_origin":mp.nstr(S0_0,10),"negative_K_offdiag_bonded_pairs":negcount,
     "light":{n:{k:mp.nstr(rows[zn][k],4) for k in KEYS} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)),("16O",(8,8)),("40Ca",(20,20)),("208Pb",(82,126))) if zn in rows}}
for nm,sel in (("all",lambda s:True),("A5_40",lambda s:5<=s<=40),("A41_100",lambda s:41<=s<=100),("A101_295",lambda s:s>=101)):
    pop_={k:v for k,v in rows.items() if sel(sum(k)) and sum(k)>=5}
    o={"n":len(pop_)}
    for k in KEYS:
        e_=[v[k] for v in pop_.values()]
        o[k]={"mean_abs":mp.nstr(mp.fsum(abs(x) for x in e_)/len(e_),4),"med_abs":mp.nstr(med([abs(x) for x in e_]),4),"med_signed":mp.nstr(med(e_),4)}
    byA={}
    for (Z,N),v in pop_.items(): byA.setdefault(Z+N,[]).append(v)
    o["max_perA_band"]={k:mp.nstr(max(abs(med([x[k] for x in vs])) for A,vs in byA.items() if A>=7),4) for k in KEYS}
    out[nm]=o
def mmean(xs):
    xs=list(xs); return mp.fsum(xs)/len(xs)
out["mean_share_by_A"]={str(A):{k:mp.nstr(mmean(rows[z]["share"][k] for z in rows if sum(z)==A),5) for k in ("N1","NZ4","WL","WZ1","FL","FZ1","CL","CZ1")} for A in (3,4,8,16,28,40,100,208)}
print(json.dumps(out,indent=1,default=str))
(HERE/"weighted-network.witness.json").write_text(json.dumps(q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/weighted_network_probe.py","audit_only":True,"free_parameters":0,"coulomb":"coulomb_energy.coulomb_energy_mev (corpus, labelled)","arithmetic":"python-flint arb 128-bit + mpmath 30 dps; shares mpf, serialised as strings","result":out},"proton"),indent=1,default=str)+"\n")
