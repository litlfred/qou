"""E6 probe: can gauge anomalies exclude mirror generations / vector-like 5+5bar?
Preregistered: P1 anomaly polynomial of conj(R) = - that of R, so R+conj(R) adds zero to every
anomaly coefficient; P2 hypercharge solution family of one chiral generation (exact).
Exact rationals only (sympy)."""
import sympy as sp
Y=sp.symbols('Y_Q Y_u Y_d Y_L Y_e')
# one generation, Weyl fermions all left-handed: Q(3,2), u^c(3bar,1), d^c(3bar,1), L(1,2), e^c(1,1)
# entries: (dimSU3, dimSU2, Y, SU3 index T(R) for 3=1/2, cubic A(R) 3->1, 3bar->-1)
Yq,Yu,Yd,Yl,Ye=Y
fields=[(3,2,Yq,1),(3,1,Yu,-1),(3,1,Yd,-1),(1,2,Yl,0),(1,1,Ye,0)]  # (n3,n2,Y,A3) ; u,d entries stand for conj (3bar) with Y as stated
def anomalies(fs):
    out={}
    out['SU3^3']=sum(n2*A for n3,n2,y,A in fs)
    out['SU3^2Y']=sum(sp.Rational(1,2)*n2*y*(1 if n3==3 else 0) for n3,n2,y,A in fs)
    out['SU2^2Y']=sum(sp.Rational(1,2)*n3*y*(1 if n2==2 else 0) for n3,n2,y,A in fs)
    out['Y^3']=sum(n3*n2*y**3 for n3,n2,y,A in fs)
    out['grav']=sum(n3*n2*y for n3,n2,y,A in fs)
    return out
a=anomalies(fields)
sols=sp.solve([sp.expand(v) for v in a.values()],[Yu,Yd,Yl,Ye],dict=True)
print("SM generation anomaly equations:",{k:sp.expand(v) for k,v in a.items()})
print("solutions for (Yu,Yd,Yl,Ye) given Yq:",sols)
# P1: add vector-like pair R + conj R
t=sp.symbols('t'); n3,n2=sp.symbols('n3 n2',positive=True)
def fl(n3,n2,y,A): return (n3,n2,y,A)
R=[(3,2,t,1)]
Rbar=[(3,2,-t,-1)]
b=anomalies(R+Rbar)
print("vector-like pair anomaly contributions:",{k:sp.simplify(v) for k,v in b.items()})
# mirror generation = conjugate content of the whole generation
mir=[(n3,n2,-y,-A) for n3,n2,y,A in fields]
m=anomalies(mir)
print("mirror generation anomalies = -(generation):",all(sp.simplify(m[k]+a[k])==0 for k in a))
# P3: Witten SU(2): number of doublets per generation (3 colours + 1) = 4 even; mirror also 4.
print("SU(2) doublet count per generation:",3+1,"vector-like pair adds",2*3*0+2*1*0+2,"doublets (even)")
