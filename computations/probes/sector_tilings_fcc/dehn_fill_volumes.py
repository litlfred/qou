import warnings;warnings.filterwarnings('ignore')
import snappy, itertools
from mpmath import *
mp.dps=20
vt=snappy.Manifold('4_1').volume()/2
def axis(w,n=3): return list(w)+list(range(n,0,-1))+list(range(1,n+1))
L=snappy.Link(braid_closure=axis([1,-2])); M=L.exterior()
V=[1,-2]
vol={1:0}
for n in range(2,8): vol[n]=float(snappy.Link(braid_closure=V*n).exterior().volume())/n
for cusp in (0,1):
  r=[]
  for n in range(1,8):
    N=M.copy(); N.dehn_fill((n,0),cusp); r.append((n,round(float(N.volume()),8),N.solution_type()[:12]))
  print('cusp',cusp,r)
print('V^n/n',vol,'limit 4vt',4*vt)
# regular hyperbolic cells of side l, c=cosh l: check dihedral formulas by Gram/coordinates
def dih(verts,e,a,b):
    J=lambda x,y:-x[0]*y[0]+x[1]*y[1]+x[2]*y[2]+x[3]*y[3]
    p,q=verts[e[0]],verts[e[1]]
    def proj(x):
        G=matrix([[J(p,p),J(p,q)],[J(q,p),J(q,q)]]);s=lu_solve(G,matrix([J(x,p),J(x,q)]));return [x[i]-s[0]*p[i]-s[1]*q[i] for i in range(4)]
    A,B=proj(verts[a]),proj(verts[b]);return J(A,B)/sqrt(J(A,A)*J(B,B))
for t in (mpf('.3'),1,3):
    s,C=sinh(t),cosh(t)
    T=[[C]+[s*x/sqrt(3) for x in v] for v in [(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]]
    O=[[C]+[s*x for x in v] for v in [(1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)]]
    ch=lambda x,y:x[0]*y[0]-x[1]*y[1]-x[2]*y[2]-x[3]*y[3]
    ct,co=ch(T[0],T[1]),ch(O[0],O[2])
    a,b=dih(T,(0,1),2,3),dih(O,(0,2),4,5)
    print('t',t,nstr(a-ct/(1+2*ct),5),nstr(b+1/(1+2*co),5))
for c in [1,1.0055,2,10,1e6]:
    g=360-2*degrees(acos(mpf(c)/(1+2*c))+acos(-1/(1+2*mpf(c))));print('c',c,'gap at a contact',nstr(g,8))
