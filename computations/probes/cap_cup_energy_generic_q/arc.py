# Exact (sympy) probe for docs/audits/2027-01-02-cap-cup-energy-generic-q.md. Run from the repo root.
import sympy as sp, itertools
q,t=sp.symbols('q t',positive=True)
d=2;n=3
basis=list(itertools.product(range(d),repeat=n))
idx={b:i for i,b in enumerate(basis)}
def R(a,b):
    # returns dict of (c,c'): coeff for Rcheck(e_a x e_b)
    if a==b: return {(a,a):q}
    if a<b: return {(b,a):1,(a,b):q-1/q}
    return {(b,a):1}
def gen(i,inv=False):
    M=sp.zeros(d**n)
    for b in basis:
        for (c1,c2),v in R(b[i],b[i+1]).items():
            nb=list(b);nb[i]=c1;nb[i+1]=c2
            M[idx[tuple(nb)],idx[b]]+=v
    return M.inv() if inv else M
S=[gen(0),gen(1)];Si=[gen(0,True),gen(1,True)]
def rho(word):
    M=sp.eye(d**n)
    for g in word:
        M=M*(S[g[0]] if g[1]>0 else Si[g[0]])
    return sp.simplify(M)
H=[sum(2*x-1 for x in b) for b in basis]  # weight, label 0->-1, 1->+1
words={'electron':[(0,1),(1,1),(0,1)],'muon':[(0,1)]*4+[(1,-1)],'tau':[(0,1)]*6+[(1,-1)],'proton':[(0,1),(1,-1)]*3}
for name,w in words.items():
    M=rho(w)
    Z=sp.simplify(sum(t**H[i]*M[i,i] for i in range(d**n)))
    dZ=sp.simplify(sum(H[i]*t**H[i]*M[i,i] for i in range(d**n)))
    EH=sp.simplify((dZ/Z).subs(t,q))
    s3=t**3+t+1/t+t**-3; s21=t+1/t
    A,B=sp.symbols('A B')
    sol=sp.solve(sp.Poly(sp.expand((Z-(A*s3+B*s21))*t**3),t).coeffs(),[A,B],dict=True)
    print(name,'Z=',sp.factor(Z),'\n  A,B=',{k:sp.factor(v) for k,v in sol[0].items()} if sol else None,'\n  <H>=',sp.factor(EH))
