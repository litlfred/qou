"""Bring as F(w,y) = y - w^2 - w y^3 - w^3 y^2 = 0, w = the degree-3 map. Exact (sympy)."""
import sympy as sp
w,y,Y,x,s,Ys=sp.symbols('w y Y x s Ys'); F=y-w**2-w*y**3-w**3*y**2
print('disc_y F = -4 w (w^10 + 11 w^5 - 1):',sp.expand(sp.discriminant(F,y)+4*w*(w**10+11*w**5-1))==0)
print('half-turn (w,y) -> (-1/w,-1/y) keeps F:',sp.simplify(F.subs({w:-1/w,y:-1/y},simultaneous=True)*w**3*y**3-F)==0)
z=sp.symbols('z')
print('order 5 (w,y) -> (z w, z^2 y), z^5 = 1:',sp.rem(sp.expand(F.subs({w:z*w,y:z**2*y},simultaneous=True)-z**2*F),z**5-1,z)==0)
# w = 0: y = 0 simple (y = w^2 + ...); y = oo double: put y = 1/s, s^3 F = s^2 - w^2 s^3 - w - w^3 s
G=sp.expand(F.subs(y,1/s)*s**3); print('at y = 1/s: F s^3 =',G,'-> w = s^2 + ...: ramified; at y = 0: y = w^2 + ..., w is the coordinate')
# equator |w| = 1: y = w^2 Y gives w^5 = R(Y) = (Y-1)/(Y^2 (Y+1))
print('F(w, w^2 Y) = w^2 (Y - 1 - w^5 (Y^3 + Y^2)):',sp.expand(F.subs(y,w**2*Y)-w**2*(Y-1-w**5*(Y**3+Y**2)))==0)
R=(Y-1)/(Y**2*(Y+1)); crit=sp.solve(sp.numer(sp.together(sp.diff(R,Y))),Y)
print('critical points, values of R:',[(c,sp.radsimp(sp.simplify(R.subs(Y,c)))) for c in crit])
m=max(crit,key=lambda c:float(c)); v=sp.radsimp(sp.simplify(R.subs(Y,m)))
print('max of R on [1, oo) =',v,'< 1:',bool(v<1),'and R >= 0 there: the two zeros Y = 1, oo of R lie in one component of |R| < 1')
print('that component: degree 3, 2 critical points, chi = 1: a disc, so |R| = 1 upstairs is ONE circle (3-cycle); 5 is prime to 3, so the equator |w| = 1 also has one circle over it')
t=sp.symbols('t'); print('order-5 points of the arctan law: t^2 in',sp.solve(t**2-10*t+5,t),'(put t for tan^2)')
