# PREREGISTERED (written before evaluation). Exact sympy, no floats, no measured values.
# Bean qou-mrsc step (iii): is the writhe normalisation q^(-2w) of def:mass-identity "exactly the removal of the
# full twist Delta^2 = sigma_1^2" in the two-strand Hecke algebra H_2, so that nu and nubar get equal mass 1/[2]?
# Setup (from mass-identity.md): Hecke relation s^2 = h s + 1, h = q-1/q; Markov weights convention D:
#   int(1)=1, int(s)=z=q^3/(q^2+1); mass m([b]) = (1+q^2)^(n-c) q^(-(n-c)-2w) int(rho(b)).
# Preregistered claims:
#   Q1 m(sigma on 2 strands, unknot closure) = 1 (calibration of the normalisation).
#   Q2 m(Delta^2) (Hopf closure) equals (q^4+1) q^-4/(1+q^2) as stated in mass-identity.md.
#   Q3 m(Delta^2) != m(1) = 1 as a function of q, and equal at q=1 (so the writhe factor does not remove the twist).
#   Q4 the scalar q^(-4) times the eigenvalues (q^2, q^-2) of Delta^2 is (q^-2, q^-6): neither is 1, they differ unless q^4=1.
#   Q5 m(Delta^2) != 1/[2] (the equal-mass value suggested by the ranking row).
# Search space contains no free parameter; selection hazard: none (five fixed claims).
# Scope: (b) for "a scalar writhe factor removes Delta^2": invariant = two distinct eigenvalues (Lean no_scalar_removes_full_twist).
from sympy import symbols, cancel, simplify, factor
q=symbols('q',positive=True); h=q-1/q; z=q**3/(q**2+1)
I=lambda coeffs: coeffs[0]+coeffs[1]*z          # int(a + b s)
def m(n,c,w,val): return cancel((1+q**2)**(n-c)*q**(-(n-c)-2*w)*val)
m_sigma=m(2,1,1,I((0,1)))
s2=(1,h)                                           # sigma^2 = 1 + h sigma
m_d2=m(2,2,2,I(s2))
m_one=m(2,2,0,I((1,0)))
two=(q+1/q)
print("m(sigma)",m_sigma,"| m(Delta^2)",factor(m_d2),"| m(1)",m_one)
Q1=(m_sigma==1)
Q2=(simplify(m_d2-(q**4+1)*q**-4/(1+q**2))==0)
Q3=(simplify(m_d2-m_one)!=0) and (simplify(m_d2.subs(q,1)-1)==0)
ev=[cancel(q**-4*q**2),cancel(q**-4*q**-2)]
Q4=(ev==[q**-2,q**-6]) and all(simplify(e-1)!=0 for e in ev) and simplify(ev[0]-ev[1])!=0
Q5=simplify(m_d2-1/two)!=0
print("Q1",Q1,"Q2",Q2,"Q3",Q3,"Q4",Q4,"Q5",Q5)
print("m(Delta^2) =",factor(m_d2)," ; at q=1:",m_d2.subs(q,1))
print("ALL",all([Q1,Q2,Q3,Q4,Q5]))
