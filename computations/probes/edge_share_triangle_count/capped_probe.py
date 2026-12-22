#!/usr/bin/env python3
"""N1 in the production capped assembly (PREREGISTRATION_CAPPED.md). Recorded against the evaluator at 7462baabbb (PR 12115); see common.py."""
from qou_substrate.witness import q0_stamped
import statistics, json
from common import *
from qou_substrate.precision import fmt
rows={}; seff={}
for (Z,N),B in sorted(ame.items(),key=lambda kv:(sum(kv[0]),kv[0][0])):
    A=Z+N
    if not(2<=A<=40 and Z>=1 and N>=1): continue
    if A>4 and B/A<5: continue
    try:
        e,c,co=parts(Z,N); r=ev.evaluate(Z,N); comp=ev.complex_for_a(A)
    except Exception: continue
    pp,npf=comp["p_pref"],comp["n_pref"]; is_p=[False]*A
    for i in (pp[:Z] if Z<=len(pp) else pp+npf[:Z-len(pp)]): is_p[i]=True
    ecap=mp.fsum(ce*(b_pair if is_p[u]!=is_p[v] else b_like) for u,v,ce in comp["edge_caps"])
    S=mp.fsum(x[3] for x in e); ne=len(e); nt=len(comp["tri_caps"])
    n1=zD**min(mp.mpf(1),mp.mpf(nt)/ne); bs=r["b_strong_MeV"]; cells_prod=bs-ecap
    rows[(Z,N)]={"P":(bs-co-B)/B*100,"U":(n1*S+c-co-B)/B*100,"K":(n1*S+cells_prod-co-B)/B*100}
    seff[(Z,N)]=(ecap/S,n1,cells_prod,c)
out={"light":{n:{k:mp.nstr(v,4) for k,v in rows[zn].items()} for n,zn in (("2H",(1,1)),("3H",(1,2)),("3He",(2,1)),("4He",(2,2)),("16O",(8,8)),("40Ca",(20,20)))},
     "s_eff_N1_cellsprod_cellsunc":{f"{Z}_{N}":[fmt(x) for x in seff[(Z,N)]] for (Z,N) in ((1,2),(2,2),(8,8),(20,20)) if (Z,N) in seff}}
big={k:v for k,v in rows.items() if sum(k)>=5}
for col in "PUK":
    e=[v[col] for v in big.values()]
    out[col]={"med_abs":mp.nstr(statistics.median([abs(x) for x in e]),4),"med_signed":mp.nstr(statistics.median(e),4),"mean_abs":mp.nstr(sum(abs(x) for x in e)/len(e),4)}
def _median(xs):  # mpf-preserving median (statistics.median is typed -> float)
    s = sorted(xs); n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2
byA={}
for (Z,N),v in big.items():
    if Z!=N: byA.setdefault(Z+N,[]).append(v)
out["band"]={c:fmt(max(abs(_median([x[c] for x in vs])) for A,vs in byA.items() if A>=7)) for c in "PUK"}
print(json.dumps(out,indent=1,default=str))
(HERE/"capped-share.witness.json").write_text(json.dumps(q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/capped_probe.py","audit_only":True,"free_parameters":0,"result":out},"proton"),indent=1,default=str)+"\n")
