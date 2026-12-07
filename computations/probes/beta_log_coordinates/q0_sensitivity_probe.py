"""Derived q0 sensitivity of the strong contact-budget binding (backup variant of PR 12563). Run from repo root with PYTHONPATH=computations:tools/qou-substrate/python. Strong part only: the corpus Coulomb and shell terms are not perturbed."""
import sys, os, time
sys.argv=["x"]
import importlib.util
sys.path[:0]=['computations','tools/qou-substrate/python','computations/probes']
import mass_table_comprehensive as M
mp=M.mp; q0=M.q_at(M.COMPUTE_DPS)
def strong(q, ZN):
    nuc=M.borromean_mass_prediction(q,1,0); 
    te=M.TetrahedralSimplicialEvaluator(q, mp.mpf(str(M.M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
    return {zn: te.strong_contact_budget_mev(*zn) for zn in ZN}
pairs=[((1,2),(2,1)),((6,8),(7,7)),((8,10),(9,9)),((19,21),(20,20)),((27,33),(28,32)),((38,52),(39,51))]
ZN=[z for p in pairs for z in p]
t=time.time(); d=mp.mpf(10)**-8
a=strong(q0*(1+d),ZN); b=strong(q0*(1-d),ZN); c=strong(q0,ZN)
for (p,dd) in pairs:
    sp=(a[p]-b[p])/(2*d)/c[p]; sd=(a[dd]-b[dd])/(2*d)/c[dd]
    dB=c[p]-c[dd]; sdB=((a[p]-a[dd])-(b[p]-b[dd]))/(2*d)
    print(p,dd,"s_p",mp.nstr(sp,5),"s_d",mp.nstr(sd,5),"dB_strong",mp.nstr(dB,5),"d(dB)/dlnq MeV",mp.nstr(sdB,5))
print(time.time()-t)
