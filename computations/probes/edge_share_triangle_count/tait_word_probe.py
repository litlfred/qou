import sys, json
from qou_substrate.witness import q0_stamped
sys.path.insert(0,str(__import__("pathlib").Path(__file__).parent))
from common import *
from mass_at_3A_proper import atom_braid_word_3A
rows=[]
for A in range(3,9):
    comp=ev.complex_for_a(A)
    E={(min(u,v),max(u,v)) for u,v,_ in comp["edge_caps"]}
    T={tuple(sorted(t[:3])) for t in comp["tri_caps"]}
    Q=[tuple(sorted(t[:4])) for t in comp["tet_caps"]]
    from itertools import combinations
    tri_closed=all(all((min(a,b),max(a,b)) in E for a,b in combinations(t,2)) for t in T)
    tet_closed=all(all(tuple(sorted(c)) in T for c in combinations(t,3)) for t in Q)
    Z=A//2; N=A-Z
    wi=atom_braid_word_3A(Z,N,include_inter=True); wo=atom_braid_word_3A(Z,N,include_inter=False)
    rows.append(dict(A=A,n_e=len(E),n_t=len(T),n_tet=len(Q),tri_closed=tri_closed,tet_closed=tet_closed,
      word_len=len(wi),word_len_no_inter=len(wo),c_prod=len(wi)-len(wo)))
for i,r in enumerate(rows):
    if i:
        p=rows[i-1]; r["d_e"]=r["n_e"]-p["n_e"]; r["d_t"]=r["n_t"]-p["n_t"]; r["d_tet"]=r["n_tet"]-p["n_tet"]
    print(r)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped({"schema":"witness/v1","scriptFile":"computations/probes/edge_share_triangle_count/tait_word_probe.py","audit_only":True,"free_parameters":0,"result":rows}, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="proton")
json.dump(_payload, open(Path(__file__).parent/"tait-word.witness.json","w"), indent=1)
