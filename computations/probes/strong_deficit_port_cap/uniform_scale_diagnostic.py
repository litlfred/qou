"""Diagnostic only (bean qou-h1e0): the single uniform factor on the strong part that AME would want, overall and per A band.
This is a measurement of the target, NOT a fitted parameter; nothing here enters production."""
import sys,os,json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import strong_deficit_port_cap_probe as S
mp,TB=S.mp,S.TB
from coulomb_energy import coulomb_energy_mev
from q_parameter import q_at
from codata_constants import M_E_MEV
s=json.load(open(os.path.join(S.COMP,"mass-table-comprehensive.witness.json")))["data"]["summary"]
ame=json.load(open(os.path.join(S.COMP,"data","ame2020.json")),parse_float=str)["entries"]
ev=TB.TetrahedralSimplicialEvaluator(q_at(85),mp.mpf(str(M_E_MEV)),mp.mpf(s["m_p_pred_MeV"]),max_a=430)
out=[]
for e in ame:
    if int(e["A"])<2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    Z,N=int(e["Z"]),int(e["N"]);A=Z+N
    out.append((A,ev.evaluate(Z,N)["b_strong_MeV"],mp.mpf(coulomb_energy_mev(Z,A, cell="one")),mp.mpf(str(e["binding_energy_total_keV"]))/1000))
def err(sc,sel): return mp.fsum(abs(sc*S_-C-B)/B for A,S_,C,B in sel)/len(sel)
best=min((err(mp.mpf(k)/1000,out),k) for k in range(1000,1500,5))
print("best uniform scale",best[1]/1000,"mean",mp.nstr(best[0],4))
sc=mp.mpf(best[1])/1000
for lo,hi in [(2,16),(17,56),(57,150),(151,400)]:
    sel=[o for o in out if lo<=o[0]<=hi]
    print(lo,hi,"signed",mp.nstr(mp.fsum((sc*S_-C-B)/B for A,S_,C,B in sel)/len(sel),4),"own best scale",min((err(mp.mpf(k)/1000,sel),k) for k in range(900,1500,5))[1]/1000)
