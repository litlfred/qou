#!/usr/bin/env python3
"""Edge share s(t) rules vs AME (PREREGISTRATION.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py. mpmath only."""
import statistics, json
from common import *
SH={"R0":lambda t:mp.mpf(1)/2,"R1":lambda t:zD,"R4":lambda t:min(mp.mpf(1),2/mp.mpf(t)) if t else mp.mpf(1),
    "E1":lambda t:zD**(mp.mpf(t)/4),"E2":lambda t:1-(1-zD)*mp.mpf(t)/4,"E3":lambda t:zD**max(0,t-2)}
rows={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>2 and B/A<5 or (A==2 and False): 
        if A>4: continue
    try: e,c,co=parts(Z,N)
    except Exception: continue
    rows[(Z,N)]={r:(mp.fsum(f(x[0])*x[3] for x in e)+c-co-B)/B*100 for r,f in SH.items()}
light={n:{r:mp.nstr(v,4) for r,v in rows[zn].items()} for n,zn in (("2H",(1,1)),("3H",(1,2)),("4He",(2,2)))}
def stats(pop):
    o={"n":len(pop)}
    for r in SH:
        e=[v[r] for v in pop.values()]
        o[r]={"wins_vs_R0_pct":mp.nstr(100*mp.mpf(sum(1 for v in pop.values() if abs(v[r])<abs(v["R0"])))/len(pop),4),
              "median_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),
              "median_signed":mp.nstr(statistics.median(e),4),"within10":sum(1 for x in e if abs(x)<=10)}
    return o
pop={zn:v for zn,v in rows.items() if sum(zn)>=5 or True}
big={zn:v for zn,v in rows.items() if sum(zn)>=5}
hold={zn:v for zn,v in big.items() if zn[0]!=zn[1]}
sample={zn:v for zn,v in big.items() if zn[0]==zn[1]}
byA={}
for (Z,N),v in hold.items(): byA.setdefault(Z+N,[]).append(v)
perA={A:{r:mp.nstr(statistics.median([x[r] for x in vs]),3) for r in ("R0","R1","E1","E2","E3")}|{"n":len(vs)} for A,vs in sorted(byA.items())}
out={"light":light,"all_A5_40":stats(big),"holdout_Z_ne_N":stats(hold),"sample_Z_eq_N":stats(sample),"per_A_holdout_median_signed":perA}
print(json.dumps(out,indent=1))
(HERE/"edge-share-t.witness.json").write_text(json.dumps({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/edge_share_t_probe.py","audit_only":True,"free_parameters":0,"q0Anchor":"proton","reads_measured_values":"comparison column and population cut only","result":out},indent=1)+"\n")
