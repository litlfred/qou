"""Exploratory: sensitivity of production dB_shell to hidden cutoffs + Wigner-Kirkwood smooth part."""
from pathlib import Path
import sys,json,math,os
sys.path.insert(0,str(Path(__file__).resolve().parents[2]))
os.environ.setdefault('OMP_NUM_THREADS','1')
import numpy as np
import nuclear_shell_term as nst
from scipy.special import eval_genlaguerre, erf
from scipy.optimize import brentq
W=json.load(open(Path(__file__).resolve().parents[2]/'mass-table-comprehensive.witness.json'))
ROW={(r['Z'],r['N']):r for r in W['data']['rows'] if r['B_shell_MeV']}
MP=938.272089; Q0=float(W['q0Value'])
def bpre(Z,N): r=ROW[(Z,N)]; return float(r['B_pred_MeV'])-float(r['B_shell_MeV'])
def bsh(Z,N): return float(ROW[(Z,N)]['B_shell_MeV'])

class S(nst.ShellTerm):
    def __init__(s,order=2,gamma=1.2,lmax=16,nst_=40,box=8.0,ls=True):
        super().__init__(MP,Q0); s.order=order; s.gam=gamma; s.lmax=lmax; s.nstates=nst_; s.box=box
        if not ls: s.c_ls=0.0
        # polynomial coefficients of L_p^{1/2}(u^2) in u^2
        c=[(-1)**j*math.gamma(order+1.5)/(math.gamma(order-j+1)*math.gamma(j+1.5)*math.factorial(j)) for j in range(order+1)]
        s.co=c
    def _grid(s,A,k=1):
        R=nst.LAM*A**(1/3); Rb=R+s.box*nst.LAM; n=int(Rb*nst.NGRID_PER_FM*k); h=Rb/(n+1)
        return R,h,h*np.arange(1,n+1)
    def _levels(s,A,depth,k=1):
        a,b=nst.LMAX,nst.NSTATES; nst.LMAX,nst.NSTATES=s.lmax,s.nstates
        try: return super()._levels(A,depth,k)
        finally: nst.LMAX,nst.NSTATES=a,b
    def _cum0(s,t): return s._cum(t)[0]
    def _cum(s,t):
        t=np.clip(np.asarray(t,float),-40,40); e=np.exp(-t*t); sq=math.sqrt(math.pi)
        I=[sq/2*(1+erf(t)),-e/2]
        for k in range(2,2*s.order+2): I.append((k-1)/2*I[k-2]-t**(k-1)*e/2)
        return sum(s.co[j]*I[2*j] for j in range(s.order+1))/sq, sum(s.co[j]*I[2*j+1] for j in range(s.order+1))/sq
    def db(s,Z,N,bp,k=1):
        A=Z+N; depth=s.e_fermi+bp/A
        key=(A,k)
        if key not in s._free: s._free[key]=s._levels(A,None,k)
        lv,l0=s._levels(A,depth,k),s._free[key]; g=s.gam*s.hbar_omega(A)
        return -(s._kruppa(lv,l0,Z,g)+s._kruppa(lv,l0,N,g))

if __name__=='__main__':
    nuc=[(8,8),(20,20),(20,28),(40,50),(50,82),(82,126),(60,90)]
    def line(name,**kw):
        s=S(**kw); print(f'{name:28s}',' '.join(f'{s.db(Z,N,bpre(Z,N)):8.3f}' for Z,N in nuc),flush=True)
    print(nuc); print('witness'.ljust(28),' '.join(f'{bsh(*n):8.3f}' for n in nuc))
    line('prod k=1')
    for L in (12,20,24,30): line(f'LMAX {L}',lmax=L)
    for b in (6,10,12,16): line(f'box {b}',box=b)
    line('LMAX24 box16',lmax=24,box=16.0)
    line('LMAX30 box16',lmax=30,box=16.0)
    for p in (1,2,3,4,5):
        for g in (1.0,1.2,1.5,1.8): line(f'order {2*p} width {g}',order=p,gamma=g)
    print('--- no l.s')
    line('prod',ls=False); line('LMAX24 box16',ls=False,lmax=24,box=16.0,nst_=60)
    for p in (1,2,3,4,5):
        for g in (1.0,1.2,1.5,1.8): line(f'order {2*p} width {g}',order=p,gamma=g,ls=False)
