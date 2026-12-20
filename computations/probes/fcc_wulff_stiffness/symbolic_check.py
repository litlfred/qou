import sympy as sp
a,th,c,s=sp.symbols('alpha theta c s',real=True)
x,y,z=sp.symbols('x y z',real=True)
P2=lambda t:(3*t**2-1)/2
phi1=a*P2(s*sp.cos(th))
dperp=a*3*s*sp.cos(th)*c
integrand=2*(-a**2/5)+2*phi1+phi1**2+dperp**2
Pc=sp.expand(sp.integrate(sp.expand(integrand),(th,0,2*sp.pi))/2)  # second order part /R^2 minus pi
Q=sp.expand((Pc.subs(s,sp.sqrt(1-c**2))).coeff(a,2)/sp.pi)  # coefficient of alpha^2 per pi
print('per-direction alpha^2 coeff (incl -2/5):',sp.factor(Q))
D=[(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,1),(0,1,-1)]
u=sp.Matrix([x,y,z])
tot=sum(Q.subs(c,(sp.Matrix(d).dot(u))/sp.sqrt(2)) for d in D)
kappa=sp.expand(2*tot/6)
target=sp.Rational(4,5)*(x**2+y**2+z**2)**2+sp.Rational(39,64)*(x**4+y**4+z**4-sp.Rational(3,5)*(x**2+y**2+z**2)**2)
# homogenise kappa: constant terms * |u|^4, c^2 terms * |u|^2
r2=x**2+y**2+z**2
kh=sp.expand(sum((sp.Poly(kappa,x,y,z).as_dict().get(m,0))*x**m[0]*y**m[1]*z**m[2]*r2**((4-sum(m))//2) for m in sp.Poly(kappa,x,y,z).as_dict()))
print('kappa - target (homogenised) =',sp.simplify(kh-sp.expand(target)))
