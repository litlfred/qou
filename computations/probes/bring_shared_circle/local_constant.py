"""Area factor J at the unramified fixed point of the 5-fold rotation, for Bring's degree-3 map p : B -> P^1:
J = (round area element pulled back by p)/(hyperbolic area element), in closed form.
Orbifolds: B/A5 = (2,5,5), P^1/A5 = (2,3,5), quotient map w = (27/4) u^2 (1-u)."""
import sympy as sp
u = sp.symbols('u'); w = sp.Rational(27, 4)*u**2*(1-u)
v = (1-u)/(3*u+1)      # u=1 -> 0, u=0 -> 1, u=-1/3 -> oo
print("w     =", sp.factor(w)); print("w - 1 =", sp.factor(w-1)); print("w/v at u=1:", sp.limit(w/v, u, 1))
G, pi, Q = sp.gamma, sp.pi, sp.Rational

def const_sq(l, m, n, sgn):
    """C^2 for the Schwarz map s = C z^l F2/F1 with angles pi*l, pi*m, pi*n at 0, 1, oo; sgn = +1 round, -1 hyperbolic.
    |s(1)|^2 = tan^2(d/2) or tanh^2(d/2), d the side from 0 to 1 (cosine rule); F1(1), F2(1) by Gauss."""
    c, a, b = 1-l, (1-l-m-n)/2, (1-l-m+n)/2
    cd = (sp.cos(pi*n)+sp.cos(pi*l)*sp.cos(pi*m))/(sp.sin(pi*l)*sp.sin(pi*m))
    end = sgn*(1-cd)/(1+cd)
    gauss = lambda a, b, c: G(c)*G(c-a-b)/(G(c-a)*G(c-b))
    return end*(gauss(a, b, c)/gauss(a-c+1, b-c+1, 2-c))**2
CS2 = const_sq(Q(1, 5), Q(1, 2), Q(1, 3), 1)    # 5-vertex at w=0, 2-vertex at 1, 3-vertex at oo
CH2 = const_sq(Q(1, 5), Q(1, 5), Q(1, 2), -1)   # unramified 5-vertex at v=0, ramified one at 1, 2-vertex at oo
J = CS2/CH2*sp.Integer(27)**Q(2, 5)
print("J =", J)
print("  ~", J.evalf(20))
