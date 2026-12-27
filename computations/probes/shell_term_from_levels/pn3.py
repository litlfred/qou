"""PN3: the same with the mixing of l and l +- 2 inside a major shell."""
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from pn2 import *
def blocks():
    for NN in range(10):
        for m2 in range(1,2*NN+2,2):
            b=[(l,La,sg) for l in range(NN%2,NN+1,2) for sg in(1,-1) for La in[(m2-sg)//2] if abs(La)<=l]
            n=len(b);H=np.zeros((n,n));Q=np.zeros((n,n))
            for i,(l,La,sg) in enumerate(b):
                H[i,i]=NN-(DT*(2*l*(l+1)-NN*(NN+3))+2*CK*La*sg)/2
                Q[i,i]=(NN+1.5)*(3*(2*l*l+2*l-1-2*La*La)/((2*l-1)*(2*l+3))-1)
                for k,(l2,La2,sg2) in enumerate(b):
                    if l2==l and sg==-1 and sg2==1 and La2==La-1: H[i,k]=H[k,i]=-CK*np.sqrt((l+La)*(l-La+1))
                    if l2==l+2 and sg2==sg:
                        c=np.sqrt(((l+1)**2-La**2)*((l+2)**2-La**2)/((2*l+1)*(2*l+3)**2*(2*l+5)))
                        Q[i,k]=Q[k,i]=3*c*np.sqrt((NN-l)*(NN+l+3))
            yield NN,H,Q
BL=list(blocks())
ev=np.sort(np.concatenate([np.linalg.eigvalsh(Q) for NN,H,Q in BL if NN==5]));want=np.sort([3*nz-5 for nz in range(6) for _ in range(6-nz)])
print('q eigenvalues ok',np.abs(ev-want).max()<1e-9,'levels ok',np.abs(np.sort(np.concatenate([np.linalg.eigvalsh(H) for _,H,_ in BL]))[:90]-np.repeat(E,G//2)[:90]).max()<1e-9)
grid=np.linspace(-.35,.45,161);tabs=[]
for dl in grid:
    r=[]
    for NN,H,Q in BL:
        w,v=np.linalg.eigh(H-dl*Q);qv=((Q@v)*v).sum(0);r+=[(a,a+dl*b,b,NN+1.5) for a,b in zip(w,qv)]
    r=np.array(r);t=np.repeat(r[np.argsort(r[:,0],kind='stable')][:100,1:],2,axis=0);tabs.append(np.vstack([np.zeros(3),np.cumsum(t,0)]))
def vol(q,la): return la-3*(np.maximum((la+q)*(la-q/2)**2,0)/27)**(1/3)
def gain(mode):
    best=np.full(len(K),-1e9);arg=np.zeros(len(K))
    for i in range(len(tabs)):
        p,n=tabs[i][Z],tabs[i][N];c=-(p[:,0]+n[:,0]-e0[Z]-e0[N]);q=p[:,1]+n[:,1];la=p[:,2]+n[:,2]
        if mode=='full': v=c+vol(q,la)
        else: v=c+vol(q,la)-p[:,1]*n[:,1]/(2*la)
        u=v>best;best[u]=v[u];arg[u]=q[u]/la[u]
    return best*hw,arg
if __name__=='__main__':
    g1,a1=gain('full');g0,_=gain('no')
    print('gain med/max %.2f %.2f; uncoupled %.2f %.2f; prolate %.2f; q/L max %.2f'%(np.median(g1),g1.max(),np.median(g0),g0.max(),(a1>.02).mean(),a1.max()))
    for k in((82,126),(68,98),(92,146),(50,70)): print(k,round(g1[idx[k]],2),round(L1[idx[k]],2),round(a1[idx[k]],2))
    rep('L1 with beta rule',new-hand);rep('PN3 mixed',L1+g1-hand);rep('PN3 uncoupled',L1+g0-hand);rep('hand shell + PN3',sph+g1-hand)
    f=L1+g1-hand;r=R-f;r=r-Sm@np.linalg.lstsq(Sm,r,rcond=None)[0]
    for lo,hi in((16,60),(60,120),(120,160),(160,200),(200,300)):
        m=(A>=lo)&(A<hi);print(lo,hi,'refitted rms %.2f mean %.2f'%(np.sqrt((r[m]**2).mean()),r[m].mean()))
    # what the free one-body functions still find
    def free(f,t):
        r=R-f;Z1=np.eye(121)[np.minimum(Z,120)];N1=np.eye(181)[np.minimum(N,180)];X=np.c_[Sm,Z1,N1];r=r-X@np.linalg.lstsq(X,r,rcond=None)[0];print(t,'after free f(Z)+g(N): rms %.2f'%np.sqrt((r**2).mean()))
    free(0*A,'hand');free(f,'PN3')
    # robustness: smoothing width, and a field grid twice as coarse
    for gam in(1.0,1.5):
        s2=S(gam);rep('PN3, smoothing width %.1f'%gam,(s2[Z]+s2[N])*hw+g1-hand)
    tabs[:]=tabs[::2];g2,_=gain('full');rep('PN3, half the grid',L1+g2-hand)
