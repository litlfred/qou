#!/usr/bin/env python3
"""Exact symbolic checks behind the nu_q derivation-options memo (bean qou-0nqs).

Audit: docs/audits/2026-11-30-qns-nu-q-derivation-options.md

All arithmetic is symbolic (sympy), no floating point. Each check prints PASS or
FAIL and the script exits non-zero on any FAIL.

Checks
  C1  Euclidean Nelson / Cole-Hopf identity (1-D): if (rho, u) solve
        rho_t + (rho u)_x = 0,
        u_t + u u_x = 2A d/dx( (sqrt rho)_xx / sqrt rho )
      with A = -mu^2 (the Euclidean sign of the Bohm term), then
        w = u - mu (log rho)_x
      solves the viscous Burgers equation w_t + w w_x = mu w_xx exactly,
      and rho_t + (rho w)_x = -mu rho_xx.
  C2  Real-time sign A = +mu^2: no shift w = u + s mu (log rho)_x (s = +-1)
      turns the system into Burgers with viscosity +-mu.
  C3  The corpus Q_q coefficient 1/2 hbar_q^2 = 2A_abs fixes mu = hbar_q/2
      (positive root), i.e. the viscosity of C1 is nu_q.
  C4  Jackson q-difference truncation: on x^n the backward Jackson quotient
      (f(x) - f(x/q)) / (x - x/q) equals sum_{k<n} (1-h)^k x^{n-1} with
      h = hbar_q, whose h-linear coefficient is -n(n-1)/2, i.e.
      D^- = d/dx - (1/2) h x d^2/dx^2 + O(h^2).
  C5  1-D random walk with step hbar_q at speed c_q: D = l*c/2 = 1/(2q),
      which equals nu_q * c_q (the physical-layer viscosity nuPhys).
  C6  Corpus q-heat equation d_t u = -Delta_q u with t in Planck-step units
      t_P = q/(q-1): in the Reeb parameter tau = t * t_P the diffusion
      coefficient is 1/t_P = hbar_q, which is 2 nu_q (not nu_q).
  C7  Madelung normalisation of J hbar psi_t = -(a/2) psi_xx: m = hbar^2/a,
      Bohm coefficient a/2, Nelson D = a/(2 hbar). The corpus's
      q-Schroedinger (a = hbar_q) gives m = hbar_q, D = 1/2; the Madelung
      block's Q_q (a = hbar_q^2) gives m = 1, D = hbar_q/2.
"""
import sys
import sympy as sp

fails = 0


def report(name, ok, detail=""):
    global fails
    print(f"{'PASS' if ok else 'FAIL'}  {name}  {detail}")
    if not ok:
        fails += 1


x = sp.Symbol("x", real=True)
mu = sp.Symbol("mu", positive=True)
r = sp.Function("rho")(x)
u = sp.Function("u")(x)
bohm = sp.diff(sp.diff(sp.sqrt(r), x, 2) / sp.sqrt(r), x)


def w_residual(A, s, kappa):
    """Residual of w_t + w w_x - kappa w_xx for w = u + s mu (log rho)_x."""
    rt = -sp.diff(r * u, x)
    ut = -u * sp.diff(u, x) + 2 * A * bohm
    w = u + s * mu * sp.diff(sp.log(r), x)
    wt = ut + s * mu * sp.diff(rt / r, x)
    return sp.simplify(wt + w * sp.diff(w, x) - kappa * sp.diff(w, x, 2)), rt, w


# C1
res, rt, w = w_residual(-mu**2, -1, mu)
dens = sp.simplify(rt + sp.diff(r * w, x) + mu * sp.diff(r, x, 2))
report("C1 Euclidean Cole-Hopf: w=u-mu(log rho)' is Burgers(nu=mu)", res == 0 and dens == 0)

# C2
ok2 = all(w_residual(mu**2, s, k * mu)[0] != 0 for s in (1, -1) for k in (1, -1))
report("C2 real-time sign: no shift gives Burgers(+-mu)", ok2)

# C3
q = sp.Symbol("q", positive=True)
hq = 1 - 1 / q
e = sp.Symbol("e", positive=True)  # q = 1 + e, q > 1
sol = sp.solve(sp.Eq(sp.Rational(1, 2) * hq.subs(q, 1 + e) ** 2, 2 * mu**2), mu)
report("C3 1/2 hbar_q^2 = 2 mu^2, mu>0, q>1  =>  mu = hbar_q/2", len(sol) == 1 and sp.simplify(sol[0] - (hq / 2).subs(q, 1 + e)) == 0, str(sol))

# C4
h = sp.Symbol("h")
ok4 = True
for n in range(1, 9):
    qq = 1 / (1 - h)  # q with hbar_q = h
    jack = sp.simplify((x**n - (x / qq) ** n) / (x - x / qq))
    series = sp.expand(sum((1 - h) ** k for k in range(n)) * x ** (n - 1))
    lin = sp.expand(series).coeff(h, 1)
    ok4 &= sp.simplify(jack - series) == 0 and sp.simplify(lin + sp.Rational(n * (n - 1), 2) * x ** (n - 1)) == 0
report("C4 backward Jackson = d/dx - (h/2) x d2/dx2 + O(h^2) on x^1..x^8", ok4)

# C5
cq = 1 / (q - 1)
D1 = hq * cq / 2
report("C5 random walk D = hbar_q c_q / 2 = 1/(2q) = nu_q c_q", sp.simplify(D1 - 1 / (2 * q)) == 0 and sp.simplify(D1 - (hq / 2) * cq) == 0)

