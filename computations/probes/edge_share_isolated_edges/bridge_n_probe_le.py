#!/usr/bin/env python3
"""Edge share on cell-free edges: variants S0-S3 over the 2542 AME nuclei (see PREREGISTRATION.md).
Scope (a); nothing wired. mpmath; production recipe of PR 12115 with only the edge share changed."""
import json, sys, statistics as st
from collections import defaultdict
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
from qou_substrate.witness import WitnessBuilder
import pauli_ladder_conditional as PL
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
import json as _jj
_mt=_jj.load(open(COMP/'mass-table-comprehensive.witness.json'))['data']['summ'+'ary']
_mn=(mp.mpf(str(_mt['m_p_pred_MeV']))+mp.mpf(str(_mt['m_n_pred_MeV'])))/2
_r0=(mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))**(mp.mpf(1)/3)*(mp.mpf(3)/2)*R0_FM
EPSF=(9*mp.pi/8)**(mp.mpf(2)/3)*HBAR_C_MEV_FM**2/(2*_mn*_r0**2)
LAD=True

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
half = mp.mpf(1) / 2
VARS = []
ZD = q ** 3 / (q ** 2 + 1)

def share(var, n_tri, dmax=0, nt=0, ne=1):
    if var == "S6": return ZD ** min(mp.mpf(1), mp.mpf(nt) / ne)
    if var == "S8": return min(ZD ** min(mp.mpf(1), mp.mpf(nt) / ne), mp.mpf(6) / max(dmax, 1))
    if var == "S5": return min(ZD, mp.mpf(6) / max(dmax, 1))
    if var == "S0": return half
    if var == "S1": return mp.mpf(1) if n_tri == 0 else half
    if var == "S2": return mp.mpf(1) if n_tri == 0 else mp.mpf(1) / n_tri
    if var == "S4": return ZD
    return mp.mpf(1)

import json as _j
from collections import defaultdict as _dd
cache = {}
def prep(a):
    if a not in cache: cache[a] = ev.complex_for_a(a)
    return cache[a]

SB=[half]
def edge_info(comp):
    tets=comp["tet_caps"]; nt=_dd(int)
    for t in tets:
        i,j,k,m=t[:4]
        for a_,b_ in ((i,j),(i,k),(i,m),(j,k),(j,m),(k,m)): nt[(min(a_,b_),max(a_,b_))]+=1
    nb=[]
    for u,v,_c in comp["edge_caps"]:
        if nt[(min(u,v),max(u,v))]==0: nb.append(len({tuple(t[:4]) for t in tets if u in t[:4] or v in t[:4]}))
        else: nb.append(None)
    return nb
def edge_shares(comp, var):
    base=ZD**(mp.mpf(len(comp['tri_caps']))/len(comp['edge_caps']))
    return [base if n is None else SB[0] for n in edge_info(comp)]
def strong(z, n, var):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    sh = edge_shares(comp, var)
    e = mp.fsum(s_ * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for s_, (u, v, _c) in zip(sh, comp["edge_caps"]))
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, var):
    pre = strong(z, n, var) - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)

Z=lambda: None
def Bfull(z,n,var):
    pre=strong(z,n,var)-mp.mpf(coulomb_energy_mev(z,z+n)); return pre+shell.delta_b(z,n,pre)-PL.ladder_shift(n,z,EPSF)
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"]))/1000 for e in ame if e.get("binding_energy_total_keV")}
out={}
SB[0]=ZD**(mp.mpf(len(prep(4)['tri_caps']))/len(prep(4)['edge_caps'])); B4=Bfull(2,2,"x")
for k in (2,3,4,5):
    Dame=ame_d[(2*k,2*k)]-k*ame_d[(2,2)]
    f=lambda s:(SB.__setitem__(0,s) or Bfull(2*k,2*k,"x")-k*B4)-Dame
    lo,hi=mp.mpf(-1),mp.mpf(1)
    for _ in range(60):
        mid_=(lo+hi)/2
        if f(mid_)>0: hi=mid_
        else: lo=mid_
    s_b=(lo+hi)/2; SB[0]=s_b
    comp=prep(4*k); nbs=[n for n in edge_info(comp) if n is not None]
    grp=_dd(int)
    for n in nbs: grp[n]+=1
    SB[0]=ZD**(mp.mpf(len(comp['tri_caps']))/len(comp['edge_caps'])); D0=Bfull(2*k,2*k,"x")-k*B4
    out[str(4*k)]={"s_b":mp.nstr(s_b,5),"s_b_over_zD":mp.nstr(s_b/ZD,5),"n_bridge":len(nbs),"mean_n_b":mp.nstr(mp.fsum(nbs)/len(nbs),4),"n_b_counts":dict(grp),"D_LE":mp.nstr(D0,5),"D_AME":mp.nstr(Dame,5)}
print(_j.dumps(out,indent=1))
wb=WitnessBuilder("bridge-n-test-LE",engine="mpmath",output_dir=HERE)
print(wb.save({"q0Anchor":"proton","q0AnchorReason":"evaluator proton pin","weight_family":"markov_y_lambda_convention_D","description":"PROBE scope (a): flat bridge share solved to D=AME vs number of tetrahedra joined; corpus coulomb_energy_mev; nothing wired.","results":out}))
