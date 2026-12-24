"""Part H: full-hexagon check at Fibonacci / Yang-Lee data, 40-digit sympy numerics (no float64).
Hexagon in 2-dim fusion basis: (F R)^3 is a scalar, and the ribbon constraint fixes the scale R_1 = x^-2, R_tau = x^-1 with x = R_tau/R_1.
Checked: (i) YB, (ii) (F B1)^3 scalar, (iii) ribbon relations R_1^2 = theta^-2, R_tau^2 = theta^-1 consistent with one twist theta, for all four structures.
"""
import sympy as sp
sp.init_printing(False)
phi = (1 + sp.sqrt(5)) / 2
def check(name, a, b2, x):
    b = sp.sqrt(b2)
    F = sp.Matrix([[a, b], [b, -a]])
    R1, Rt = x ** -2, x ** -1
    B1 = sp.diag(R1, Rt)
    B2 = F * B1 * F
    yb = (B1 * B2 * B1 - B2 * B1 * B2).applyfunc(lambda e: sp.N(e, 40))
    M = (F * B1) ** 3
    M = M.applyfunc(lambda e: sp.N(sp.expand(e), 40))
    off = max(abs(M[0, 1]), abs(M[1, 0]), abs(M[0, 0] - M[1, 1]))
    th_from_R1 = sp.N(R1 ** -2, 30)       # theta_tau^{-2} = R1^2 => theta = R1^{-1} up to sign: compare theta^2
    th_from_Rt = sp.N(Rt ** -1, 30)       # R_tau^2 = theta^-1 => theta = R_tau^-2
    theta1 = sp.N(R1 ** -1, 30); theta2 = sp.N(Rt ** -2, 30)
    print(f"{name}: YB residual {sp.N(max(abs(e) for e in yb), 3)}; (F B1)^3 off-scalar {sp.N(off, 3)}, scalar value {sp.N(M[0,0], 12)};",
          f"theta from R1^2: {sp.N(theta1, 10)}, from R_tau^2: {sp.N(theta2, 10)}, equal: {abs(theta1 - theta2) < sp.Rational(1, 10**20)}")
    return off, abs(theta1 - theta2)
e = sp.exp
xF = e(-3 * sp.pi * sp.I / 5)           # Fibonacci
xYL = e(sp.pi * sp.I / 5)               # Yang-Lee (from Part B)
res = []
res.append(check("Fibonacci   ", 1 / phi, 1 / phi, xF))
res.append(check("Fib mirror  ", 1 / phi, 1 / phi, 1 / xF))
res.append(check("Yang-Lee    ", -phi, -phi, xYL))
res.append(check("YL mirror   ", -phi, -phi, 1 / xYL))
