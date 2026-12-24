"""Stage 2, fully symbolic (PREREGISTRATION.md, prediction P4: identically in x).

Same physics as dgdh_stage2_exact.py, organised so that no square root appears: the lab
frame (electron at rest, M = 1), the initial electron as the density matrix
(p-slash + 1)(1 + gamma5 S-slash)/2 with spin S along the photon axis, the final electron
summed by p-slash' + 1, the final photon by -g_{mu nu}. With x = omega/M the outgoing photon
energy is omega' = x/(1 + x(1 - c)), c = cos(theta), so the integrand is a rational function
of x, c and sin(theta) (reduced by sin^2 = 1 - c^2), and the angular integral is done in closed
form with x symbolic. Units e = 1 (alpha = 1/(4 pi)). No measured value; no floating point.
"""
import sympy as sp

x = sp.symbols('x', positive=True)
c, k0, sn = sp.symbols('c kappa0 sn', real=True)
I = sp.I
Z = sp.zeros(2)
s0 = sp.eye(2); sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -I], [I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])


def blk(a, b, cc, d):
    return sp.Matrix(sp.BlockMatrix([[a, b], [cc, d]]))


G = [blk(s0, Z, Z, -s0)] + [blk(Z, s, -s, Z) for s in (sx, sy, sz)]
G5 = I*G[0]*G[1]*G[2]*G[3]
eta = [1, -1, -1, -1]


def slash(p):
    return sum((G[m]*eta[m]*p[m] for m in range(4)), sp.zeros(4))


SIG = [[(I/2)*(G[m]*G[n] - G[n]*G[m]) for n in range(4)] for m in range(4)]


def Gam(mu, q):  # Gamma^mu(q), q = photon momentum INTO the vertex (upper index)
    return G[mu] + (I*k0/2)*sum((SIG[mu][n]*eta[n]*q[n] for n in range(4)), sp.zeros(4))


wp = x / (1 + x*(1 - c))                         # Compton: omega'
p = [1, 0, 0, 0]; k = [x, 0, 0, x]
kp = [wp, wp*sn, 0, wp*c]
pp = [p[i] + k[i] - kp[i] for i in range(4)]
mk = [-v for v in kp]
eps = [0, -1/sp.sqrt(2), -I/sp.sqrt(2), 0]       # helicity +1 along +z
epsL = [eta[m]*eps[m] for m in range(4)]
epsGam = sum((Gam(m, k)*epsL[m] for m in range(4)), sp.zeros(4))
Ss = (slash([p[i] + k[i] for i in range(4)]) + sp.eye(4)) / (2*x)          # s - 1 = 2x
Pu = [p[i] - kp[i] for i in range(4)]
Su = (slash(Pu) + sp.eye(4)) / (-2*wp)                                      # u - 1 = -2 omega'
S = [0, 0, 0, 1]
rho_spin = (slash(p) + sp.eye(4)) * G5 * slash(S) / 2   # S-linear part of the initial density
g0 = G[0]


def reduce_sn(e):
    P = sp.Poly(sp.expand(e), sn)
    return sp.expand(sum(cf*(1 - c**2)**(m[0]//2)*sn**(m[0] % 2) for m, cf in P.terms()))


tot = 0
for mu in range(4):
    A = Gam(mu, mk)*Ss*epsGam + epsGam*Su*Gam(mu, mk)
    Abar = g0*A.H*g0
    d = sp.diff((slash(pp) + sp.eye(4))*A*rho_spin*Abar, k0).subs(k0, 0)
    tot += -eta[mu]*d.trace()
# sigma_{3/2} - sigma_{1/2}: the S-linear part, counted twice (S -> -S flips its sign)
num, den = sp.fraction(sp.cancel(sp.together(2*tot)))
num, den = reduce_sn(num), reduce_sn(den)
assert den.coeff(sn, 1) == 0
print("sin-odd part vanishes:", sp.expand(num.coeff(sn, 1)) == 0)
msq = sp.cancel(num.coeff(sn, 0) / den)
dsig = msq / (64*sp.pi**2) * (wp/x)**2           # lab-frame dsigma/dOmega, M = 1
integral = sp.integrate(sp.apart(sp.cancel(dsig*64*sp.pi**2), c), (c, -1, 1))
sig = 2*sp.pi*integral/(64*sp.pi**2)
alpha = 1/(4*sp.pi)
ratio = sp.simplify(sig / (2*sp.pi*alpha**2/x))
bracket = 6 - 2*x/(1+2*x)**2 - (2 + 3/x)*sp.log(1+2*x)
print("re-derived Delta sigma_1 / (2 pi alpha^2/x) =", ratio)
# log(-(2x+1)) from the c-integral is log(2x+1) + i pi for x > 0; expand_log(force) and the
# positivity of x put both sides on the principal branch
diff = sp.simplify(sp.expand_log(sp.expand(ratio - bracket), force=True).subs(
    sp.log(-2*x - 1), sp.log(2*x + 1) + I*sp.pi))
print("minus PHV Eq. 12, simplified:", diff)
