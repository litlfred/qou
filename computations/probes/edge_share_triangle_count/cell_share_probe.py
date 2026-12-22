#!/usr/bin/env python3
"""Cell-level share rules N1,N3 (PREREGISTRATION_CELL.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
import statistics, json
from common import *
from qou_substrate.precision import fmt, f64_repr_strings
from scipy.stats import spearmanr
def rules(e):
    ne=len(e); nt=sum(x[0] for x in e)/3; r=mp.mpf(nt)/ne
    return {"R0":mp.mpf(1)/2,"R1":zD,"N1":zD**min(mp.mpf(1),r),"N3":zD**r,"E3":None}
rows={}; sstar={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>4 and B/A<5: continue
    try: e,c,co=parts(Z,N)
    except Exception: continue
    S=mp.fsum(x[3] for x in e); R=rules(e)
    R["E3"]=mp.fsum(zD**max(0,x[0]-2)*x[3] for x in e)/S
    rows[(Z,N)]={k:(s*S+c-co-B)/B*100 for k,s in R.items()}
    rows[(Z,N)]["_s"]=dict(R)
    sstar[(Z,N)]=(B+co-c)/S
def st(pop):
    o={"n":len(pop)}
    for r in ("R0","R1","N1","N3","E3"):
        e=[v[r] for v in pop.values()]
        o[r]={"wins":mp.nstr(100*mp.mpf(sum(abs(v[r])<abs(v["R0"]) for v in pop.values()))/len(pop),4),
              "med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4)}
    return o
big={k:v for k,v in rows.items() if sum(k)>=5}; hold={k:v for k,v in big.items() if k[0]!=k[1]}
light={n:{r:mp.nstr(rows[zn][r],4) for r in ("N1","N3")} for n,zn in (("2H",(1,1)),("3H",(1,2)),("4He",(2,2)))}
byA={}
for (Z,N),v in hold.items(): byA.setdefault(Z+N,[]).append(v)
perA={A:{r:statistics.median([x[r] for x in vs]) for r in ("N1","N3")} for A,vs in sorted(byA.items()) if A>=7}
band={r:fmt(max(abs(v[r]) for v in perA.values())) for r in ("N1","N3")}
nz=[k for k in rows if k[0]==k[1] and sum(k)>=3 and sum(k)!=6]
sp={r:f64_repr_strings(float(spearmanr([float(rows[k]["_s"][r]) for k in nz],[float(sstar[k]) for k in nz])[0])) for r in ("N1","N3")}
spall={r:f64_repr_strings(float(spearmanr([float(rows[k]["_s"][r]) for k in rows],[float(sstar[k]) for k in rows])[0])) for r in ("N1","N3")}
out={"light":light,"all":st(big),"holdout":st(hold),"max_abs_perA_band_A7_40":band,"spearman_NeqZ_vs_sstar":sp,"spearman_all_vs_sstar_posthoc":spall,
     "s_N1_by_nucleus":{f"{Z}_{N}":fmt(rows[(Z,N)]["_s"]["N1"]) for (Z,N) in [(1,1),(1,2),(2,2),(4,4),(8,8),(14,14),(20,20)] if (Z,N) in rows}}
print(json.dumps(out,indent=1))
(HERE/"cell-share.witness.json").write_text(json.dumps({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/cell_share_probe.py","audit_only":True,"free_parameters":0,"q0Anchor":"proton","result":out},indent=1,default=str)+"\n")
