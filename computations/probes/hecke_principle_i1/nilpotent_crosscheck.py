import sympy as sp, time
q=sp.Integer(2); h=q-1/q   # exact, one generic value first
X=sp.Matrix(4,4,lambda i,j: sp.Symbol(f'r{i}{j}'))
n=sp.Matrix([[0,1],[0,0]]); I=sp.eye(2); K=sp.kronecker_product
lin=list(X*K(n,I)-K(I,n)*X)
sol=sp.solve(lin,list(X),dict=True)[0]
R=X.subs(sol); free=sorted(R.free_symbols,key=str)
print("after naturality, free entries:",free); print(R)
E2=list(R*R-h*R-sp.eye(4))+list(K(R,I)*K(I,R)*K(R,I)-K(I,R)*K(R,I)*K(I,R))
E2=[sp.expand(e) for e in E2]; E2=list({e for e in E2 if e!=0})
z=sp.Symbol('z')
G=sp.groebner(E2+[z*R.det()-1],z,*free,order='grevlex')
print("Groebner (with det invertible):",G.exprs[:10])
