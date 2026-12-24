#!/usr/bin/env python3
"""Shell-included share test (PREREGISTRATION_SHELL.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
import statistics, json
from common import *
from qou_substrate.precision import fmt
RULES=("R0","R1","N1","N5","N6")
rows={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>4 and B/A<5: continue
    try:
        e,c,_co=parts(Z,N); r=ev.evaluate(Z,N); comp=ev.complex_for_a(A)
    except Exception: continue
    coul=r["coul_beta_MeV"]; shell=r["b_pred_belt_occ_MeV"]-r["b_pred_beta_MeV"]
    S=mp.fsum(x[3] for x in e); ne=len(e); nt=len(comp["tri_caps"]); nk=len(comp["tet_caps"])
    s={"R0":mp.mpf(1)/2,"R1":zD,"N1":zD**min(mp.mpf(1),mp.mpf(nt)/ne),"N5":zD**min(mp.mpf(1),mp.mpf(nt+nk)/ne),"N6":zD**min(mp.mpf(1),mp.mpf(6*nk)/ne)}
    rows[(Z,N)]={k:(v*S+c-coul+shell-B)/B*100 for k,v in s.items()}
def st(pop):
    o={"n":len(pop)}
    for r in RULES:
        e=[v[r] for v in pop.values()]
        o[r]={"wins":mp.nstr(100*mp.mpf(sum(abs(v[r])<abs(v["R0"]) for v in pop.values()))/len(pop),4),"med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4)}
    return o
big={k:v for k,v in rows.items() if sum(k)>=5}; hold={k:v for k,v in big.items() if k[0]!=k[1]}
light={n:{r:mp.nstr(rows[zn][r],4) for r in RULES} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)))}
byA={}
for (Z,N),v in hold.items(): byA.setdefault(Z+N,[]).append(v)
perA={A:{r:statistics.median([x[r] for x in vs]) for r in RULES} for A,vs in sorted(byA.items()) if A>=7}
band={r:fmt(max(abs(v[r]) for v in perA.values())) for r in RULES}
out={"light":light,"all":st(big),"holdout":st(hold),"max_perA_band":band}
print(json.dumps(out,indent=1))
(HERE/"shell-share.witness.json").write_text(json.dumps({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/shell_probe.py","audit_only":True,"free_parameters":0,"q0Anchor":"proton","result":out},indent=1,default=str)+"\n")
