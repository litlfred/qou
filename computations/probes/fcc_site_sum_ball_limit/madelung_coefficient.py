import numpy as np, math
L=40
r=np.arange(-L,L+1)
X,Y,Z=np.meshgrid(r,r,r,indexing='ij')
P=np.stack([X.ravel(),Y.ravel(),Z.ravel()],1)
P=P[(P.sum(1)%2)==0]
P=P[np.lexsort((P[:,2],P[:,1],P[:,0],(P**2).sum(1)))].astype(np.float64)
M=0.895873; a=(3*2/(4*math.pi))**(1/3)
for A in [1000,4000,16000,64000]:
    Q=P[:A]; s=0.0
    for i in range(0,A,1000):
        D=np.sqrt(((Q[i:i+1000,None,:]-Q[None,:,:])**2).sum(-1)); D[D==0]=np.inf; s+=(1/D).sum()
    s/=2; rho=a*A**(1/3); S0=0.6*A*A/rho
    print(A, (s-S0)/A, -M/a, flush=True)
