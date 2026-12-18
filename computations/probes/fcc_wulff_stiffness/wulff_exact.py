from fractions import Fraction as Fr
import itertools
G=[(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,1),(0,1,-1)]
def det(a,b,c): return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])
def sgn(x): return (x>0)-(x<0)
for name,u in {'100':(0,0,1),'110':(1,1,0),'111':(1,1,1)}.items():
    n2=sum(x*x for x in u)
    M=lambda v:tuple(n2*v[k]-3*u[k]*sum(u[m]*v[m] for m in range(3)) for k in range(3))
    F0=0;S=0;zeros=0
    for d in G:
        for i,j in itertools.combinations(range(6),2):
            d0=det(G[i],G[j],d); d1=det(G[i],G[j],M(d))
            F0+=abs(d0)
            if d0==0: S+=abs(d1); zeros+=1
            else: S+=sgn(d0)*d1
    print(name,'F0',F0,'S',S,'zero triples',zeros,'slope per alpha',Fr(S,2*n2*F0))
