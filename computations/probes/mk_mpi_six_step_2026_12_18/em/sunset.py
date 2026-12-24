# One-loop photon-sunset self-energy of a unit-charge point scalar, Feynman gauge, dim reg d=4-2ep.
# Sigma(p^2) = e^2 mu^{2ep} \int d^dk/(2pi)^d (2p-k)^2 / [k^2 ((p-k)^2-M^2)]  (times -i from vertices/props; overall sign fixed below)
# Feynman param: l = k - x p, Delta = x^2 M^2 at p^2=M^2; numerator -> l^2 + (2-x)^2 M^2.
import sympy as sp
ep,x,M,mu=sp.symbols('ep x M mu',positive=True)
d=4-2*ep
D=x**2*M**2
# Minkowski master integrals (i factored): I0=∫1/(l^2-D)^2 = i/(4pi)^{d/2} Γ(2-d/2) D^{d/2-2}
# I2=∫ l^2/(l^2-D)^2 = -i/(4pi)^{d/2} (d/2) Γ(1-d/2) D^{d/2-1}
pref=(4*sp.pi)**(-d/2)*mu**(2*ep)
I0=pref*sp.gamma(2-d/2)*D**(d/2-2)
I2=-pref*(d/2)*sp.gamma(1-d/2)*D**(d/2-1)
integrand=I2+(2-x)**2*M**2*I0   # coefficient of i
ser=sp.series(integrand,ep,0,1).removeO()
res=sp.integrate(sp.expand(ser),(x,0,1))
res=sp.simplify(sp.expand(res))
# MSbar: drop 1/ep - gamma + log(4pi)
L=sp.symbols('Lbar')
r2=sp.expand(sp.expand_log(res*16*sp.pi**2,force=True))
print(sp.collect(sp.simplify(r2),[1/ep]))
