"""Repaired production shell term on the nuclei with a measured mass: does it converge as the box grows?

Every 20th nuclide (A >= 16) of the 2542 compared in the mass table; box margins 8, 10, 12 pion lengths, 1/12 fm grid.
A nuclide is 'unbound' when its last proton or last neutron sits at or above zero energy in the well. No error is computed.
"""
import json,sys
from multiprocessing import Pool
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[2]; sys.path.insert(0,str(ROOT))
import nuclear_shell_term as nst
W=json.load(open(ROOT/'mass-table-comprehensive.witness.json'))
ROWS=[r for r in W['data']['rows'] if r['B_AME_MeV'] and r['B_shell_MeV'] and r['A']>=16]
MP,Q0=float(W['data']['summary']['m_p_pred_MeV']),float(W['q0Value'])
class Box(nst.ShellTerm):
    margin=8
    def _grid(s,A,k=1):
        R=nst.LAM*A**(1/3); Rb=R+s.margin*nst.LAM; n=int(Rb*nst.NGRID_PER_FM*k); h=Rb/(n+1)
        return R,h,h*np.arange(1,n+1)
def top(r):
    t=nst.ShellTerm(MP,Q0); b=float(r['B_pred_MeV'])-float(r['B_shell_MeV'])
    e,d=t._levels(r['A'],t.e_fermi+b/r['A']); c=np.cumsum(d)
    return float(max(e[np.searchsorted(c,n)] for n in (r['Z'],r['N'])))
def run(r):
    b=float(r['B_pred_MeV'])-float(r['B_shell_MeV']); o=[]
    for m in (8,10,12):
        t=Box(MP,Q0); t.margin=m; o.append(t._delta_b_grid(r['Z'],r['N'],t.e_fermi+b/r['A'],1)[0])
    return [r['Z'],r['N'],top(r)]+[float(x) for x in o]
if __name__=='__main__':
    with Pool(4) as p:
        tops=p.map(top,ROWS,chunksize=16); O=p.map(run,ROWS[::20],chunksize=1)
    M=np.array(O); T=np.array(tops)
    out={'nuclides':len(T),'unbound_last_nucleon':int((T>=0).sum()),'unbound':[[r['Z'],r['N']] for r,t in zip(ROWS,T) if t>=0]}
    for nm,m in (('bound',M[:,2]<0),('unbound',M[:,2]>=0)):
        for j,l in ((4,'8_to_10'),(5,'8_to_12')):
            d=abs(M[m][:,j]-M[m][:,3]); out[f'sample_{nm}_{l}']={'n':int(m.sum()),'median':float(np.median(d)) if len(d) else None,'max':float(d.max()) if len(d) else None}
    json.dump(out,open(Path(__file__).with_name('repaired-convergence.json'),'w')); print({k:v for k,v in out.items() if k!='unbound'})
