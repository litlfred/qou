#!/usr/bin/env python3
"""Cell-count variants for the share exponent (PREREGISTRATION_MARKOV_CELLS.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
from qou_substrate.witness import q0_stamped
import statistics, json
from common import *
RULES=("R0","R1","M1","M2","M3","M4","M5")
rows={}; cnt={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>4 and B/A<5: continue
    try: e,c,co=parts(Z,N); comp=ev.complex_for_a(A)
    except Exception: continue
    S=mp.fsum(x[3] for x in e); ne=len(e); nt=len(comp["tri_caps"]); nk=len(comp["tet_caps"])
    ex={"M1":nt,"M2":nt+nk,"M3":nk,"M4":nt-3*nk,"M5":nt-nk}
    s={"R0":mp.mpf(1)/2,"R1":zD}
    for k,v in ex.items(): s[k]=zD**max(mp.mpf(0),min(mp.mpf(1),mp.mpf(v)/ne))
    rows[(Z,N)]={k:(v*S+c-co-B)/B*100 for k,v in s.items()}
    cnt[(Z,N)]=(ne,nt,nk)
big={k:v for k,v in rows.items() if sum(k)>=5}; hold={k:v for k,v in big.items() if k[0]!=k[1]}
out={"light":{n:{r:mp.nstr(rows[zn][r],4) for r in RULES} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)))}}
for nm,pop in (("all",big),("holdout",hold)):
    out[nm]={"n":len(pop)}
    for r in RULES:
        e=[v[r] for v in pop.values()]
        out[nm][r]={"wins":mp.nstr(100*mp.mpf(sum(abs(v[r])<abs(v["R0"]) for v in pop.values()))/len(pop),4),"med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4)}
byA={}
for (Z,N),v in hold.items(): byA.setdefault(Z+N,[]).append(v)
out["max_perA_band"]={r:mp.nstr(max(abs(statistics.median([x[r] for x in vs])) for A,vs in byA.items() if A>=7),4) for r in RULES}
print(json.dumps(out,indent=1))
(HERE/"markov-cells.witness.json").write_text(json.dumps(q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/markov_cells_probe.py","audit_only":True,"free_parameters":0,"coulomb":"coulomb_energy_mev","result":out},"proton"),indent=1)+"\n")
