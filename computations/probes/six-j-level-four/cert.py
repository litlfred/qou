import pickle, sympy as sp
idx,Fv,inst,rows,verts,G=pickle.load(open('rig.pkl','rb'))
N=len(idx); Lm=sp.Matrix(rows)
# choose independent columns C of G and rows P with G[P,C] invertible
_,piv=G.rref(); C=list(piv)
GC=G[:,C]; _,pivr=GC.T.rref(); P=list(pivr)
GPC=GC.extract(P,list(range(len(C))))
Rm=sp.zeros(len(verts),N)
inv=GPC.inv()
for ii,c in enumerate(C):
    for jj,p in enumerate(P): Rm[c,p]=inv[ii,jj]
Tgt=sp.eye(N)-G*Rm
# choose independent rows of L
_,pr=Lm.T.rref(); S=list(pr); LS=Lm.extract(S,list(range(N)))
# solve M*LS = Tgt  ->  LS^T M^T = Tgt^T ; LS has full row rank 41
M=sp.zeros(N,len(S))
A=LS.T
for i in range(N):
    sol,params=A.gauss_jordan_solve(Tgt[i,:].T)
    sol=sol.subs({p:0 for p in params})
    M[i,:]=sol.T
assert (M*LS-Tgt).is_zero_matrix
print("C",C,"P",P,"S",len(S))
pickle.dump((C,P,Rm,S,M),open('cert.pkl','wb'))