# C6
tP = q / (q - 1)
report("C6 q-heat eq. in Reeb time: D = 1/t_P = hbar_q = 2 nu_q", sp.simplify(1 / tP - hq) == 0 and sp.simplify(1 / tP - 2 * (hq / 2)) == 0)

# C7 Madelung normalisation. J hbar psi_t = -(a/2) psi_xx with psi = R e^{JS/hbar}
# gives the Hamilton-Jacobi equation S_t + (a/(2 hbar^2)) S_x^2 - (a/2) R_xx/R = 0,
# so m = hbar^2/a, the Bohm coefficient is a/2, and Nelson's D = hbar/(2m) = a/(2 hbar).
tt = sp.Symbol("t", real=True)
a, hb = sp.symbols("a hbar", positive=True)
R = sp.Function("R")(x, tt)
S = sp.Function("S")(x, tt)
psi = R * sp.exp(sp.I * S / hb)
eq = sp.expand(sp.simplify((sp.I * hb * sp.diff(psi, tt) + a / 2 * sp.diff(psi, x, 2)) * sp.exp(-sp.I * S / hb)))
real_part = sp.expand(-R * sp.diff(S, tt) + a / 2 * (sp.diff(R, x, 2) - R * sp.diff(S, x) ** 2 / hb**2))
imag_part = sp.expand(hb * sp.diff(R, tt) + a / (2 * hb) * (2 * sp.diff(R, x) * sp.diff(S, x) + R * sp.diff(S, x, 2)))
ok7 = sp.simplify(eq - (real_part + sp.I * imag_part)) == 0
# corpus normalisations
m_jet = sp.simplify(hb**2 / hb)      # rem:schrodinger-jet-coaction, H = -1/2 hbar_q Delta
m_mad = sp.simplify(hb**2 / hb**2)   # rem:madelung-fluid, Q = -hbar_q^2/2 ...
ok7 &= m_jet == hb and m_mad == 1
ok7 &= sp.simplify(hb / (2 * m_jet) - sp.Rational(1, 2)) == 0 and sp.simplify(hb / (2 * m_mad) - hb / 2) == 0
report("C7 Madelung normalisation: jet-coaction a=hbar_q -> m=hbar_q, D=1/2; Madelung block a=hbar_q^2 -> m=1, D=hbar_q/2", ok7)

# C8 Intrinsic stochastic route (owner 2026-11-30: "q-PV = NT kinetic route ... need
# something more intrinsic"). Two-site exclusion generator U (rates p right, r left) obeys
# U^2 = (p+r)U and the Hecke/braid relation for sigma' = Q - (Q+1)U/(p+r) iff Q = p/r.
# The corpus convention sigma^2 = (q - q^{-1})sigma + 1 (eigenvalues q, -q^{-1}) is
# sigma = sigma'/q with Q = q^2. Column sums of sigma are q, so T = sigma/q is the unique
# probability-conserving normalisation, and it is entrywise >= 0 exactly when p/r = q^2:
# right hop with prob 1, left hop with prob q^{-2}, stay with prob 1 - q^{-2}.
# Lattice current j = s(eta_x - eta_{x+1}) + a(eta_x + eta_{x+1} - 2 eta_x eta_{x+1}),
# s = (p+r)/2, a = (p-r)/2, exactly: so the bare Burgers viscosity is s and drift 2a.
from sympy import kronecker_product as kp
qq = sp.Symbol("q", positive=True)
pr, rr = sp.Integer(1), qq**-2
U2 = sp.zeros(4, 4)  # basis 00, 01, 10, 11; column-stochastic generator is -U2
U2[1, 2] = -pr; U2[2, 2] = pr; U2[2, 1] = -rr; U2[1, 1] = rr
Qh = qq**2
sig_p = Qh * sp.eye(4) - (Qh + 1) / (pr + rr) * U2
sig = sig_p / qq
ok8 = sp.simplify(sig * sig - (qq - 1 / qq) * sig - sp.eye(4)) == sp.zeros(4, 4)
T = sp.simplify(sig / qq)
ok8 &= all(sp.simplify(sum(T[:, j]) - 1) == 0 for j in range(4))
ok8 &= sp.simplify(T[1, 2] - 1) == 0 and sp.simplify(T[2, 1] - qq**-2) == 0 and sp.simplify(T[1, 1] - (1 - qq**-2)) == 0
S1 = kp(sig, sp.eye(2)); S2 = kp(sp.eye(2), sig)
ok8 &= sp.simplify(S1 * S2 * S1 - S2 * S1 * S2) == sp.zeros(8, 8)
e0, e1 = sp.symbols("eta0 eta1")
ss, aa = (pr + rr) / 2, (pr - rr) / 2
j_exact = pr * e0 * (1 - e1) - rr * e1 * (1 - e0)
ok8 &= sp.expand(j_exact - (ss * (e0 - e1) + aa * (e0 + e1 - 2 * e0 * e1))) == 0
ok8 &= sp.simplify(ss - (1 + qq**-2) / 2) == 0 and sp.simplify(2 * aa - (1 - qq**-2)) == 0
report("C8 Hecke (corpus conv.) = ASEP p/r=q^2; sigma/q stochastic; bare nu=(1+q^-2)/2, drift 1-q^-2", ok8)

sys.exit(1 if fails else 0)
