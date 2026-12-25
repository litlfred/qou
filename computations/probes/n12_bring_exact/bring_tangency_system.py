"""Helper (no claims): the polynomial system of probe C, in the u-model of Bring's curve.

u-model (probe A): G2 = u1 u4 + u2 u3, G3 = u1^2 u3 + u1 u2^2 + u2 u4^2 + u3^2 u4 in P^3.
R = (a1..a4), Q = (b1..b4) on the curve.  Tangent vector at R: T_R = generalised cross product of
grad G2(R), grad G3(R) and a fixed vector Z (it is congruent to a tangent vector modulo R unless
Z.R = 0).  Osculating plane at R: l_R = H3(R)(T,T) grad G2(R) - H2(T,T) grad G3(R)  (independent of
T modulo R; the unique plane with contact >= 3 at R).  System 'all': l_R.Q = 0, l_R.T_Q = 0
(l_R tangent at Q), charts h.R = h.Q = 1, and t (Z.R)(Z.Q) g.(R - Q) = 1 (removes the spurious
loci Z.R = 0, Z.Q = 0 and the diagonal).  System '33' adds l_R // l_Q (all 2x2 minors).
"""
import sympy as sp
a = sp.symbols('a1:5'); b = sp.symbols('b1:5'); t = sp.Symbol('t')
def G2(u): return u[0]*u[3] + u[1]*u[2]
def G3(u): return u[0]**2*u[2] + u[0]*u[1]**2 + u[1]*u[3]**2 + u[2]**2*u[3]
def grad(f, u): return [sp.diff(f, v) for v in u]
def tang(u, Z):
    M = sp.Matrix([grad(G2(u), u), grad(G3(u), u), Z])
    return [(-1)**i*M[:, [j for j in range(4) if j != i]].det() for i in range(4)]
def hess(f, u, T): return sum(sp.diff(f, u[i], u[j])*T[i]*T[j] for i in range(4) for j in range(4))
def osc(u, Z):
    T = tang(u, Z)
    return [sp.expand(hess(G3(u), u, T)*x - hess(G2(u), u, T)*y) for x, y in zip(grad(G2(u), u), grad(G3(u), u))]
def system(Z, h, g, mode, extra=()):
    TB = tang(b, Z); L = osc(a, Z)
    e1 = sp.expand(sum(L[i]*b[i] for i in range(4))); e2 = sp.expand(sum(L[i]*TB[i] for i in range(4)))
    zr = sum(Z[i]*a[i] for i in range(4)); zq = sum(Z[i]*b[i] for i in range(4))
    gd = sum(g[i]*(a[i] - b[i]) for i in range(4))
    eqs = [G2(a), G3(a), G2(b), G3(b), sum(h[i]*a[i] for i in range(4)) - 1, sum(h[i]*b[i] for i in range(4)) - 1, e1, e2]
    if mode == '33':
        LQ = osc(b, Z); eqs += [sp.expand(L[i]*LQ[j] - L[j]*LQ[i]) for i in range(4) for j in range(i + 1, 4)]
    eqs += list(extra)
    eqs.append(sp.expand(t*zr*zq*gd - 1))
    return eqs
def write(fn, eqs, p):
    with open(fn, 'w') as f:
        f.write('t,a1,a2,a3,a4,b1,b2,b3,b4\n' + str(p) + '\n' + ',\n'.join(str(sp.expand(e)).replace('**', '^') for e in eqs) + '\n')
