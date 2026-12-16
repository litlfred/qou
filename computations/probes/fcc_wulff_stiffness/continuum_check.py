import numpy as np
D6=np.array([[1,1,0],[1,-1,0],[1,0,1],[1,0,-1],[0,1,1],[0,1,-1]],float)/np.sqrt(2)
def frame(u):
    u=np.asarray(u,float);u/=np.linalg.norm(u)
    a=np.array([1.,0,0]) if abs(u[0])<.9 else np.array([0,1.,0])
    p=a-u*(a@u);p/=np.linalg.norm(p);q=np.cross(u,p);return u,p,q
def F(alpha,u,shape,N=3000,M=6000):
    u,p,q=frame(u)
    th=(np.arange(N)+.5)*np.pi/N; ph=(np.arange(M)+.5)*2*np.pi/M
    c=np.cos(th);s=np.sin(th)
    if shape=='leg':
        a0=-alpha**2/5; r=1+a0+alpha*(3*c*c-1)/2; rt=alpha*(-3*c*s)
        # position x = r(th) e_r ; axisymmetric; N vector magnitude with r_th, r_ph
        # normal (unnormalised, times dA): N = r^2 s e_r - r r_th s e_th  (standard)
        Ner=r*r*s; Neth=-r*rt*s
    else: # spheroid a=t^2, b=1/t with a=1+alpha (x=log t = alpha/2) using exact ellipsoid
        t=np.exp(alpha/2); A=t*t; B=1/t
        # param x = (B s cos, B s sin, A c): N = r_th x r_ph
        Ner=None
    tot=0.0
    cp=np.cos(ph);sp=np.sin(ph)
    for i0 in range(0,N,200):
        sl=slice(i0,i0+200)
        cc=c[sl,None];ss=s[sl,None]
        er=cc*u+ss*(cp[None,:,None]*p+sp[None,:,None]*q) if False else None
        e_r=cc[...,None]*u+ss[...,None]*(cp[None,:,None]*p+sp[None,:,None]*q)
        e_th=-ss[...,None]*u+cc[...,None]*(cp[None,:,None]*p+sp[None,:,None]*q)
        if shape=='leg':
            Nv=Ner[sl,None,None]*e_r+Neth[sl,None,None]*e_th
        else:
            rho=(cp[None,:,None]*p+sp[None,:,None]*q)
            # x = B s rho + A c u ; x_th = B c rho - A s u ; x_ph = B s rho_ph ; rho_ph = (-sp p + cp q)
            rph=(-sp[None,:,None]*p+cp[None,:,None]*q)
            xt=B*cc[...,None]*rho-A*ss[...,None]*u; xp=B*ss[...,None]*rph
            Nv=np.cross(xt,xp)
        tot+=np.abs(Nv@D6.T).sum()
    return tot*(np.pi/N)*(2*np.pi/M)
axes={'100':(0,0,1),'110':(1,1,0),'111':(1,1,1)}
pred={'leg':{'100':167/160,'110':473/640,'111':51/80},'sph':{'100':.875,'110':.78125,'111':.75}}
if __name__=="__main__":
     for shape in ('leg','sph'):
      for k,u in axes.items():
        F0=F(0,u,shape); ks=[]
        for h in (0.04,0.02):
            ks.append((F(h,u,shape)+F(-h,u,shape)-2*F0)/(h*h*F0))
        kr=(4*ks[1]-ks[0])/3
        print(shape,k,'F0/(6pi)=%.6f'%(F0/(6*np.pi)),'k(.04)=%.5f k(.02)=%.5f rich=%.5f pred=%.5f diff=%.1e'%(ks[0],ks[1],kr,pred[shape][k],kr-pred[shape][k]),flush=True)
