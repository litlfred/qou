import sys, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
import mpmath as mp
HERE=Path(__file__).resolve().parent; COMP=HERE.parents[1]
# The recorded witnesses were computed against the evaluator at commit 7462baabbb
# (PR 12115). To reproduce them, extract that file into a directory, e.g.
#   git show 7462baabbb:computations/tetrahedral_3d_simplicial_binding.py > DIR/tetrahedral_3d_simplicial_binding.py
# and set EDGE_SHARE_EVALUATOR_DIR=DIR. Unset, the probes use the current evaluator.
import os
_EV=os.environ.get("EDGE_SHARE_EVALUATOR_DIR")
sys.path[:0]=([_EV] if _EV else [])+[str(COMP),str(COMP/"substrate")]
set_compute_dps(30)
from qou_substrate.constants import q_at
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from coulomb_energy import coulomb_energy_mev
q=q_at(30); nuc=borromean_mass_prediction(q,1,0)
ev=T(q,mp.mpf(str(M_E_MEV)),nuc["m_p_pred_MeV"],max_a=8)
zD=q**3/(q**2+1); h=q-1/q
ame={(int(e["Z"]),int(e["N"])):mp.mpf(str(e["binding_energy_total_keV"]))/1000
     for e in json.loads((COMP/"data"/"ame2020.json").read_text())["entries"]}
b_pair=ev.b_pair_mev; b_like=b_pair*ev.w_like_ratio
def parts(Z,N):
    A=Z+N; comp=ev.complex_for_a(A); pp,npf=comp["p_pref"],comp["n_pref"]
    is_p=[False]*A
    for i in (pp[:Z] if Z<=len(pp) else pp+npf[:Z-len(pp)]): is_p[i]=True
    tc={}; deg={}
    for i,j,k,_ in comp["tri_caps"]:
        for a,b in ((i,j),(i,k),(j,k)):
            key=(min(a,b),max(a,b)); tc[key]=tc.get(key,0)+1
    edges=[]
    for u,v,_ in comp["edge_caps"]:
        deg[u]=deg.get(u,0)+1; deg[v]=deg.get(v,0)+1
    for u,v,_ in comp["edge_caps"]:
        edges.append((tc.get((min(u,v),max(u,v)),0), deg[u],deg[v], b_pair if is_p[u]!=is_p[v] else b_like))
    cells=ev.strong_contact_budget_mev(Z,N,bond_share=0)
    return edges,cells,mp.mpf(coulomb_energy_mev(Z,A))
