# q -> 1/q invariance of the normalised q-Racah coefficients, as an identity in independent symbols:
# b, T = b^N, Y = b^y, X = b^x all inverted. Prints 0 0.
import sympy as sp
b,T,Y,X=sp.symbols('b T Y X')
al=1/T
A=(1-al*Y*b)*(1-al**2*Y*b)*(1-al**2*Y*b)*(1-al*Y*b)/((1-al**2*Y**2*b)*(1-al**2*Y**2*b**2))
C=b*(1-Y)*(1-al*Y)*(al-al**2*Y)*(al-al*Y)/((1-al**2*Y**2)*(1-al**2*Y**2*b))
mu=-(1-1/X)*(1-al**2*X*b)
sub={b:1/b,T:1/T,Y:1/Y,X:1/X}
for f in [C/A,(A+C+mu)/A]: print(sp.cancel(f-f.subs(sub,simultaneous=True)))
