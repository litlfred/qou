"""S, PN: put the derived terms in the arm and score them. Diagnosis only: nothing is wired.
Input: the per-nucleus terms written by dump_arm_terms.py."""
import sys
import json,numpy as np
from levels import *
d=json.load(open(sys.argv[1]));med=lambda x:float(np.median(np.abs(x)))
T={(r[0],r[1]):np.array(r[2:]) for r in d['terms']};B={(z,n):(e,p) for z,n,e,p in d['b']}
K=[k for k in B if k in T];X=np.array([T[k] for k in K]);R=np.array([B[k][0]-B[k][1] for k in K]);E0=np.array([B[k][0] for k in K]);P=E0-R
Z=np.array([k[0] for k in K]);N=np.array([k[1] for k in K]);A=(Z+N)*1.;hw=43.2266*A**(-1/3)
s=S(1.2);sph,th,db=X[:,8],X[:,9],X[:,10];ex=np.exp(-th);hand=X[:,3]
L1=(s[Z]+s[N])*hw; new=np.maximum(L1,L1*ex+db); newd=L1*ex+db
# valence quadrupole quanta q(M), Lambda(M)
def qlam():
    st=[]
    # subshells in order; within the open band (between closures) fill m-doublets most prolate first
    cl=[0,2,8,20,28,50,82,126,184];M=np.r_[0,np.cumsum(G)].tolist()
    q=[0.];lam=[0.]
    for a,b in zip(cl,cl[1:]):
        i,j=M.index(a),M.index(b);dbl=[]
        for x in L[i:j]:
            NN,j2=x[2],x[4];ll=x[3]
            for m2 in range(1,j2+1,2):
                qq=(NN+1.5)*(j2*(j2+2)-3*m2*m2)/(2*j2*(j2+2))  # 2nz-nx-ny
                dbl.append((qq*1.0,NN+1.5))
        dbl.sort(key=lambda t:-t[0])
        for qq,ln in dbl: q+= [q[-1]+qq,q[-1]+2*qq];lam+=[lam[-1]+ln,lam[-1]+2*ln]
    return np.array(q),np.array(lam)
q,lam=qlam()
print('q at closures',[round(q[m],2) for m in(8,20,28,50,82,126)],'q max',q.max().round(1))
pn=q[Z]*q[N]/(2*(lam[Z]+lam[N]))*hw
print('pn MeV: med %.2f max %.2f min %.2f'%(np.median(pn),pn.max(),pn.min()))
D=np.abs(N-Z);Sm=np.c_[A,A**(2/3),D**2/A,D**2/A**(4/3),Z*(Z-1)/A**(1/3),A*0+1,D/A,A**(1/3)]
idx={k:i for i,k in enumerate(K)}
qa=[(idx[(z,n)],idx[(z-2,n-2)],x) for z,n,x,_ in d['qa'] if (z,n) in idx and (z-2,n-2) in idx]
qb=[(idx[(r[0],r[1])],idx[(r[0]+1,r[1]-1)],r[2]) for r in d['qb'] if (r[0],r[1]) in idx and (r[0]+1,r[1]-1) in idx]
def rep(t,f):
    out=[]
    for ref in(0,1):
        r=R-f
        if ref: r=r-Sm@np.linalg.lstsq(Sm,r,rcond=None)[0]
        b=np.array([(r[i]-r[j])/x for i,j,x in qb])
        da=(B[(2,2)][0]-B[(2,2)][1])
        if not ref: a=np.array([(r[j]-r[i]+da)/x for i,j,x in qa])
        else: a=np.array([(r[j]-r[i])/x for i,j,x in qa])
        ak=np.array([(r[j]-r[i]+(0 if ref else da)) for i,j,x in qa]);bk=np.array([(r[i]-r[j]) for i,j,x in qb])
        out.append('rms %6.2f B%% %.3f Qa%% %5.1f (rms %.2f) Qb%% %5.1f (rms %.2f)'%(np.sqrt((r**2).mean()),med(r/E0)*100,med(a)*100,np.sqrt((ak**2).mean()),med(b)*100,np.sqrt((bk**2).mean())))
    print(t.ljust(34),out[0]);print(' '*24+'refitted  ',out[1])
rep('hand (production)',0*A)
rep('no shell+def term',-hand)
rep('hand shell, no deformation',sph-hand)
rep('L1 with deformation rule',new-hand)
rep('L1, no deformation',L1-hand)
rep('L1 damped only',newd-hand)
rep('hand + pn',pn);rep('L1 + pn',new-hand+pn)
rep('L1 spherical + pn (no beta rule)',L1-hand+pn)
