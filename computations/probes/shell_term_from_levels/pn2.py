"""L4, PN2: corrected band law, and the oscillator deformation without level mixing."""
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from score import *
# L4
cl=[2,8,20,28,50,82,126,184];M=np.r_[0,np.cumsum(G)].tolist()
gp={m:E[M.index(m)]-E[M.index(m)-1] for m in cl}
for i in range(1,7):
    a,m,b=cl[i-1:i+2]; dep=s[m]-(s[(a+m)//2]+s[(m+b)//2])/2
    ga=((gp[a]+gp[m])/2*(m-a)+(gp[m]+gp[b])/2*(b-m))/2/8
    print('L4',m,'depth %.3f'%dep,'law %.3f'%ga,'ratio %.2f'%(dep/ga))
# m-doublets
D2=[]
for x in L:
    j2=x[4]
    for m2 in range(1,j2+1,2): D2.append((x[0],(x[2]+1.5)*(j2*(j2+2)-3*m2*m2)/(2*j2*(j2+2)),x[2]+1.5))
D2=np.array(D2);grid=np.linspace(-.6,.6,241);nm=200
tabs=[]
for dl in grid:
    o=np.argsort(D2[:,0]-dl*D2[:,1],kind='stable')[:nm]
    t=np.repeat(D2[o],2,axis=0);tabs.append(np.vstack([np.zeros(3),np.cumsum(t,0)]))
tabs=np.array(tabs);e0=np.r_[0,np.cumsum(np.repeat(E,G))]
def gain(cross):
    best=np.full(len(K),-1e9);arg=np.zeros(len(K))
    for i in range(len(grid)):
        p,n=tabs[i][Z],tabs[i][N]
        c=-(p[:,0]+n[:,0]-e0[Z]-e0[N]); qq=(p[:,1]+n[:,1])**2 if cross else p[:,1]**2+n[:,1]**2
        v=c+qq/(4*(p[:,2]+n[:,2])); u=v>best;best[u]=v[u];arg[u]=grid[i]
    return best*hw,arg
g1,a1=gain(True);g0,a0=gain(False)
print('gain MeV med/max %.2f %.2f; no cross %.2f %.2f; prolate frac %.2f'%(np.median(g1),g1.max(),np.median(g0),g0.max(),(a1>0).mean()))
for k in((82,126),(68,98),(92,146),(50,70)): print(k,round(g1[idx[k]],2),round(L1[idx[k]],2))
rep('L1 with beta rule',new-hand);rep('PN2 oscillator deformation',L1+g1-hand);rep('PN2 without q_p q_n',L1+g0-hand)
