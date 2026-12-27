"""L1-L3: shell binding from the model's own levels, no closure list."""
import math
import numpy as np
CK,DT=0.0671074,0.0223161
HAND={28:6,50:10,82:15,126:21,184:28}
def lev(N,l,al): return N-(DT*(2*l*(l+1)-N*(N+3))+(2*l*CK if al else -2*(l+1)*CK))/2
L=[]
for N in range(17):
    for l in range(N%2,N+1,2):
        L.append((lev(N,l,1),2*l+2,N,l,2*l+1))
        if l: L.append((lev(N,l,0),2*l,N,l,2*l-1))
L.sort()
E=np.array([x[0] for x in L]);G=np.array([x[1] for x in L])
def smooth(gam):
    grid=np.linspace(-6,14,20001); h=grid[1]-grid[0]
    x=(grid[:,None]-E[None,:])/gam; y=x*x
    # curvature order 6: Laguerre L_3^{1/2}(y)
    P=35/16-35/8*y+7/4*y*y-y**3/6
    g=(np.exp(-y)*P*G).sum(1)/(gam*math.sqrt(math.pi))
    n=np.cumsum(g)*h-g*h/2; u=np.cumsum(g*grid)*h-g*grid*h/2
    return grid,n,u
def S(gam):
    g,n,u=smooth(gam); k=np.argmax(n>240)
    Us=np.interp(np.arange(0,221),n[:k],u[:k])
    s=np.repeat(E,G)[:220]; return -(np.r_[0,np.cumsum(s)]-Us)
if __name__=='__main__':
    T={g:S(g) for g in(1.0,1.2,1.35,1.5)}
    M=np.r_[0,np.cumsum(G)]
    print('Smax by width',[(g,[round(T[g][m],2) for m in(8,20,28,50,82,126,184)]) for g in T])
    s=T[1.2]
    mx=[m for m in range(1,219) if s[m]>s[m-1] and s[m]>=s[m+1] and s[m]>0]; print('peaks',[(m,round(s[m],2)) for m in mx])
    cl=[2,8,20,28,50,82,126,184]
    for i,m in enumerate(cl[1:-1],1):
        j=list(M).index(m); gap=E[j]-E[j-1]; om=(cl[i+1]-cl[i-1])/2
        print(m,'gap %.4f'%gap,'band law %.3f'%(om*gap/12),'L1 %.3f'%s[m],'hand table in the same unit at A = 2.4 M: %.3f'%(HAND.get(m,1)*.4537/(43.2266*(2.4*m)**(-1/3))))
    for a,b in zip(cl[2:-1],cl[3:]):
        m=np.arange(a,b+1);f=(m-a)/(b-a);B2=1-6*f*(1-f);B3=f*(1-f)*(1-2*f)
        X=np.c_[1-f,f]*B2[:,None];X=np.c_[X,B3];c,*_=np.linalg.lstsq(X,s[m],rcond=None)
        print(a,b,'amps %.2f %.2f skew/amp %.2f'%(c[0],c[1],-c[2]/((c[0]+c[1])/2)),'mean over band %.3f'%s[m].mean(),'capacity r',(b-a))
