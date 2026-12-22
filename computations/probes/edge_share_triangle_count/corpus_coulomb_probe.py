#!/usr/bin/env python3
"""One-assembly share test on corpus Coulomb (PREREGISTRATION_CORPUS_COULOMB.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
import statistics, json
from common import *
RULES=("R0","R1","N1","N5")
rows={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>4 and B/A<5: continue
    try:
        e,c,co=parts(Z,N); r=ev.evaluate(Z,N); comp=ev.complex_for_a(A)
    except Exception: continue
    shell=r["b_pred_belt_occ_MeV"]-r["b_pred_beta_MeV"]
    S=mp.fsum(x[3] for x in e); ne=len(e); nt=len(comp["tri_caps"]); nk=len(comp["tet_caps"])
    s={"R0":mp.mpf(1)/2,"R1":zD,"N1":zD**min(mp.mpf(1),mp.mpf(nt)/ne),"N5":zD**min(mp.mpf(1),mp.mpf(nt+nk)/ne)}
    d={}
    for k,v in s.items():
        d[k+"_A"]=(v*S+c-co-B)/B*100; d[k+"_B"]=(v*S+c-co+shell-B)/B*100
    d["shell"]=float(shell); rows[(Z,N)]=d
out={}
for col in ("A","B"):
    R=[r+"_"+col for r in RULES]
    big={k:v for k,v in rows.items() if sum(k)>=5}; hold={k:v for k,v in big.items() if k[0]!=k[1]}
    o={"light":{n:{r:mp.nstr(rows[zn][r+"_"+col],4) for r in RULES} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)))}}
    for nm,pop in (("all",big),("holdout",hold)):
        o[nm]={"n":len(pop)}
        for r in RULES:
            e=[v[r+"_"+col] for v in pop.values()]
            o[nm][r]={"wins":mp.nstr(100*mp.mpf(sum(abs(v[r+"_"+col])<abs(v["R0_"+col]) for v in pop.values()))/len(pop),4),"med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4)}
    byA={}
    for (Z,N),v in hold.items(): byA.setdefault(Z+N,[]).append(v)
    o["max_perA_band"]={r:max(abs(statistics.median([x[r+"_"+col] for x in vs])) for A,vs in byA.items() if A>=7) for r in RULES}
    out[col]=o
print(json.dumps(out,indent=1,default=str))
(HERE/"corpus-coulomb-share.witness.json").write_text(json.dumps({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/corpus_coulomb_probe.py","audit_only":True,"free_parameters":0,"q0Anchor":"proton","coulomb":"coulomb_energy.coulomb_energy_mev","result":out},indent=1,default=str)+"\n")
