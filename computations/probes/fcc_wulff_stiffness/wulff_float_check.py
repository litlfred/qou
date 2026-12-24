import numpy as np, itertools
G=np.array([[1,1,0],[1,-1,0],[1,0,1],[1,0,-1],[0,1,1],[0,1,-1]],float)/np.sqrt(2)
def F(x,u):
    u=np.asarray(u,float);u/=np.linalg.norm(u)
    Tinv=np.exp(x)*np.eye(3)+(np.exp(-2*x)-np.exp(x))*np.outer(u,u)  # T = t^2 on u, 1/t perp; Tinv
    s=0.
    for d in G:
        y=Tinv@d
        for i,j in itertools.combinations(range(6),2):
            s+=abs(np.linalg.det(np.array([G[i],G[j],y])))
    return 4*s
for k,u in {'100':(0,0,1),'110':(1,1,0),'111':(1,1,1)}.items():
    F0=F(0,u)
    for a in (1e-3,1e-4):
        x=a/2
        fp,fm=F(x,u),F(-x,u)
        print(k,'alpha=%g  slope+ %.5f slope- %.5f  (per alpha, /F0)   curv %.4f'%(a,(fp-F0)/a/F0,(fm-F0)/a/F0,(fp+fm-2*F0)/a/a/F0))
