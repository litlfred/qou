import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import mpmath as mp
mp.mp.dps = 40
def saddles(v):
    X = mp.exp(v)
    # y^2 - (1+Xy)(1+y/X)(1-y^2)^2 = 0 ; expand coefficients (lowest degree first)
    import sympy as sp
    y, Xs = sp.symbols('y X')
    P = sp.Poly(sp.expand(y**2 - (1+Xs*y)*(1+y/Xs)*(1-y**2)**2), y)
    co = [complex(c.subs(Xs, 1)) if False else c for c in P.all_coeffs()]
    cs = [mp.mpc(sp.N(c.subs(Xs, sp.Float(str(mp.re(X)), mp.mp.dps+10) + sp.I*sp.Float(str(mp.im(X)), mp.mp.dps+10)), mp.mp.dps+10)) for c in P.all_coeffs()]
    return mp.polyroots(cs, maxsteps=200, extraprec=200)
def V(z, v):
    return z**2 + mp.polylog(2, -mp.exp(z+v)) + mp.polylog(2, -mp.exp(z-v)) + mp.polylog(2, mp.exp(2*z))
def dV(z, v):
    return 2*z - mp.log(1+mp.exp(z+v)) - mp.log(1+mp.exp(z-v)) - 2*mp.log(1-mp.exp(2*z))
if __name__ == "__main__":
    v = mp.mpf(0)
    for yv in saddles(v):
        z = mp.log(yv)
        print(mp.nstr(yv, 12), ' dV/2pi i =', mp.nstr(dV(z, v)/(2j*mp.pi), 8), ' V =', mp.nstr(V(z, v), 15), ' V/(i)=', mp.nstr(V(z,v)/1j, 12))
