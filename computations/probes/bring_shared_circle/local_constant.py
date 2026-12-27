"""Local comparison constant J at the unramified fixed point of the 5-fold rotation, for Bring's
degree-3 map p : B -> P^1.  J = (area element of the round metric pulled back by p)/(hyperbolic).
Orbifolds: B/A5 = (2,5,5), P^1/A5 = (2,3,5), quotient map w = (27/4) u^2 (1-u).
"""
from mpmath import mp, mpf, hyp2f1, gamma, pi, cos, sin, sqrt, tan, tanh, acos, acosh, quad, log
import sympy as sp
mp.dps = 40
# the quotient map: exact check of the branching
u = sp.symbols('u'); w = sp.Rational(27, 4)*u**2*(1-u)
print("w     =", sp.factor(w)); print("w - 1 =", sp.factor(w-1))
v = (1-u)/(3*u+1)      # u=1 -> 0, u=0 -> 1, u=-1/3 -> oo
print("w/v at u=1:", sp.limit(w/v, u, 1))

def const(l, m, n, sgn):
    """Schwarz map s = C z^l (..) for angles pi*l at 0, pi*m at 1, pi*n at oo; sgn=+1 round, -1 hyperbolic.
    s(1) = tan(d/2) resp. tanh(d/2), d the side between the first two vertices."""
    c = 1-l; a = (1-l-m-n)/2; b = (1-l-m+n)/2
    A, B, G = pi*l, pi*m, pi*n
    cd = (cos(G)+cos(A)*cos(B))/(sin(A)*sin(B))
    end = tan(acos(cd)/2) if sgn > 0 else tanh(acosh(cd)/2)
    g1 = gamma(c)*gamma(c-a-b)/(gamma(c-a)*gamma(c-b))
    a2, b2, c2 = a-c+1, b-c+1, 2-c
    g2 = gamma(c2)*gamma(c2-a2-b2)/(gamma(c2-a2)*gamma(c2-b2))
    return end*g1/g2
o = mpf(1)
# target: 5-vertex at w=0, 2-vertex at w=1, 3-vertex at oo
CS = const(o/5, o/2, o/3, +1)
# source: unramified 5-vertex at v=0, ramified 5-vertex at v=1, 2-vertex at oo
CH = const(o/5, o/5, o/2, -1)
J = (CS/CH*mpf(27)**(o/5))**2
print("C_round =", CS); print("C_hyp =", CH); print("J =", J)

# check: the mean of J over the surface is degree*4pi/12pi = 1.  Integrate over the (2,5,5) triangle in u,
# J dA_hyp = pulled-back round area: area of the (2,3,5) triangle pair covered 3 times.
print("area check: 3*4pi =", 3*4*pi, " hyperbolic area 12 pi =", 12*pi)
# independent check of C by ODE continuity: use the edge to the third vertex
def third(l, m, n, sgn, C):
    # value of |s| at z -> oo through distance d' = side between vertices 1 and 3, compared via z/(z-1)
    A, B, G = pi*l, pi*n, pi*m
    cd = (cos(G)+cos(A)*cos(B))/(sin(A)*sin(B))
    end = tan(acos(cd)/2) if sgn > 0 else tanh(acosh(cd)/2)
    c = 1-l; a = (1-l-m-n)/2; b = (1-l-m+n)/2
    x = -mpf(10)**9
    s = C*abs(x)**l*hyp2f1(a-c+1, b-c+1, 2-c, x)/hyp2f1(a, b, c, x)
    return s, end
print("third vertex, round:", third(o/5, o/2, o/3, 1, CS)); print("third vertex, hyp  :", third(o/5, o/5, o/2, -1, CH))
from mpmath import identify, findpoly
print("algebraic of degree<=8, small height?", findpoly(J, 8, maxcoeff=2000, tol=mpf(10)**-30))
