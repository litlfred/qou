"""qou-qcov spin route, stage 2 (owner card 15:59Z, "gl4, insertion picks states").

Exact (sympy). gl4 Hecke braiding on (C^4)^{x3}, letters u+,u-,d+,d-. On the proton (uud) and neutron (udd)
weight spaces with spin 2 up 1 down, compress the charge-weighted magnetic insertion
H = sum_{i<j} Q_i Q_j (2 X_ij - 1) (X_ij = spin swap) by the central idempotent e of the trivial
Hecke character (the covariant part on the q-symmetric isotype) and print the eigenvalues of the 2x2
block. No measured input; no witness.
"""
import sympy as sp, itertools
q=sp.symbols('q',positive=True); h=q-1/q; K=sp.kronecker_product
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
# letters: 0=u+,1=u-,2=d+,3=d- ; flavour = l//2 (0=u), spin = l%2 (0=up)
def run(nu, label):
    words=[w for w in itertools.product(range(4),repeat=3) if sum(1 for x in w if x<2)==nu and sum(1 for x in w if x%2==0)==2]
    idx=[a*16+b*4+c for a,b,c in words]; n=len(idx)
    s1=S1.extract(idx,idx); s2=S2.extract(idx,idx); I=sp.eye(n)
    Tw=[I,s1,s2,s1*s2,s2*s1,s1*s2*s1]; L=[0,1,1,2,2,3]
    e=sum((q**l*T for l,T in zip(L,Tw)),sp.zeros(n,n))/sum(q**(2*l) for l in L)
    e=sp.simplify(e)
    assert sp.simplify(e*e-e)==sp.zeros(n,n)
    Qf=[sp.Rational(2,3),sp.Rational(-1,3)]
    def Hmat():
        H=sp.zeros(n,n)
        for k,w in enumerate(words):
            for (i,j) in [(0,1),(0,2),(1,2)]:
                qq=Qf[w[i]//2]*Qf[w[j]//2]
                H[k,k]-=qq
                w2=list(w); si,sj=w[i]%2,w[j]%2
                w2[i]=(w[i]//2)*2+sj; w2[j]=(w[j]//2)*2+si
                k2=words.index(tuple(w2)); H[k2,k]+=2*qq
        return H
    H=Hmat()
    C=sp.simplify(e*H*e)
    cols=e.columnspace(); B=sp.Matrix.hstack(*cols)
    # matrix of C on image: solve B*X = C*B
    X=sp.simplify((B.T*B).inv()*B.T*C*B)
    ev=[sp.factor(sp.simplify(x)) for x in X.eigenvals()]
    print(label,'rank e',B.shape[1],'compressed 2x2 eigenvalues:',ev,' at q=1:',[sp.nsimplify(x.subs(q,1)) for x in ev])
    return X
run(2,'proton'); run(1,'neutron')
