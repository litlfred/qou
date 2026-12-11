import pickle
from fractions import Fraction as Fr
idx,Fv,inst,rows,verts,Gm,basis=pickle.load(open('full.pkl','rb'))
Z=(Fr(0),Fr(0))
def mul(x,y): return (x[0]*y[0]+3*x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def add(x,y): return (x[0]+y[0],x[1]+y[1])
def neg(x): return (-x[0],-x[1])
def inv(x):
    n=x[0]*x[0]-3*x[1]*x[1]; return (x[0]/n,-x[1]/n)
def isz(x): return x[0]==0 and x[1]==0
M=[list(r) for r in Gm]; R=0; piv=[]
for c in range(len(verts)):
    p=next((i for i in range(R,len(M)) if not isz(M[i][c])),None)
    if p is None: continue
    M[R],M[p]=M[p],M[R]; ic=inv(M[R][c]); M[R]=[mul(x,ic) for x in M[R]]
    for i in range(len(M)):
        if i!=R and not isz(M[i][c]):
            f=M[i][c]; M[i]=[add(x,neg(mul(f,y))) for x,y in zip(M[i],M[R])]
    piv.append(c); R+=1
print("rank G",R,"N - rankL",len(idx)-len(basis))
sz=[len(bp) for br,bp in basis.values()]
print("provenance sizes max",max(sz),"mean",sum(sz)/len(sz))
