"""Diagnostic only (not a scored row): chain-quadratic fit of the needed coefficient a*; see PREREGISTRATION.md."""
import json, sys
from pathlib import Path
from mpmath import mp, mpf, pi
H=Path(__file__).resolve().parent; R=H.parents[2]; sys.path.insert(0,str(R/"computations"))
import _path_bridge
import pauli_ladder_conditional as P
from fold_level_spacing import *
mp.dps=30
mt=json.loads(P.MASS_TABLE.read_text())["data"]; summ=mt["summary"]
m_n=(mpf(summ["m_p_pred_MeV"])+mpf(summ["m_n_pred_MeV"]))/2
r0=(mpf(3)/(4*pi*mp.sqrt(2)))**(mpf(1)/3)*(mpf(3)/2)*P.R0_FM
eps=(9*pi/8)**(mpf(2)/3)*P.HBAR_C_MEV_FM**2/(2*m_n*r0**2); akin=eps/3
print("a_kin",akin)
bp={(int(r["A"]),int(r["Z"])):mpf(r["B_pred_MeV"]) for r in mt["rows"] if r.get("B_pred_MeV") is not None}
ame=json.loads(P.AME.read_text(),parse_float=str)["entries"]
rows=[]
for e in ame:
    z,a=int(e["Z"]),int(e["A"])
    if a<2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    if (a,z) in bp: rows.append((a,z,bp[(a,z)],mpf(str(e["binding_energy_total_keV"]))/1000))
print(len(rows))
# unit shift with a=1 : d=8/A  -> shift scales linearly with a
def unit(a,z): return P.ladder_shift(a-z,z,mpf(3))  # eps=3 gives a_kin=1
bands=[(2,16),(17,56),(57,100),(101,150),(151,250),(251,400)]
from collections import defaultdict
from mpmath import matrix, lu_solve
ch=defaultdict(list)
for a,z,b,be in rows:
    if a%2==1: ch[a].append((z,b-be))
def quad(v):
    # least-squares quadratic coefficient in z
    n=len(v); zs=[x[0] for x in v]; zm=sum(zs)/n
    X=matrix(n,3)
    for i,(z,y) in enumerate(v): X[i,0]=1; X[i,1]=z-zm; X[i,2]=(z-zm)**2
    Y=matrix([y for z,y in v]); c=lu_solve(X.T*X,X.T*Y); return c[2]
for lo,hi in bands:
    num=den=mpf(0); k=0
    for a,v in ch.items():
        if not(lo<=a<=hi) or len(v)<5: continue
        cr=quad(v)  # residual (model - AME) curvature: excess binding in model = ladder curvature wanted
        cu=quad([(z,unit(a,z)) for z,_ in v])
        num+=cr*cu; den+=cu*cu; k+=1
    print(lo,hi,k,"a* (odd-A chains, quadratic part)",mp.nstr(num/den,5),"ratio",mp.nstr(num/den/akin,4))
