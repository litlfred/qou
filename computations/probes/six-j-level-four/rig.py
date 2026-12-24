import pickle, itertools, sympy as sp
k,L,Fs=pickle.load(open('F4.pkl','rb'))
I=[(a//2,) for a in L]
idx=sorted(tuple(x//2 for x in t) for t in Fs)          # 49 admissible tuples (Fin 3 coords)
Fv={tuple(x//2 for x in t):sp.Rational(v) for t,v in Fs.items()}
pos={t:i for i,t in enumerate(idx)}
N=len(idx)
def F(*t): return Fv.get(t,0)
R3=range(3)
rows=[];inst=[]
for a,b,c,d,e,f,g,kk,l in itertools.product(R3,repeat=9):
    row=[sp.Integer(0)]*N
    def add(t,coef):
        if t in pos and coef!=0: row[pos[t]]+=coef
    # lhs = F(f,c,d,e,g,l)F(a,b,l,e,f,k)
    A=(f,c,d,e,g,l);B=(a,b,l,e,f,kk)
    add(A,F(*B)); add(B,F(*A))
    for h in R3:
        X=(a,b,c,g,f,h);Y=(a,h,d,e,g,kk);Z=(b,c,d,kk,h,l)
        add(X,-F(*Y)*F(*Z)); add(Y,-F(*X)*F(*Z)); add(Z,-F(*X)*F(*Y))
    if any(r!=0 for r in row): rows.append(row);inst.append((a,b,c,d,e,f,g,kk,l))
Lm=sp.Matrix(rows)
print("rows",Lm.shape, "rank", Lm.rank())
# gauge: vertices (x,y,z) admissible triple: x⊗y -> z. dF(j1,j2,j3,j,j12,j23) = F*(v(j1,j2,j12)+v(j12,j3,j)-v(j2,j3,j23)-v(j1,j23,j))
def tri(a,b,c):
    a,b,c=2*a,2*b,2*c
    return (a+b+c)%2==0 and abs(a-b)<=c<=a+b and a+b+c<=2*k
verts=[(x,y,z) for x in R3 for y in R3 for z in R3 if tri(x,y,z)]
vp={v:i for i,v in enumerate(verts)}
G=sp.zeros(N,len(verts))
for t in idx:
    j1,j2,j3,j,j12,j23=t
    for v,s in (((j1,j2,j12),1),((j12,j3,j),1),((j2,j3,j23),-1),((j1,j23,j),-1)):
        G[pos[t],vp[v]]+=s*Fv[t]
print("verts",len(verts),"rank G",G.rank(), "LG=0:", (Lm*G).is_zero_matrix)
pickle.dump((idx,Fv,inst,rows,verts,G),open('rig.pkl','wb'))
