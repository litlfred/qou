exec(open("step2.py").read().split("cands=")[0])
import json
from math import lcm
st=json.load(open("stage2.json")); c=st["c"]; pV=st["pV"]
Y=[edgecoords(ch) for ch in c]
# injectivity certs
cols=Y+d1   # 32 generators (rows); solve sum coef*row = y
M=[[cols[r][e] for r in range(32)] for e in range(60)]
K=[];B=[];dens=[]
for n in range(120):
    g=D[n]; y=edgecoords(fundcycle(g))
    x=solve(M,y); assert x is not None
    K.append(x[:8]); B.append(x[8:]); dens+= [v.denominator for v in x]
N=1
for dd in dens: N=lcm(N,dd)
print("inj N",N, "max k", max(abs(v*N) for r in K for v in r), "max beta",max(abs(v*N) for r in B for v in r))
K=[[int(v*N) for v in r] for r in K]; B=[[int(v*N) for v in r] for r in B]
# check dart-level symmetric
ft=[fac[D[m]] for m in range(120)]; vt=[vtx[D[m]] for m in range(120)]
rA=[idx[mul(D[m],A)] for m in range(120)]
for n in range(120):
    def s(m):
        Cg=(1 if m==n else 0)+pV[vt[n]][m]-pV[vt[rA[n]]][m]
        return N*Cg-sum(K[n][i]*c[i][m] for i in range(8))-B[n][ft[m]]
    assert all(s(m)==s(rA[m]) for m in range(120))
# surjectivity cocycles
ker=nullspace(d1,60)
# solve for x in span(ker): Y x = e_m
KM=[[sum(Y[i][e]*ker[b][e] for e in range(60)) for b in range(len(ker))] for i in range(8)]
Z=[];dens=[]
for mm in range(8):
    a=solve(KM,[1 if i==mm else 0 for i in range(8)]); assert a is not None
    x=[sum(a[b]*ker[b][e] for b in range(len(ker))) for e in range(60)]
    Z.append(x); dens+=[v.denominator for v in x]
N2=1
for dd in dens: N2=lcm(N2,dd)
Zd=[]
for x in Z:
    z=[0]*120
    for e in range(60): z[idx[E[e][0]]]=int(x[e]*N2); z[idx[E[e][1]]]=-int(x[e]*N2)
    Zd.append(z)
print("surj N2",N2,"max z",max(abs(v) for z in Zd for v in z))
for i in range(8):
    print([sum(c[i][m]*Zd[k][m] for m in range(120)) for k in range(8)])
json.dump(dict(c=c,pV=pV,K=K,B=B,N=N,Z=Zd,N2=N2,ft=ft,vt=vt),open("stage3.json","w"))
