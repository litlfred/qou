import sys, itertools, mpmath as mp
sys.path.insert(0,'../mtower/m3_fusion')
from fusion_engine import Fusion  # PR 11620
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
E=Fusion(mp.mpf('1.3'))
qi=E.qi; qf=E.qfac
def d2(a,b,c): return E.delta(a,b,c)**2
def Fiso(j1,j2,j3,j,j12,j23):
    ph=(-1)**((j1+j2+j3+j)//2)
    D=E.delta
    return ph*qi(j23+1)*d2(j2,j3,j23)*d2(j1,j23,j)*E.sixj(j1,j2,j12,j3,j,j23)/(D(j1,j2,j12)*D(j1,j,j23)*D(j,j3,j12)*D(j2,j3,j23))
mx=0;n=0
for t in itertools.product(range(0,5,2),repeat=6):
    j1,j2,j3,j,a,b=t
    if not(E.tri(j1,j2,a) and E.tri(a,j3,j) and E.tri(j2,j3,b) and E.tri(j1,b,j)): continue
    g=lambda x,y,z: 1/(E.delta(x,y,z)*mp.sqrt(qi(z+1)))
    pred=E.F(*t)*g(j1,j2,a)*g(a,j3,j)/(g(j2,j3,b)*g(j1,b,j))
    if abs(pred-Fiso(*t))>1e-9 and n<8: print(t, pred, Fiso(*t), E.F(*t))
    mx=max(mx,abs(pred-Fiso(*t)));n+=1
print(n,mx)
