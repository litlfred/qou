"""First-order side of the Podleś family with real c, exact (sympy).
Bracket = f * (round bracket on the unit sphere), f = lam*(1/R + 2 x3), R^2 = c + 1/4, lam = log q."""
import sympy as sp
A, c, lam, X, Y, Z, R, th = sp.symbols('A c lambda X Y Z R theta', positive=True)
q = sp.exp(lam)
# x A = q^2 A x ; yx = c + A - A^2 ; xy = c + q^2 A - q^4 A^2
print("[x,A]/x  :", sp.simplify(sp.series(q**2-1, lam, 0, 2).removeO()), "* A")
print("[x,y]    :", sp.factor(sp.series((q**2-1)*A-(q**4-1)*A**2, lam, 0, 2).removeO()))
# Round bracket {X,Y}=Z etc. times g; X^2+Y^2+(A-1/2)^2=R^2, Z=A-1/2; {Y..}: both relations give g = 2 lam A
print("with Z=A-1/2: [x,A] -> g*x, [x,y] -> -2 g Z, g = 2 lam A; check:",
      sp.simplify(-2*(2*lam*A)*(A-sp.Rational(1, 2)) - (2*lam*A-4*lam*A**2)))
# symplectic area of the unit sphere for f = a + b x3, a > b > 0: int 2 pi dz/(a+b z)
z, k = sp.symbols('z k', positive=True)
a, b = lam/R, 2*lam
area = 2*sp.pi/b*sp.log((a+b)/(a-b))
print("area =", sp.simplify(area))
# area = 2 pi n  <=>  (1+2R)/(1-2R) = q^(2n)  <=>  2R = tanh(n lam)  <=>  c = -1/(q^n+q^-n)^2
n = sp.symbols('n', positive=True)
Rn = sp.tanh(n*lam)/2
print("c(n) + 1/(q^n+q^-n)^2 =", sp.simplify((Rn**2-sp.Rational(1, 4)+1/(q**n+q**-n)**2).rewrite(sp.exp)))
