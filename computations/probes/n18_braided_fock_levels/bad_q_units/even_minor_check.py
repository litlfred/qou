"""Check that a real root of det(B^T B) at even n is a common zero of ALL maximal minors of B (exact)."""
import sys, itertools, sympy as sp, flint
from sympy.polys.matrices import DomainMatrix
exec(open('exact_real_roots.py').read().split('def numerator')[0])
n=int(sys.argv[1])
E=[k for k in range(n+1) if k%2==0]; O=[k for k in range(n+1) if k%2]
g=None
for rows in itertools.combinations(E,len(O)):
    M=DomainMatrix([[R(n,j,i) for i in O] for j in rows],(len(O),len(O)),K)
    num,_=K.to_sympy(M.det()).as_numer_denom()
    P=flint.fmpz_poly([int(c) for c in reversed(sp.Poly(num,q).all_coeffs())])
    g=P if g is None else g.gcd(P)
    print('minor',rows,'deg',P.degree(),'gcd so far deg',g.degree(),flush=True)
print('gcd factors:',[(f.degree(),e) for f,e in g.factor()[1]])
for f,e in g.factor()[1]:
    Pp=sp.Poly(list(reversed([int(x) for x in f.coeffs()])),q)
    print(' deg',f.degree(),'real roots>1:',[(float(a),float(bb)) for (a,bb),_ in Pp.intervals(inf=1,eps=sp.Rational(1,10**6))])
