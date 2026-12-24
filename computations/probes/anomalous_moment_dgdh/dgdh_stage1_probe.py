"""Stage 1 of the anomalous-moment probe (see PREREGISTRATION.md).

I = int_0^inf g(x)/x^2 dx, g = 6 - 2x/(1+2x)^2 - (2+3/x) ln(1+2x)  (Pascalutsa-Holstein-
Vanderhaeghen 2004, Eq. 12). Schwinger's kappa = alpha/(2 pi) corresponds to I = 1.
No measured value is used. Exact sympy only (the 50-digit quadrature cross-check named in
the preregistration ran once, |I - 1| < 1e-49, and was then removed so the probe stays
exact; see FINDINGS.md).
"""
import sympy as sp

x = sp.symbols('x', positive=True)
g = 6 - 2*x/(1+2*x)**2 - (2 + 3/x)*sp.log(1+2*x)
f = g/x**2

# P1: antiderivative, symbolic check, exact limits
F = sp.integrate(f, x)
check = sp.simplify(sp.diff(F, x) - f)
lim0 = sp.limit(F, x, 0, '+')
liminf = sp.limit(F, x, sp.oo)
I_exact = sp.simplify(liminf - lim0)
print("F =", sp.simplify(F))
print("F' - f simplifies to", check)
print("lim_{x->0+} F =", lim0, "; lim_{x->oo} F =", liminf)
print("I exact =", I_exact)

# P2: asymptotics
print("lim g/x^2 at 0+ =", sp.limit(f, x, 0, '+'))
print("lim g/ln x at oo =", sp.limit(g/sp.log(x), x, sp.oo))

# P3: Lamb bridge C_a = 3 pi a /(4 alpha) at a = alpha/(2 pi)
al = sp.symbols('alpha', positive=True)
a = al*I_exact/(2*sp.pi)
print("kappa =", sp.simplify(a))
print("C_a =", sp.simplify(3*sp.pi*a/(4*al)))
