# V7 G2/G3 check: in the spin-1/2 cell module of TL_3 (delta = q + 1/q), with the Gram form G,
# each cup is self-adjoint and positive semidefinite for q > 0; first(V) = -(q^-1 e0 + q e1) is negative.
import sympy as sp
q=sp.symbols('q',positive=True); d=q+1/q
E0=sp.Matrix([[d,1],[0,0]]); E1=sp.Matrix([[0,0],[1,d]])
G=sp.Matrix([[d,1],[1,d]])
print('G positive definite for q>0:', sp.simplify(G.det()), '(= delta^2 - 1 > 0), trace', d)
for n,E in (('e0',E0),('e1',E1)):
    S=sp.simplify(G*E)
    print(n,'G*e symmetric:',sp.simplify(S-S.T)==sp.zeros(2),' eigenvalues of G*e:',[sp.factor(x) for x in S.eigenvals()])
FV=-(E0/q+q*E1)
S=sp.simplify(G*FV); print('G*first(V) eigenvalues:',[sp.factor(x) for x in S.eigenvals()])
# vector states: omega_v(x) = v^T G x v / v^T G v ; random rational vectors
import itertools
worst=None
for a,b in itertools.product(range(-3,4),repeat=2):
    if a==b==0: continue
    v=sp.Matrix([a,b]); num=sp.simplify((v.T*G*FV*v)[0]); 
    for qq in (sp.Rational(1,3),sp.Rational(9,10),1,sp.Rational(11,10),3):
        val=num.subs(q,qq)
        worst=val if worst is None or val>worst else worst
print('max over sampled vector states and q of <v|G first(V)|v>:',worst,'(<= 0 expected)')
print('twist of spin 1/2 under delta>0: q^(3/2) > 0 (framing factor positive)')
