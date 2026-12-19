# R12: H2 curve from hydrogen 1s orbitals + Coulomb; see preregistration-R12-heitler-london.md.
# Exact (sympy), see exact_inputs.py. The Heitler-London integrals are the classical closed forms
# (overlap, Coulomb, exchange; Sugiura's exchange integral with Ei and Euler's gamma), kept as exact
# symbolic expressions. Wang's exponent zeta, minimised at each R, is solved in closed form: with
# s = zeta R the stationarity d/dzeta [zeta^2 T(s) + zeta V(s)] = 0 gives
#     zeta(s) = -(V + s V')/(2 T + s T'),   R(s) = s/zeta(s),
# so the Wang curve is the exact parametric curve (R(s), E(s)). The equilibrium is a rational cut
# of dE/ds (resp. dE/dR) at a sign change; R-derivatives there follow by series reversion of the
# exact Taylor coefficients (closed forms in e^-s, log s, Ei), each evaluated once to print.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import exp, log, Ei, EulerGamma, sqrt, Rational as Rat
from exact_inputs import MEAS, fl, rational_cut, smul, sinv, r_derivatives, SER_N

x = sp.Symbol('x', positive=True)


def parts(R):
    S = exp(-R)*(1 + R + R**2/3); Sp = exp(R)*(1 - R + R**2/3)
    J1 = 1/R - exp(-2*R)*(1 + 1/R); K1 = exp(-R)*(1 + R)
    J2 = 1/R - exp(-2*R)*(1/R + Rat(11, 8) + 3*R/4 + R**2/6)
    K2 = Rat(1, 5)*(-exp(-2*R)*(-Rat(25, 8) + 23*R/4 + 3*R**2 + R**3/3)
                    + (6/R)*(S**2*(EulerGamma + log(R)) + Sp**2*Ei(-4*R) - 2*S*Sp*Ei(-2*R)))
    Qc = 1/R - 2*J1 + J2; A = S**2/R - 2*S*K1 + K2
    E = -1 + (Qc + A)/(1 + S**2)
    T = (1 + 2*S*(K1 - S/2))/(1 + S**2)
    return E, T, E - T


def at(e, v):
    return e.subs(x, v)


# Derivatives at the cut use truncated Taylor series (smul, sinv, r_derivatives in exact_inputs):
# exact arithmetic on Taylor coefficients, so no fourth derivative is expanded symbolically.
N = SER_N


VAL = {}   # placeholder symbol -> its exact value (substituted only when a result is printed)


def taylor(e, s0, name, shift=0):
    """Taylor coefficients at s0 of the shift-th derivative of e, as placeholders for exact values."""
    d = sp.diff(e, x, shift) if shift else e
    out = []
    for k in range(N + 1):
        c = sp.Symbol(f"{name}{k}"); VAL[c] = at(d, s0)/sp.factorial(k)
        out.append(c); d = sp.diff(d, x)
    return out


def ex(e):
    """Display value of a series expression: a rational function of the placeholders, each of
    which is an exact closed form, evaluated once (60 digits per placeholder) to print."""
    return fl(sp.sympify(e).xreplace({c: sp.N(v, 60) for c, v in VAL.items()}))


def report(name, Rser, Eser):
    re = Rser[0]
    V2, V3, V4 = r_derivatives(Rser, Eser)
    a1 = V3*re/(3*V2); a2 = V4*re**2/(12*V2)
    ratio = -Rat(3, 2)*(a2 - Rat(5, 4)*a1**2)
    De = -1 - Eser[0]
    mu = MEAS["mp_me"]/2
    w = sqrt(V2/mu)*MEAS["Eh_cm_short"]

    def m(p, o):
        pv = ex(p)
        return f"{pv:.4f} (obs {dec(o)}, miss {100*(fl(o)/pv - 1):+.1f} %)"
    print(f"{name}: r_e/a0 {m(re, MEAS['re_H2_short'])}; D_e/Eh {m(De, MEAS['De_H2'])}; "
          f"omega_e cm-1 {m(w, MEAS['we_H2_short'])}; omega_e x_e/B_e {m(ratio, MEAS['wxB_H2'])}")


def dec(o):
    """A measured rational printed as its decimal string."""
    return format(fl(o), 'g')


# R12a Heitler-London (zeta = 1): the curve is E(R), parameter x = R.
E_HL = parts(x)[0]
dE = sp.diff(E_HL, x)
lo, hi = rational_cut(lambda r: at(dE, r), Rat(3, 2), 2)
r0 = (lo + hi)/2
report("R12a HL", [r0, 1, 0, 0, 0], taylor(E_HL, r0, 'e'))

# R12b Wang: parameter x = s = zeta R; Taylor series of zeta(s), R(s), E(s) at the cut.
_, T, V = parts(x)
zeta = -(V + x*sp.diff(V, x))/(2*T + x*sp.diff(T, x))
dEs = sp.diff(zeta**2*T + zeta*V, x)
lo, hi = rational_cut(lambda s: at(dEs, s), Rat(3, 2), 2)
s0 = (lo + hi)/2
Ts, Vs, T1, V1 = taylor(T, s0, 't'), taylor(V, s0, 'v'), taylor(T, s0, 'tp', 1), taylor(V, s0, 'vp', 1)
sser = [s0, 1, 0, 0, 0]
num = [-(a + b) for a, b in zip(Vs, smul(sser, V1))]
den = [2*a + b for a, b in zip(Ts, smul(sser, T1))]
z = smul(num, sinv(den))
Eser = [a + b for a, b in zip(smul(smul(z, z), Ts), smul(z, Vs))]
Rser = smul(sser, sinv(z))
assert ex(z[0]) > 1     # the exponent at the cut (about 1.17)
report("R12b Wang", Rser, Eser)
