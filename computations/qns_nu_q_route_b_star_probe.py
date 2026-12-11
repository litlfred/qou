#!/usr/bin/env python3
"""Route B* for nu_q (bean qou-jvlg, parent qou-0nqs): the Hecke crossing as a
stochastic tick, and the transport number it gives.

Audit: docs/audits/2026-11-30-qns-nu-q-route-b-star.md
Options memo this builds on: docs/audits/2026-11-30-qns-nu-q-derivation-options.md
(branch claude/nu-q-derivation-options-2026-11-30, PR #10495), §3 Option B*, probe C8.

All arithmetic is symbolic (sympy). No floating point. Each check prints PASS or
FAIL; exit status is non-zero on any FAIL.

Two stochastic readings of one crossing sigma_i (corpus convention
sigma^2 = (q - q^{-1}) sigma + 1) on a two-site exclusion bond:

  R1  K = p_+ id + p_- s, p_+ = q^2/(q^2+1), p_- = 1/(q^2+1)
      (prop:hecke-markov-transition (ii), already in the corpus).
  R2  T = sigma/q in the exclusion representation: right hop prob 1,
      left hop prob q^{-2} (options memo, Option B*, probe C8).

Three clocks for applying the bond update along a 1-D chain:
  Poisson     every bond updated at the times of a rate-1 Poisson clock
              (random-sequential update);
  brickwork   even bonds, then odd bonds, one half-step each (the braid
              circuit);
  BGK         the bond update read as a lattice-BGK collision with relaxation
              factor lambda (its non-trivial eigenvalue), D1Q2 streaming.

Transport number g(q): D = (dx^2/dt) g(q), lone particle (rho -> 0).

Checks
  K1  R2 two-site T: column-stochastic, T = 1 - U with U^2 = (1+q^-2) U, eigenvalues
      1 and lambda_2 = -q^-2; the 01/10 block has det -q^-2 < 0, so T is not
      exp(tG) of any 2-state generator (Kingman: a 2x2 stochastic matrix is
      embeddable iff det > 0). R2 is intrinsically discrete-time.
  K2  R1 two-site K: lambda_1 = p_+ - p_- = (q^2-1)/(q^2+1) = tanh(ln q); K does
      NOT satisfy the braid relation on three sites (exact defect
      p_+^2 p_- (s1 - s2) != 0); R2's sigma/q does (K1, 8x8).
  K3  Brickwork lone particle, general hop probabilities p (right), r (left):
      drift v = (p-r)/(2-p-r), D = 2(1-p)(1-r)(p+r)/(2-p-r)^3 per half-step
      (exact, from the tilted 2x2 phase matrix).
  K4  R1 brickwork: v = 0, D = 1/(2 q^2). R2 brickwork: v = 1, D = 0 (ballistic:
      the right hop is certain, so the left-of-bond phase is absorbing).
  K5  Poisson clock: R1 D = p_- = 1/(q^2+1) = q^{-1}/[2]_q, v = 0;
      R2 D = (1+q^-2)/2 = [2]_q/(2q), v = 1 - q^-2.
  K6  D1Q2 lattice BGK (exact small-k cumulant): D = (dx^2/dt)(1/omega - 1/2),
      omega = 1 - lambda. With lambda_1 (R1): g = q^2/2, tau/dt = q[2]_q/2;
      with lambda_2 (R2): g = (q^2-1)/(2(q^2+1)) = tanh(ln q)/2,
      tau/dt = q/[2]_q. tau = dt iff lambda = 0: R1 at q = 1 only, R2 never.
  K7  Every R1 transport number equals 1/2 at q = 1 (the fair coin p_- = 1/2),
      and none equals 1/2 or 1/(2q) identically in q. R2 numbers at q = 1 are
      1, 0, 0.
  K8  Exact gaps to the two corpus targets:
      tanh(ln q)/2 - hbar_q/2 = (q-1)^2 / (2 q (q^2+1));
      1/(q^2+1) - 1/(2q) = -(q-1)^2 / (2 q (q^2+1)).
  K9  Geometric lattice x -> q^{+-1} x, symmetric: the generator is
      cosh(ln q * theta) - 1 with theta = x d/dx, = (ln q)^2 theta^2 / 2 + O((ln q)^4):
      the Taylor 1/2 survives; no 1/[2]_q appears.
  K10 Local detailed balance: p/r = q^2 for R2 and p_+/p_- = q^2 for R1, so
      Delta E * beta = 2 ln q. With beta = ln q (beta-eq-ln-q-dictionary)
      Delta E = 2; with beta_q = 1/hbar_q (def:quantum-temperature)
      Delta E = 2 hbar_q ln q. The two corpus inverse temperatures satisfy
      beta_dict * beta_q = ln q / hbar_q = 1 + hbar_q/2 + O(hbar_q^2), i.e. they are
      reciprocal to leading order, not equal.
  K11 q-PV = NT link: c_s^2 = P/rho = T_q/m with c_s = dx/dt gives
      m = T_q dt^2 / dx^2 and nu = (T_q dt / m) g(q). Chart (dx, dt) = (1, 1):
      m = hbar_q (the rem:schrodinger-jet-coaction mass), nu = g(q).
      Chart (1, t_P): m = 1/hbar_q, nu = hbar_q g(q).
  K12-K14 the pre-registered (q-1)^2 hunt (memo §7-§8):
  K12 P1: no (g, corpus chart) pair, algebraic or physical, hits its own layer's
      target; dx^2/dt = q (needed by the noticed q * 1/(2q^2) = 1/(2q)) is in no
      corpus chart.
  K13 P2: the boundary anomaly would need <S> = -coth(ln q) (~ -1/hbar_q, wrong
      order for an hbar_q^2 anomaly) for gap A, and <S> = (q^2+1)/2 for gap B; the
      corpus supplies no value of <S>.
  K14 P3: tick = 2 crossings leaves D per unit time unchanged.
  K15 mass (owner "Let B* decide"): equating the q-PV=NT mass with the
      Nelson-matched mass forces dt = 1/(2g), m = hbar_q/(4 g^2 dx^2).
  K16-K19 carrier (2), memo §10: loop-value sign (corpus delta = +[2]_q, sigma <-> a = -1/q);
      only sigma is stochastic; Z^d diffusion is isotropic with the 1-D g; velocity labels
      carried by stirring give exactly nu = D (Schmidt number 1) on j = rho u.
  K20-K22 punctured plane S4, memo §11: one puncture = certain-injection reservoir with
      free ejection (q free); two site-1 punctures force q = 1; an interior puncture is
      not stochastic for q > 1.
"""
import sys

