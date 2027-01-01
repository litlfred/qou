import math,sys
import numpy as np
from numpy.polynomial import chebyshev as C, legendre as L
from scipy.optimize import brentq
from scipy.special import gamma as G
import sensitivity, nuclear_shell_term as nst
X,Wt=L.leggauss(160)
class WKwell:
    """smooth count/energy of p^2/2m+V (+kappa l.s, free part subtracted), 2 spin states, no free parameter"""
    def __init__(s,sh,A,depth,kappa,order=4):
        s.a=nst.RANGE; s.R=nst.LAM*A**(1/3); s.t=sh.hb2m/2; s.k=kappa; s.order=order
        s.D=depth/sh.fold_shape(np.array([0.]),s.R,s.a)[0]; s.sh=sh
        s.pref=2*(4*math.pi*s.t)**-1.5
    def V(s,r): return -s.D*s.sh.fold_shape(r,s.R,s.a)
    def d(s,r):
        x=s.R/s.a; u=r/s.a
        ins=r<=s.R
        # f=1-A sinh u/u ; B e^-u/u
        Ac=(1+x)*np.exp(-x); Bc=.5*((x-1)*np.exp(x)+(x+1)*np.exp(-x))
        sh,ch=np.sinh(np.where(ins,u,0)),np.cosh(np.where(ins,u,0))
        f1=np.where(ins,-Ac*(ch/u-sh/u**2),-Bc*np.exp(-u)*(1/u+1/u**2))
        lap=np.where(ins,-Ac*sh/u,Bc*np.exp(-u)/u)  # f''+2f'/u
        V1=-s.D*f1/s.a; lp=-s.D*lap/s.a**2
        return V1,lp
    def prep(s,lc,hw=2.0,n=18):
        s.lc,s.hw=lc,hw
        nodes=np.cos(np.pi*(np.arange(n)+.5)/n); lam=lc+hw*nodes
        names=['one','n2','a4','b4','c4','L0','L2','L4']
        J={k:[] for k in names}; 
        for l in lam:
            rt=brentq(lambda r:float(s.V(np.array([r]))[0])-l,1e-6,s.R+40*s.a,xtol=1e-14)
            # r=rt-y^2, split at r=R if rt>R
            ys=[0,math.sqrt(rt)] if rt<=s.R else [0,math.sqrt(rt-s.R),math.sqrt(rt)]
            tot={k:0. for k in names}; tot['one32']=0
            for y0,y1 in zip(ys,ys[1:]):
                y=(y1-y0)/2*X+(y1+y0)/2; w=(y1-y0)/2*Wt*2*y; r=np.maximum(rt-y*y,1e-7)
                q=np.maximum(l-s.V(r),0); V1,lp=s.d(r); g=w*4*math.pi*r*r; V2=lp-2*V1/r
                h=np.where(q>0,q,1)**-.5*(q>0)
                f=dict(one=1,n2=-lp*s.t/12,a4=12*lp**2*s.t**2/1440,b4=-8*V1**2*lp*s.t**2/1440,c4=V1**4*s.t**2/1440,
                       L0=r*r/s.t,L2=-r*r*V2/12-r*V1/3,L4=2*r**4/s.t**2)
                for k in names: tot[k]+=float(np.sum(g*f[k]*h))
                # integer powers for positive nu computed directly
                for k,v in f.items():
                    for p in (.5,1.5,2.5,3.5): tot[(k,p)]=tot.get((k,p),0)+float(np.sum(g*v*q**p))
            for k in tot: J.setdefault(k,[]).append(tot[k])
        s.ch={k:C.chebfit(nodes,np.array(v),n-1) for k,v in J.items() if v}
    def J(s,k,nu,l):
        """inverse Laplace of beta^-nu int f e^{-beta V}"""
        x=(l-s.lc)/s.hw
        if nu==.5: return C.chebval(x,s.ch[k])/G(.5)
        if nu>.5: return C.chebval(x,s.ch[(k,nu-1)])/G(nu)
        m=int(round(.5-nu)); return C.chebval(x,C.chebder(s.ch[k],m))/s.hw**m/G(.5)
    def parts(s,l,e=0):
        """e=0: N ; e=1: integral of N. terms: (name, beta power of Z-bracket)"""
        P=s.pref; b=2.5+e; k2=s.k**2
        o={'h0':P*s.J('one',b,l),'h2':P*s.J('n2',b-2,l),
           'h4':P*(s.J('a4',b-4,l)+s.J('b4',b-5,l)+s.J('c4',b-6,l))}
        # kappa: beta^2 k^2/2 * L^2/4 ; L^2 -> r^2/(t beta) + beta*L2
        o['k2']=P*k2/8*s.J('L0',b-1,l); o['k2h2']=P*k2/8*s.J('L2',b-3,l)
        # k^3: -beta^3 k^3/6 * (-L^2/8)
        o['k3']=P*s.k**3/48*s.J('L0',b-2,l)
        o['k4']=P*k2**2/384*s.J('L4',b-2,l)
        return o
    def energy(s,n,lo=-25.,use=('h0','h2','h4','k2','k2h2','k3','k4')):
        f=lambda l:sum(v for k,v in s.parts(l).items() if k in use)-n
        l=brentq(f,s.lc-.98*s.hw,s.lc+.98*s.hw)
        return l, l*n-sum(v for k,v in s.parts(l,1).items() if k in use)
def sharp(lv,n):
    e,d=lv; S=0;left=n
    for ei,di in zip(e,d):
        t=min(di,left); S+=t*ei; left-=t
        if left==0: return S,ei
def dE(sh,Z,N,bp,use,verbose=False,ls=True,tot=True):
    A=Z+N; dep=sh.e_fermi+bp/A; lv=sh._levels(A,dep,1); k=sh.c_ls*sh.hbar_omega(A)
    R=[]
    for n in (Z,N):
        S,ef=sharp(lv,n); w=WKwell(sh,A,dep,k)
        ok=False
        # the h^4 count is singular where the turning point meets the corner r=R of the profile, and
        # has a spurious root there, so take the root nearest the sharp Fermi level
        for off in (0,-.5,.5,-1,1,-1.5,1.5,-2,2,-2.5,2.5,-3,3):
            lc=ef+off; hw=min(1.,-lc-.1)
            if hw<.2: continue
            w.prep(lc,hw,14)
            try: l,E=w.energy(n,use=use)
            except ValueError: continue
            R.append((S-E,l,w.parts(l),w.parts(l,1))); ok=True; break
        if not ok: return None
    return R
if __name__=='__main__':
    nuc=[(8,8),(20,20),(20,28),(40,50),(50,82),(82,126),(60,90)]
    for ls in (False,True):
        sh=sensitivity.S(ls=ls); print('l.s',ls)
        for name,use in (('h0',('h0',)),('h0+h2',('h0','h2')),('+h4',('h0','h2','h4')),('+k2',('h0','h2','h4','k2')),('+k2h2',('h0','h2','h4','k2','k2h2')),('all',('h0','h2','h4','k2','k2h2','k3','k4'))):
            if not ls and '+k' in name or (not ls and name=='all'): continue
            out=[]
            for Z,N in nuc:
                r=dE(sh,Z,N,sensitivity.bpre(Z,N),use); out.append(f'{-(r[0][0]+r[1][0]):8.3f}' if r else '    none')
            print(f'{name:8s}',' '.join(out))
        r=dE(sh,82,126,sensitivity.bpre(82,126),use)
        for x in (r or []): print('lambda %.3f'%x[1],{k:round(float(v),3) for k,v in x[2].items()},'int',{k:round(float(v),3) for k,v in x[3].items()})
