import sensitivity,hbar_expansion,numpy as np,nuclear_shell_term as nst
sh=sensitivity.S(ls=False,lmax=70,nst_=110,box=5.); A=40; dep=sh.e_fermi+sensitivity.bpre(20,20)/A
Z={}
for k in (2,3):
    e,d=sh._levels(A,dep,k); e0,d0=sh._levels(A,None,k); Z[k]=lambda b,e=e,d=d,e0=e0,d0=d0:np.dot(d,np.exp(-b*e))-np.dot(d0,np.exp(-b*e0))
w=hbar_expansion.WKwell(sh,A,dep,0.); t=w.t
def seg(a,b,n=200): x,y=np.polynomial.legendre.leggauss(n); return (b-a)/2*x+(a+b)/2,(b-a)/2*y
r,g=map(np.concatenate,zip(seg(1e-6,w.R),seg(w.R,w.R+12)))
V=w.V(r);V1,lp=w.d(r)
print('max e',sh._levels(A,dep,2)[0].max())
for b in (.01,.015,.02,.03,.04,.06,.1):
    f=4*np.pi*r*r*g*w.pref*b**-1.5; E=np.exp(-b*V)
    z0=np.sum(f*(E-1)); z2=np.sum(-f*E*b*b*t*lp/12); z4=np.sum(f*E*b**4*t*t/1440*(12*lp**2-8*b*V1**2*lp+b*b*V1**4))
    ex=(9*Z[3](b)-4*Z[2](b))/5
    print('ratio left2/z4 %.3f'%((ex-z0-z2)/z4),b,'exact',round(ex,4),'h0 err',round(ex-z0,4),'z2',round(z2,4),'| left after h2',round(ex-z0-z2,5),'z4',round(z4,5),'| left after h4',round(ex-z0-z2-z4,5))
