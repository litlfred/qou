"""Shear coordinates of Bring's systole one-holed torus (bring_surface_braids, P1):
traces x = y = 2 + 5 phi (alpha, beta), z = 12 + 20 phi (the third Farey curve), exact.
Unknowns u, v, w = square roots of the shear exponentials e^a, e^b, e^c on the three edges;
classical shear traces  u v + 1/(u v) + v/u = x,  v w + 1/(v w) + w/v = y,  w u + 1/(w u) + u/w = z.
Reports (Groebner, lex, over Q(sqrt5)) the eliminants of W = w^2 and of the boundary
multiplier m = (u v w)^2, and checks m + 1/m = -tr[A, B] = 648 + 1050 phi exactly."""
import sympy as sp
s5 = sp.sqrt(5); phi = (1 + s5)/2
x = 2 + 5*phi; z = 12 + 20*phi
u, v, w, m, W = sp.symbols('u v w m W')
eqs = [sp.numer(sp.together(u*v + 1/(u*v) + v/u - x)),
       sp.numer(sp.together(v*w + 1/(v*w) + w/v - x)),
       sp.numer(sp.together(w*u + 1/(w*u) + u/w - z)),
       m - (u*v*w)**2, W - w**2]
G = sp.groebner([sp.expand(e) for e in eqs], u, v, w, W, m, order='lex', extension=s5)
em = [g for g in G.exprs if g.free_symbols == {m}]
eW = [g for g in G.exprs if g.free_symbols <= {W, m} and W in g.free_symbols]
print('eliminant in m:', [sp.factor(g, extension=s5) for g in em])
print('relations in W (with m):', [sp.factor(g, extension=s5) for g in eW])
target = sp.expand(m**2 - (648 + 1050*phi)*m + 1)
print('m^2 - (648 + 1050 phi) m + 1 divides the m-eliminant:',
      all(sp.rem(sp.Poly(g, m, extension=s5), sp.Poly(target, m, extension=s5)).is_zero for g in em))
