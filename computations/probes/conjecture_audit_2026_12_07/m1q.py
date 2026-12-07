# Audit probe (2026-12-07): base-x quantum Casimir series vs the classical cubic pole at x = 1/q0.
# q0 literal below is the proton-pinned value used only for a comparison print.
import sympy as sp
x=sp.symbols('x')
S=(1/(1-x) - 2*x/(1-x**2) + x**2/(1-x**3))/(1-x)**2
S=sp.factor(sp.simplify(S)); print("S_asym(x) =",S)
print("series check", sp.series(S,x,0,6), [sum(((1-sp.Integer(x0)**k)) for k in []) for x0 in []])
print(sp.series(sum(((1-x**k)/(1-x))**2*x**(k-1) for k in range(1,8)),x,0,6))
import mpmath as mp
mp.mp.dps=30
q=mp.mpf('1.10997858275138'); xv=1/q; hb=1-1/q
M1=(1+xv)/(1-xv)**3
Sa=S.subs(x,sp.Float(str(xv),30))
print("M1(1/q)=",M1," q*M1=",q*M1)
print("S_asym(1/q)=",sp.N(Sa,15)," q*S_asym=",sp.N(sp.Float(str(q),30)*Sa,15), " ratio S/M1=",sp.N(Sa/sp.Float(str(M1),30),12))
print("symmetric radius: need x<q^-2 =",1/q**2," but x=",xv)