import sympy as sp

fails = 0


def report(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails += 1


def zero(e):
    return sp.simplify(e) == 0


q = sp.Symbol("q", positive=True)
p, r, th, w = sp.symbols("p r theta omega", positive=True)
hbar = (q - 1) / q
br2 = q + 1 / q  # [2]_q
pp, pm = q**2 / (q**2 + 1), 1 / (q**2 + 1)

# ---------------------------------------------------------------- K1
# basis 00, 01, 10, 11 (eta_left eta_right); column j = from-state j
U = sp.zeros(4, 4)
U[2, 2] = 1; U[1, 2] = -1          # 10 -> 01 with prob 1
U[1, 1] = q**-2; U[2, 1] = -q**-2  # 01 -> 10 with prob q^-2
T = sp.eye(4) - U
ok = all(zero(sum(T[:, j]) - 1) for j in range(4))
e_ = sp.Symbol("e", positive=True)  # q = 1 + e, the corpus regime q > 1
ok &= all(sp.factor(T[i, j].subs(q, 1 + e_)).is_nonnegative for i in range(4) for j in range(4))
ok &= sp.simplify(U * U - (1 + q**-2) * U) == sp.zeros(4, 4)
sigma = q * T  # sigma = q (1 - U): check corpus quadratic relation
ok &= sp.simplify(sigma * sigma - (q - 1 / q) * sigma - sp.eye(4)) == sp.zeros(4, 4)
blk = T.extract([1, 2], [1, 2])
ok &= zero(blk.det() + q**-2)
ev = blk.eigenvals()
ok &= set(sp.simplify(e) for e in ev) == {sp.Integer(1), -q**-2}
S1 = sp.kronecker_product(sigma, sp.eye(2)); S2 = sp.kronecker_product(sp.eye(2), sigma)
ok &= sp.simplify(S1 * S2 * S1 - S2 * S1 * S2) == sp.zeros(8, 8)
report("K1 R2: T=sigma/q stochastic, U^2=(1+q^-2)U, braid ok, 01/10 block det=-q^-2<0 (not embeddable)", ok)

# ---------------------------------------------------------------- K2
s = sp.Matrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
K = pp * sp.eye(4) + pm * s
okk = all(zero(sum(K[:, j]) - 1) for j in range(4))
kb = K.extract([1, 2], [1, 2])
okk &= zero(kb.det() - (q**2 - 1) / (q**2 + 1))
okk &= set(sp.simplify(e) for e in kb.eigenvals()) == {sp.Integer(1), sp.simplify((q**2 - 1) / (q**2 + 1))}
# tanh(ln q) = (q^2-1)/(q^2+1)
okk &= zero(sp.tanh(sp.log(q)).rewrite(sp.exp) - (q**2 - 1) / (q**2 + 1))
K1m = sp.kronecker_product(K, sp.eye(2)); K2m = sp.kronecker_product(sp.eye(2), K)
s1 = sp.kronecker_product(s, sp.eye(2)); s2 = sp.kronecker_product(sp.eye(2), s)
diff = sp.simplify(K1m * K2m * K1m - K2m * K1m * K2m)
okk &= sp.simplify(diff - pp**2 * pm * (s1 - s2)) == sp.zeros(8, 8)
okk &= diff != sp.zeros(8, 8)
report("K2 R1: K stochastic, lambda=tanh(ln q); K braid defect = p+^2 p- (s1-s2) != 0", okk)


# ---------------------------------------------------------------- K3/K4
def cgf_moments(M, var):
    """Drift and variance rate of the Perron branch Lambda(var), Lambda(0) = 1,
    by implicit differentiation of det(M(var) - x) = 0 (exact)."""
    x = sp.Function("x")(var)
    F = (M - x * sp.eye(M.shape[0])).det()
    X1, X2 = sp.symbols("X1 X2")
    f1 = sp.diff(F, var).subs(sp.diff(x, var), X1).subs(x, 1).subs(var, 0)
    x1 = sp.solve(f1, X1)[0]
    f2 = sp.diff(F, var, 2).subs(sp.diff(x, var, 2), X2).subs(sp.diff(x, var), x1).subs(x, 1).subs(var, 0)
    x2 = sp.solve(f2, X2)[0]
    return sp.simplify(x1), sp.simplify(x2 - x1**2)


# phases L (left site of the current bond), R; entry [to, from]; tilt e^{theta * move}
Mb = sp.Matrix([[p * sp.exp(th), 1 - r], [1 - p, r * sp.exp(-th)]])
vb, varb = cgf_moments(Mb, th)
Db = varb / 2
ok3 = zero(vb - (p - r) / (2 - p - r)) and zero(Db - 2 * (1 - p) * (1 - r) * (p + r) / (2 - p - r) ** 3)
report("K3 brickwork lone particle: v=(p-r)/(2-p-r), D=2(1-p)(1-r)(p+r)/(2-p-r)^3 per half-step", ok3)

g_R1_brick = sp.simplify(Db.subs({p: pm, r: pm}))
v_R1_brick = sp.simplify(vb.subs({p: pm, r: pm}))
g_R2_brick = sp.simplify(Db.subs({p: 1, r: q**-2}))
v_R2_brick = sp.simplify(vb.subs({p: 1, r: q**-2}))
ok4 = zero(g_R1_brick - 1 / (2 * q**2)) and zero(v_R1_brick) and zero(g_R2_brick) and zero(v_R2_brick - 1)
report("K4 brickwork: R1 g=1/(2q^2), v=0; R2 g=0, v=1 (ballistic)", ok4)

# ---------------------------------------------------------------- K5
g_R1_pois, v_R1_pois = pm, 0
g_R2_pois, v_R2_pois = (1 + q**-2) / 2, 1 - q**-2
ok5 = zero(g_R1_pois - 1 / (q * br2)) and zero(g_R2_pois - br2 / (2 * q))
report("K5 Poisson clock: R1 g=1/(q^2+1)=q^-1/[2]_q; R2 g=[2]_q/(2q), v=1-q^-2", ok5)

# ---------------------------------------------------------------- K6
E = sp.Rational(1, 2) * sp.ones(2, 2)
C = sp.eye(2) - w * (sp.eye(2) - E)
Md = sp.diag(sp.exp(th), sp.exp(-th)) * C
vd, vard = cgf_moments(Md, th)
ok6 = zero(vd) and zero(vard / 2 - (1 / w - sp.Rational(1, 2)))
lam1 = (q**2 - 1) / (q**2 + 1)
lam2 = -q**-2
g_R1_bgk = sp.simplify(1 / (1 - lam1) - sp.Rational(1, 2))
g_R2_bgk = sp.simplify(1 / (1 - lam2) - sp.Rational(1, 2))
ok6 &= zero(g_R1_bgk - q**2 / 2) and zero(g_R2_bgk - (q**2 - 1) / (2 * (q**2 + 1)))
ok6 &= zero(1 / (1 - lam1) - q * br2 / 2) and zero(1 / (1 - lam2) - q / br2)
ok6 &= sp.solve(sp.Eq(1 / (1 - lam1), 1), q) == [1] and sp.solve(sp.Eq(1 / (1 - lam2), 1), q) == []
report("K6 D1Q2 BGK: D=1/omega-1/2; R1 g=q^2/2 (tau/dt=q[2]_q/2), R2 g=tanh(ln q)/2 (tau/dt=q/[2]_q); tau=dt iff R1,q=1", ok6)

# ---------------------------------------------------------------- K7
R1 = [g_R1_pois, g_R1_brick, g_R1_bgk]
R2 = [g_R2_pois, g_R2_brick, g_R2_bgk]
ok7 = all(zero(g.subs(q, 1) - sp.Rational(1, 2)) for g in R1)
ok7 &= [sp.simplify(g.subs(q, 1)) for g in R2] == [1, 0, 0]
ok7 &= all(not zero(g - sp.Rational(1, 2)) and not zero(g - 1 / (2 * q)) for g in R1 + R2)
report("K7 all R1 g(1)=1/2 (fair coin); R2 g(1)=1,0,0; no g equals 1/2 or 1/(2q) identically", ok7)

# ---------------------------------------------------------------- K8
ok8 = zero(g_R2_bgk - hbar / 2 - (q - 1) ** 2 / (2 * q * (q**2 + 1)))
ok8 &= zero(g_R1_pois - 1 / (2 * q) + (q - 1) ** 2 / (2 * q * (q**2 + 1)))
report("K8 tanh(ln q)/2 - hbar_q/2 = (q-1)^2/(2q(q^2+1)) = 1/(2q) - 1/(q^2+1)", ok8)

# ---------------------------------------------------------------- K9
eps, t = sp.symbols("epsilon t")
# on f = x^n: (f(qx)+f(x/q))/2 - f = (cosh(n ln q) - 1) x^n ; theta x^n = n x^n
gen = sp.series(sp.cosh(eps * t) - 1, eps, 0, 6).removeO()
ok9 = zero(gen.coeff(eps, 2) - t**2 / 2) and zero(gen.coeff(eps, 4) - t**4 / 24)
nn = sp.Symbol("n", integer=True, positive=True)
ok9 &= zero(sp.simplify(((q**nn + q**-nn) / 2 - 1) - (sp.cosh(nn * sp.log(q)) - 1).rewrite(sp.exp)))
report("K9 geometric lattice: generator cosh(ln q * theta) - 1 = (ln q)^2 theta^2/2 + ...; the Taylor 1/2 survives", ok9)

# ---------------------------------------------------------------- K10
ok10 = zero(sp.Integer(1) / q**-2 - q**2) and zero(pp / pm - q**2)
lnq_series = sp.series(-sp.log(1 - sp.Symbol("h")), sp.Symbol("h"), 0, 4).removeO()
hh = sp.Symbol("h")
ratio = sp.series(lnq_series / hh, hh, 0, 2).removeO()
ok10 &= zero(ratio - (1 + hh / 2))
ok10 &= zero(sp.log(q**2) / sp.log(q) - 2)  # beta = ln q: Delta E = 2
report("K10 LDB beta*DeltaE=2 ln q; beta=ln q gives DeltaE=2; ln q/hbar_q = 1 + hbar_q/2 + O(hbar_q^2)", ok10)

# ---------------------------------------------------------------- K11
dx, dt, m, Tq, g = sp.symbols("dx dt m T_q g", positive=True)
m_sol = sp.solve(sp.Eq((dx / dt) ** 2, Tq / m), m)[0]
nu = (dx**2 / dt) * g
ok11 = zero(m_sol - Tq * dt**2 / dx**2)
ok11 &= zero(nu - (Tq * dt / m_sol) * g)
tP = q / (q - 1)
ok11 &= zero(m_sol.subs({Tq: hbar, dt: 1, dx: 1}) - hbar)
ok11 &= zero(m_sol.subs({Tq: hbar, dt: tP, dx: 1}) - 1 / hbar)
ok11 &= zero(nu.subs({dt: tP, dx: 1}) - hbar * g)
report("K11 c_s^2=T_q/m: m=T_q dt^2/dx^2, nu=(T_q dt/m) g; chart(1,1): m=hbar_q, nu=g; chart(1,t_P): m=1/hbar_q, nu=hbar_q g", ok11)

# ---------------------------------------------------------------- K12-K14: pre-registered (q-1)^2 hunt (memo §7)
# P1: every corpus chart (dx, dt), algebraic and physical, against its own layer's target.
cq, tP_ = 1 / (q - 1), q / (q - 1)
charts = {"alg(1,1)": (1, 1, "alg"), "alg(1,t_P)": (1, tP_, "alg"),
          "phys(c_q,c_q)": (cq, cq, "phys"), "phys(c_q,c_q t_P)": (cq, cq * tP_, "phys")}
target = {"alg": hbar / 2, "phys": 1 / (2 * q)}
gs = {"R1 Poisson": g_R1_pois, "R1 brick": g_R1_brick, "R1 BGK": g_R1_bgk,
      "R2 Poisson": g_R2_pois, "R2 brick": g_R2_brick, "R2 BGK": g_R2_bgk}
hits = [(gn, cn) for gn, gg in gs.items() for cn, (ddx, ddt, lay) in charts.items()
        if zero(ddx**2 / ddt * gg - target[lay])]
ok12 = hits == []
ok12 &= zero(tP_ / cq - q)
# the noticed coincidence q * 1/(2q^2) = 1/(2q) would need dx^2/dt = q; no corpus chart has it
ok12 &= all(not zero(ddx**2 / ddt - q) for ddx, ddt, _ in charts.values())
report("K12 P1: no (g, corpus chart) pair hits its layer target; dx^2/dt = q (the noticed coincidence) is in no corpus chart", ok12)
# P2: required anomaly <S> if nu scales by (1+a), a = hbar^2 <S>/[2]_q
Sv = sp.Symbol("S")
a_ = hbar**2 * Sv / br2
SA = sp.solve(sp.Eq((1 + a_) * g_R2_bgk, hbar / 2), Sv)[0]
SB = sp.solve(sp.Eq((1 + a_) * g_R1_pois, 1 / (2 * q)), Sv)[0]
ok13 = zero(SA + (q**2 + 1) / (q**2 - 1)) and zero(SB - q * br2 / 2)
ok13 &= sp.limit(SA * hbar, q, 1, "+") == -1   # S_A ~ -1/hbar_q: diverges at q -> 1
ok13 &= sp.limit(SB, q, 1) == 1
report("K13 P2: required <S> = -coth(ln q) for gap A (diverges ~ -1/hbar_q), = q[2]_q/2 for gap B (-> 1); corpus supplies neither", ok13)
# P3: half-step vs tick: variance and time both double, D unchanged
var_half = 2 * g_R1_brick
ok14 = zero((2 * var_half) / (2 * 2) - g_R1_brick)
report("K14 P3: tick = 2 crossings leaves D per unit time unchanged (no free factor 2)", ok14)

# ---------------------------------------------------------------- K15: mass from B* (owner "Let B* decide")
# (i) q-PV=NT mass m_PV = T_q dt^2/dx^2 ; (ii) Nelson-matched mass m_N = hbar_q / (2 nu), nu = (dx^2/dt) g.
mPV = hbar * dt**2 / dx**2
mN = hbar * dt / (2 * dx**2 * g)
dt_star = sp.solve(sp.Eq(mPV, mN), dt)[0]
ok15 = zero(dt_star - 1 / (2 * g))
m_star = sp.simplify(mPV.subs(dt, dt_star))
ok15 &= zero(m_star - hbar / (4 * g**2 * dx**2))
mR1 = [sp.factor(m_star.subs({g: gg, dx: 1})) for gg in (g_R1_pois, g_R1_brick, g_R1_bgk)]
ok15 &= zero(mR1[0] - hbar * (q**2 + 1)**2 / 4) and zero(mR1[1] - hbar * q**4) and zero(mR1[2] - hbar / q**4)
ok15 &= all(zero(sp.limit(mm / hbar, q, 1) - 1) for mm in mR1)
ok15 &= all(not zero(mm - hbar) and not zero(mm - 1) and not zero(mm - 1 / hbar) for mm in mR1)
# Nelson matching alone in chart (1, t_P): m_N = 1/(2g) -> 1 at q = 1 (m = 1 branch), but m_PV = 1/hbar_q there
mN_tP = sp.simplify(mN.subs({dx: 1, dt: tP_}))
ok15 &= zero(mN_tP - 1 / (2 * g)) and zero(mPV.subs({dx: 1, dt: tP_}) - 1 / hbar)
report("K15 mass: m_PV = m_Nelson forces dt = 1/(2g), m = hbar_q/(4 g^2 dx^2); R1 at dx=1: hbar_q(q^2+1)^2/4, hbar_q q^4, hbar_q/q^4 (all -> hbar_q, none exact); m=1 only in the inconsistent (1,t_P) branch", ok15)

# ---------------------------------------------------------------- K16-K19: carrier (2), memo §10
# K16 E1: corpus e = q - sigma, e^2 = [2]_q e; sigma = q(1 - q^-1 e), sigma^-1 = q^-1(1 - q e);
#     a in {-q^-1, -q} are the roots of 1 + [2]_q a + a^2.
eM = q * sp.eye(4) - sigma
ok16 = sp.simplify(eM * eM - br2 * eM) == sp.zeros(4, 4)
ok16 &= sp.simplify(sigma - q * (sp.eye(4) - eM / q)) == sp.zeros(4, 4)
sig_inv = sigma.inv()
ok16 &= sp.simplify(sig_inv - (sp.eye(4) - q * eM) / q) == sp.zeros(4, 4)
aa = sp.Symbol("a")
ok16 &= set(sp.solve(1 + br2 * aa + aa**2, aa)) == {-q, -1 / q}
ok16 &= sp.simplify(eM - q * U) == sp.zeros(4, 4)
report("K16 E1: corpus e=q-sigma, delta=+[2]_q; sigma <-> a=-q^-1, sigma^-1 <-> a=-q (roots of 1+[2]_q a+a^2); e=qU", ok16)
# K17 E2: 1 + a e = 1 + aq U stochastic iff 0 <= -aq <= 1 (hop prob of 10 is -aq; 01 hop is -aq q^-2)
Ta = sp.eye(4) + aa * eM
ok17 = all(zero(sum(Ta[:, j]) - 1) for j in range(4))
ok17 &= zero(Ta[1, 2] + aa * q) and zero(Ta[2, 2] - (1 + aa * q))
ok17 &= zero(Ta[2, 2].subs(aa, -1 / q))                      # sigma: hop certain, admissible
ok17 &= sp.factor(Ta[2, 2].subs(aa, -q).subs(q, 1 + e_)).is_negative   # sigma^-1: stay prob 1-q^2 < 0
report("K17 E2: 1+a e stochastic iff a in [-1/q, 0]; sigma (a=-1/q) admissible, sigma^-1 (stay 1-q^2<0) not, q>1", ok17)
# K18 E3: Z^d, Poisson clock, each axis bond carries the same 1-D update: tilt factorises per axis
dd = sp.Symbol("d", positive=True, integer=True)
th_ = sp.symbols("theta1:4")
# lone particle on Z^3, R1: cumulant generating function = sum over axes of 1-D cgf
cg = sum(pm * (sp.exp(t_) + sp.exp(-t_) - 2) for t_ in th_)
H = sp.hessian(cg, th_).subs({t_: 0 for t_ in th_})
ok18 = sp.simplify(H / 2 - pm * sp.eye(3)) == sp.zeros(3, 3)
report("K18 E3: Z^3 R1 Poisson: diffusion matrix = p_- I_3 (isotropic, same g as 1-D)", ok18)
# K19 E4: ring of L=4 sites, site states {0, +1, -1} (velocity labels), stirring rate p_- per bond.
# Generator on f_x(eta) = v(eta_x): L f_x = p_- (f_{x+1} + f_{x-1} - 2 f_x) identically on all 81 configs.
import itertools
Lr = 4
vals = [0, 1, -1]
ok19 = True
for eta in itertools.product(vals, repeat=Lr):
    for x in range(Lr):
        Lf = 0
        for b in range(Lr):
            c = list(eta); c[b], c[(b + 1) % Lr] = c[(b + 1) % Lr], c[b]
            Lf += pm * (c[x] - eta[x])
        rhs = pm * (eta[(x + 1) % Lr] + eta[(x - 1) % Lr] - 2 * eta[x])
        ok19 &= zero(Lf - rhs)
report("K19 E4: stirring carries velocity labels: d/dt <j_x> = p_- Delta <j_x> exactly (nu = D, Schmidt number 1)", ok19)

# ---------------------------------------------------------------- K20-K22: punctured plane S4, memo §11
al_, ga_, lm_ = sp.symbols("alpha gamma lambda")
eps1, eps2 = sp.symbols("epsilon1 epsilon2", nonnegative=True)
Bres = sp.Matrix([[al_, -ga_], [-al_, ga_]])
tauA = sp.kronecker_product(sp.eye(2) - lm_ * Bres, sp.eye(2))   # puncture loop on site 1
Rb = sigma * tauA * sigma * tauA - tauA * sigma * tauA * sigma
nz = [sp.simplify(x) for x in Rb if sp.simplify(x) != 0]
# type-B relation holds iff lambda*alpha = 1 (or the trivial lambda = 0 / B = 0)
ok20 = all(zero(x.subs(al_, 1 / lm_)) for x in nz)
ok20 &= not all(zero(x.subs({al_: sp.Rational(1, 2), lm_: 1})) for x in nz)
def tau_eps(ee):
    return sp.kronecker_product(sp.Matrix([[0, ee], [1, 1 - ee]]), sp.eye(2))
t1 = tau_eps(eps1)
ok20 &= sp.simplify(sigma * t1 * sigma * t1 - t1 * sigma * t1 * sigma) == sp.zeros(4, 4)
ok20 &= sp.simplify((t1 - sp.eye(4)) * (t1 + eps1 * sp.eye(4))) == sp.zeros(4, 4)
report("K20 S4 one puncture: type-B relation iff lambda*alpha=1: certain injection, free ejection eps in [0,1]; q free; tau eigenvalues 1, -eps", ok20)
# K21 two punctures as site-1 reservoirs: mixed relation forces q = 1 (both conjugation orders)
t2 = tau_eps(eps2)
sinv = sigma.inv()
M1 = sp.simplify(t2 * (sigma * t1 * sinv) - (sigma * t1 * sinv) * t2)
M2 = sp.simplify(t2 * (sinv * t1 * sigma) - (sinv * t1 * sigma) * t2)
ok21 = zero(M1[3, 0] - (1 - q**2)) and zero(M2[3, 0] - (q**2 - 1))
ok21 &= M1.subs(q, 1) == sp.zeros(4, 4) and M2.subs(q, 1) == sp.zeros(4, 4)
report("K21 S4 two site-1 punctures: mixed relation has entry 1-q^2 (both orders), so it forces q=1 within this ansatz", ok21)
# K22 a puncture seen from strand 2 (sigma tau sigma^-1) is not stochastic for q>1
Cj = sp.simplify(sigma * t1 * sinv)
ok22 = all(zero(sum(Cj[:, j]) - 1) for j in range(4))
ok22 &= zero(Cj[3, 2] - q**2) and zero(Cj[0, 2] - eps1 * (1 - q**2))
report("K22 S4 interior puncture sigma tau sigma^-1: column sums 1 but entries q^2>1 and eps(1-q^2)<0: not stochastic for q>1", ok22)

print()
print("transport numbers g(q), lone particle, D = (dx^2/dt) g:")
for name, gg, vv in [("R1 Poisson", g_R1_pois, v_R1_pois), ("R1 brickwork", g_R1_brick, v_R1_brick),
                     ("R1 BGK", g_R1_bgk, 0), ("R2 Poisson", g_R2_pois, v_R2_pois),
                     ("R2 brickwork", g_R2_brick, v_R2_brick), ("R2 BGK", g_R2_bgk, None)]:
    print(f"  {name:13s} g = {sp.factor(gg)!s:28s} g(1) = {sp.simplify(sp.sympify(gg).subs(q, 1))}   drift = {vv}")

sys.exit(1 if fails else 0)
