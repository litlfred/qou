"""Stage 2, exact (see PREREGISTRATION.md, prediction P4).

Delta sigma_1 = d/d kappa0 (sigma_{3/2} - sigma_{1/2}) at kappa0 = 0 from the two tree
Compton graphs of a Dirac particle with Pauli vertex
  Gamma^mu(q) = gamma^mu + (i kappa0 / 2M) sigma^{mu nu} q_nu,
computed exactly in sympy: explicit Dirac matrices, the initial states fixed (photon along +z
with helicity +1, electron along -z with spin +-1/2 on z), final electron spins summed by
sum_s u u-bar = p-slash' + M and final photon polarisations by -g_{mu nu} (the amplitude is
gauge invariant). The angular integral over c = cos(theta) is done exactly. Units M = 1,
e = 1 (alpha = 1/(4 pi)). Compared with Pascalutsa-Holstein-Vanderhaeghen (2004) Eq. 12.
No measured value; no floating point.
"""
import sympy as sp

r, c, k0 = sp.symbols('r c kappa0', positive=True)   # r = sqrt(s)
x = (r**2 - 1) / 2                                     # s = 1 + 2x
w = (r**2 - 1) / (2*r); E = (r**2 + 1) / (2*r)
sn = sp.sqrt(1 - c**2)
I = sp.I
Z = sp.zeros(2)
s0 = sp.eye(2); sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -I], [I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])


def blk(a, b, cc, d):
    return sp.Matrix(sp.BlockMatrix([[a, b], [cc, d]]))


G = [blk(s0, Z, Z, -s0)] + [blk(Z, s, -s, Z) for s in (sx, sy, sz)]
eta = [1, -1, -1, -1]


def slash(p):
    return sum((G[m]*eta[m]*p[m] for m in range(4)), sp.zeros(4))


SIG = [[(I/2)*(G[m]*G[n] - G[n]*G[m]) for n in range(4)] for m in range(4)]


def Gam(mu, q):  # Gamma^mu(q), q upper-index photon momentum INTO the vertex
    t = sum((SIG[mu][n]*eta[n]*q[n] for n in range(4)), sp.zeros(4))
    return G[mu] + (I*k0/2)*t


k = [w, 0, 0, w]; p = [E, 0, 0, -w]
kp = [w, w*sn, 0, w*c]; pp = [E, -w*sn, 0, -w*c]
mk = [-v for v in kp]
eps = [0, -1/sp.sqrt(2), -I/sp.sqrt(2), 0]          # helicity +1 along +z (upper index)
epsL = [eta[m]*eps[m] for m in range(4)]             # lower index
Ss = (slash([p[i]+k[i] for i in range(4)]) + sp.eye(4)) / (r**2 - 1)
Pu = [p[i]-kp[i] for i in range(4)]
uu = sp.expand(Pu[0]**2 - Pu[1]**2 - Pu[2]**2 - Pu[3]**2)
Su = (slash(Pu) + sp.eye(4)) / (uu - 1)
epsGam = sum((Gam(m, k)*epsL[m] for m in range(4)), sp.zeros(4))
g0 = G[0]


def spinor(chi):
    sp3 = -w*sz                                      # sigma . p for p along -z
    up = chi*sp.sqrt(E+1); lo = sp3*chi/sp.sqrt(E+1)
    return sp.Matrix([up[0], up[1], lo[0], lo[1]])


def msq(chi):
    u = spinor(chi)
    ubar = u.H*g0
    tot = 0
    for mu in range(4):
        A = Gam(mu, mk)*Ss*epsGam + epsGam*Su*Gam(mu, mk)      # amplitude with eps'*_mu stripped
        Abar = g0*A.H*g0
        val = (ubar*Abar*(slash(pp) + sp.eye(4))*A*u)[0]
        tot += -eta[mu]*val                                    # -g_{mu mu} contraction
    return tot


diff = msq(sp.Matrix([1, 0])) - msq(sp.Matrix([0, 1]))         # J_z = 3/2 minus J_z = 1/2
lin = sp.diff(diff, k0).subs(k0, 0)
lin = sp.simplify(sp.expand(lin))
print("odd-in-sin(theta) part vanishes:", sp.simplify(lin.subs(c, c) - lin.subs(sn, -sn)) == 0)
integrand = sp.simplify(lin / (64*sp.pi**2*r**2))              # dsigma/dOmega, kappa0-linear part
sig = sp.simplify(2*sp.pi*sp.integrate(integrand, (c, -1, 1)))
alpha = 1/(4*sp.pi)
xs = sp.symbols('x', positive=True)
ratio = sp.simplify((sig / (2*sp.pi*alpha**2/x)).subs(r, sp.sqrt(1 + 2*xs)))
bracket = 6 - 2*xs/(1+2*xs)**2 - (2 + 3/xs)*sp.log(1+2*xs)
print("re-derived Delta sigma_1 / (2 pi alpha^2 / x) =", ratio)
print("minus Eq. 12 bracket, simplified:", sp.simplify(sp.expand_log(ratio - bracket, force=True)))
