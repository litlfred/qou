# Exact roots: does the star-triangle condition hold for Tait weights v=-q^s[2], Q=[2]^2? Both [2] conventions.
import sympy as sp, itertools
u=sp.symbols('u',positive=True)  # q=u^2 so both conventions polynomial
q=u**2
for name,t in (('q+1/q',q+1/q),('q^1/2+q^-1/2',u+1/u)):
    print(name)
    for s in itertools.combinations_with_replacement(range(-2,3),3):
        x=[q**k for k in s]
        e=sp.together(t-(sum(x)-x[0]*x[1]*x[2]))
        n=sp.numer(e)
        if sp.simplify(n)==0: print(s,'all'); continue
        sols=sorted({round(float(r.evalf())**2,6) for r in sp.real_roots(sp.Poly(n,u)) if r>0})
        print(s,sols)
