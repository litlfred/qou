"""qou-qcov spin route: dimension of the q-symmetric proton spin-flavour weight space in two braid models.

Exact (sympy). Product (Deligne) braiding A_i x A_i on flavour x spin: q=1 gives 2, generic q gives 1.
gl4 Hecke braiding on (C^4)^{x3}: generic q gives 2. Preregistered in
docs/audits/2026-12-19-qcov-charge-diagonal-insertions-are-scalar.md. No witness; no measured input.
"""
import sympy as sp, itertools
q=sp.symbols('q',positive=True); h=q-1/q
A1=sp.Matrix([[q,0,0],[0,0,1],[0,1,h]]); A2=sp.Matrix([[0,1,0],[1,h,0],[0,0,q]]); K=sp.kronecker_product
G1=K(A1,A1);G2=K(A2,A2)
for qq in [1,2]:
  for ev in [q**2,sp.Integer(-1)]:
    M=((G1-ev*sp.eye(9)).col_join(G2-ev*sp.eye(9))).subs(q,qq)
    print('product braiding q=',qq,'common eig',ev.subs(q,qq),'dim',len(M.nullspace()))
# gl4 Hecke model on (C^4)^{x3}, weight {u^2 d, up^2 down}; letters 0=u+,1=u-,2=d+,3=d-
def R(n=4):
    M=sp.zeros(n*n,n*n)
    for a in range(n):
      for b in range(n):
        i=a*n+b
        if a==b: M[i,i]=q
        elif a<b: M[b*n+a,i]=1
        else: M[b*n+a,i]=1; M[i,i]=h
    return M
Rm=R(); I4=sp.eye(4)
S1=K(Rm,I4); S2=K(I4,Rm)
words=[w for w in itertools.product(range(4),repeat=3) if sorted(w)==sorted(w) and sum(1 for x in w if x<2)==2 and sum(1 for x in w if x%2==0)==2]
idx=[a*16+b*4+c for a,b,c in words]
s1=S1.extract(idx,idx); s2=S2.extract(idx,idx)
print('gl4 weight space dim',len(idx), 'closed:', all((S1[:,i].extract([j for j in range(64) if j not in idx],[0])).is_zero_matrix for i in idx))
M=((s1-q*sp.eye(len(idx))).col_join(s2-q*sp.eye(len(idx))))
print('gl4 q-symmetric dim generic', len(M.nullspace()))
