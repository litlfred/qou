import numpy as np, itertools, math
L=26
r=np.arange(-L,L+1)
X,Y,Z=np.meshgrid(r,r,r,indexing='ij')
P=np.stack([X.ravel(),Y.ravel(),Z.ravel()],1)
P=P[(P.sum(1)%2)==0]
key=np.lexsort((P[:,2],P[:,1],P[:,0],(P**2).sum(1)))
P=P[key].astype(float)
cfcc=1.5*(3/(4*math.pi*math.sqrt(2)))**(1/3)
def S(A):
    Q=P[:A]; s=0.0
    for i in range(0,A,2000):
        D=np.sqrt(((Q[i:i+2000,None,:]-Q[None,:,:])**2).sum(-1))
        D[D==0]=np.inf
        s+=(1/D).sum()
    return s/2
print("cfcc",cfcc)
for A in [40,208,500,1000,2000,4000,8000,16000,32000]:
    s=S(A)
    # c_E = (3/5) A(A-1) d/(lam sqrt2 A^{1/3} s), d/lam=3/2
    c=0.6*A*(A-1)*1.5/(math.sqrt(2)*A**(1/3)*s)
    print(A,c,(c/cfcc-1),(c/cfcc-1)*A**(1/3),(c/cfcc-1)*A**(2/3),flush=True)
