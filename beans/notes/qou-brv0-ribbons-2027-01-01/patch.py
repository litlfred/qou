import json,numpy as np
from collections import deque
from scipy.interpolate import LinearNDInterpolator
from scipy.ndimage import gaussian_filter
d=json.load(open('mesh.json'));P=np.array(d['p']).reshape(-1,3);N=np.array(d['n']).reshape(-1,3);T=np.array(d['i']).reshape(-1,3)
print(P.shape,P.min(0),P.max(0),np.linalg.norm(P,axis=1).max())
nb=[set() for _ in P]
for a,b,c in T: nb[a]|={b,c};nb[b]|={a,c};nb[c]|={a,b}
def region(v,cut=.45):
    n=N[v];n=n/np.linalg.norm(n);seen={v};q=deque([v]);rho=9
    D=P-P[v];lat=np.linalg.norm(D-np.outer(D@n,n),axis=1);ok=N@n>cut
    for_=[]
    while q:
        u=q.popleft()
        for w in nb[u]:
            if w in seen: continue
            if not ok[w]: rho=min(rho,lat[w]);continue
            if lat[w]<2.6: seen.add(w);q.append(w)
    front=(D@n>.3)&(lat<rho)&~np.isin(np.arange(len(P)),list(seen))
    return rho,int(front.sum()),seen
best=[]
for v in range(0,len(P),23):
    r,f,_=region(v);best.append((r-(.8 if f else 0),r,f,v))
best.sort(reverse=True);print(best[:8])
r,_,f,v=best[0];rho,_,seen=region(v);n=N[v]/np.linalg.norm(N[v]);e1=np.cross([0,1,0],n);e1/=np.linalg.norm(e1);e2=np.cross(n,e1)
S=np.array(sorted(seen));D=P[S]-P[v];I=LinearNDInterpolator(np.c_[D@e1,D@e2],D@n)
M=40;R=min(rho*.97,2.3);g=np.linspace(-R,R,M+1);X,Y=np.meshgrid(g,g,indexing='ij');H=I(X,Y);print('rho',rho,'nan in disc',int(np.isnan(H[X**2+Y**2<R*R]).sum()),'height range',np.nanmin(H[X**2+Y**2<R*R]),np.nanmax(H[X**2+Y**2<R*R]))
from scipy.interpolate import NearestNDInterpolator
J=NearestNDInterpolator(np.c_[D@e1,D@e2],D@n);H=np.where(np.isnan(H),J(X,Y),H);H=gaussian_filter(H,.8)
json.dump({'R':round(float(R),4),'M':M,'c':P[v].round(4).tolist(),'n':n.round(5).tolist(),'e1':e1.round(5).tolist(),'e2':e2.round(5).tolist(),'h':H.round(4).ravel().tolist()},open('patch.json','w'))
