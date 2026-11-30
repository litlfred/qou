#!/usr/bin/env python3
"""f2_cumulant_h3 probe (epic qou-mtwr, PR #10489): is the tower's pair term a
connected cumulant of the convention-D Markov trace on H_3(q)?

Question (items P2/G4, A3).  With the per-slot operator q-Pochhammer

    F(W) = prod_{m>=0} (1 + W q^{-1-2m})      (so h ln F(x) = -Li_2^q(-x) on scalars)

and the Markov trace tr = sum_lam w_lam chi_lam on H_3(q) = [3] + [2,1] + [1^3]
(the Ocneanu weights `markovWeight0/1/2` of HeckeMarkov3.lean = the
`jones_wenzl_weight` of mass_at_3A_proper.py, checked below), compute

    C2 = ln tr(F(W0) F(W1)) - ln tr F(W0) - ln tr F(W1)

for slot operators W0 in <sigma_0>, W1 in <sigma_1> (raw generators g*sigma_i,
and the V-hat-type images alpha_i sigma_i + beta_i of the code's chain walk),
and extract the coefficient kappa of the pair term,
    h*C2 = kappa * |V0 V1| + higher,   V_i = tr W_i,
to compare with z^2 (the code's weight) and [2]_q^{-2}.

Result in one line: every F(W_i) lies in span{1, sigma_i}, and the Markov
property tr(x (c + d sigma_1)) = tr(x) tr(c + d sigma_1) for x in H_2 makes
tr(F(W0)F(W1)) FACTOR exactly.  C2 = 0 identically, to all orders in the
couplings, in Q(q, z) for every z.  kappa = 0.  The [2,1] block's
non-commutativity is real (S0 S1 != S1 S0) but the weighted sum cancels it.

Precision: sympy exact in Q(q,z); numerics mpmath at COMPUTE_DPS, q from
load_q_50dps.  No float64 in any reported number.  Nothing fitted.
"""
from __future__ import annotations

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
for p in (COMP, COMP / "substrate"):
    if str(p) not in sys.path:
        sys.path.insert(0, str(p))

import sympy as sp
import mpmath as mp

from _precision import COMPUTE_DPS  # noqa: E402

mp.mp.dps = COMPUTE_DPS
from _li_2_q_util import load_q_50dps, li_2_q  # noqa: E402

q, z = sp.symbols("q z", positive=True)
h = q - 1 / q

# ---- H_3(q) blocks (HoefsmitRep.lean S0, S1; sigma^2 = h sigma + 1) ----------
S0 = sp.Matrix([[q, 0], [0, -1 / q]])
S1 = sp.Matrix([[-1 / (q**3 + q), 1],
                [(q**4 + q**2 + 1) / (q**2 + 1) ** 2, q**3 / (q**2 + 1)]])
# Lean weights (HeckeMarkov3.lean markovWeight0/1/2), free Ocneanu parameter z
w0 = (q * z + 1) * (q**3 * z + q * z + 1) / ((q**2 + 1) * (q**4 + q**2 + 1))
w1 = q**2 * (z - q) * (z * (q**2 + 1) - q**3) / ((q**2 + 1) * (q**4 + q**2 + 1))
w2 = -q * (z - q) * (q * z + 1) / (q**4 + q**2 + 1)


class H3:
    """Element of H_3 as its Wedderburn image (triv scalar, sign scalar, 2x2)."""

    def __init__(self, t, s, M):
        self.t, self.s, self.M = t, s, M

    def __mul__(self, o):
        return H3(self.t * o.t, self.s * o.s, self.M * o.M)

    def __add__(self, o):
        return H3(self.t + o.t, self.s + o.s, self.M + o.M)

    def scale(self, c):
        return H3(c * self.t, c * self.s, c * self.M)


ONE = H3(sp.Integer(1), sp.Integer(1), sp.eye(2))
SIG0 = H3(q, -1 / q, S0)
SIG1 = H3(q, -1 / q, S1)


def tr_markov(x, W=(w0, w1, w2)):
    return W[0] * x.t + W[1] * x.s + W[2] * x.M.trace()


def section(t):
    print("\n" + "=" * 78 + "\n" + t + "\n" + "=" * 78)


out_rows = {}

section("0. Checks: Hecke relation, braid, Markov weights")
for name, X in (("S0", S0), ("S1", S1)):
    print(f"  {name}^2 - h {name} - 1 = 0 :",
          sp.simplify(X * X - h * X - sp.eye(2)) == sp.zeros(2))
print("  braid S0S1S0 = S1S0S1 :", sp.simplify(S0 * S1 * S0 - S1 * S0 * S1) == sp.zeros(2))
print("  [S0,S1] != 0 (non-commutative [2,1] block):",
      sp.simplify(S0 * S1 - S1 * S0) != sp.zeros(2))
print("  tr 1 =", sp.simplify(tr_markov(ONE)), "; tr s0 =", sp.simplify(tr_markov(SIG0)),
      "; tr s1 =", sp.simplify(tr_markov(SIG1)),
      "; tr s0s1 =", sp.factor(sp.simplify(tr_markov(SIG0 * SIG1))))

section("1. Exact factorisation in Q(q, z)[a0,b0,a1,b1]")
a0, b0, a1, b1 = sp.symbols("a0 b0 a1 b1")
X0 = ONE.scale(a0) + SIG0.scale(b0)     # any function of W0 in <sigma_0>
X1 = ONE.scale(a1) + SIG1.scale(b1)     # any function of W1 in <sigma_1>
cov = sp.simplify(tr_markov(X0 * X1) - tr_markov(X0) * tr_markov(X1))
cov_rev = sp.simplify(tr_markov(X1 * X0) - tr_markov(X0) * tr_markov(X1))
print("  tr(X0 X1) - tr X0 tr X1 =", cov, "  (for all z)")
print("  tr(X1 X0) - tr X0 tr X1 =", cov_rev)
print("  => C2 = ln[trF0 trF1] - ln trF0 - ln trF1 = 0 EXACTLY, all orders.")
out_rows["exact_cov_markov"] = cov

# Contrast: the same covariance under NON-Markov functionals
print("\n  Contrast (non-Markov functionals; NOT the code's trace):")
dq = {"3": 1, "111": 1, "21": q**2 + 1 + q**-2}           # q-dims (symmetric)
q3f = (1) * (q + 1 / q) * (q**2 + 1 + q**-2)              # [3]_q!
plan = [dq["3"] ** 2 / q3f, dq["111"] ** 2 / q3f, dq["21"] ** 2 / q3f]
Sp = sum(plan)
npl = [sp.simplify(x / Sp) for x in plan]                 # normalized_plancherel
# normalized_plancherel scheme: omega(x) = sum w chi/d  (code's /dim branch)
contrasts = {
    "[2,1] block alone, chi/2": (0, 0, sp.Rational(1, 2)),
    "normalized Plancherel (sum w chi/d)": (npl[0], npl[1], npl[2] / 2),
}
for nm, W in contrasts.items():
    cv = sp.factor(sp.simplify(tr_markov(SIG0 * SIG1, W)
                               - tr_markov(SIG0, W) * tr_markov(SIG1, W)))
    t1 = sp.factor(sp.simplify(tr_markov(SIG0, W)))
    # leading order: h*C2 = h c1^2 cov g0 g1, c1 = 1/h ; V_i = g_i t1
    kap = sp.factor(sp.simplify(cv / (h * t1**2)))
    print(f"    {nm}: cov(s0,s1) = {cv};  kappa = {kap}")
    out_rows["contrast:" + nm] = kap

section("2. Numerics at q0 (mpmath, COMPUTE_DPS = %d)" % COMPUTE_DPS)
q0, q0inv, z0 = load_q_50dps()
h0 = q0 - q0inv
print("  q0 =", mp.nstr(q0, 30), "; z0 =", mp.nstr(z0, 30))

# cross-check Lean weights vs code's jones_wenzl_weight
try:
    from mass_at_3A_proper import jones_wenzl_weight
    jw = {s: jones_wenzl_weight(s, q=q0, z=z0) for s in ((3,), (2, 1), (1, 1, 1))}
    lw = [mp.mpf(sp.N(w.subs({q: sp.Float(str(q0), 60), z: sp.Float(str(z0), 60)}), 60))
          for w in (w0, w1, w2)]
    print("  jones_wenzl (3),(1^3),(2,1) =", [mp.nstr(jw[s], 20) for s in ((3,), (1, 1, 1), (2, 1))])
    print("  Lean w0,w1,w2               =", [mp.nstr(x, 20) for x in lw])
    jw_err = max(abs(jw[(3,)] - lw[0]), abs(jw[(1, 1, 1)] - lw[1]), abs(jw[(2, 1)] - lw[2]))
    print("  max |diff| =", mp.nstr(jw_err, 5),
          "(trivial block <-> sigma eigenvalue q in both)")
except Exception as e:  # pragma: no cover
    print("  jones_wenzl import failed:", e)

W_num = [mp.mpf(sp.N(w.subs({q: sp.Float(str(q0), 80), z: sp.Float(str(z0), 80)}), 80))
         for w in (w0, w1, w2)]
S0n = mp.matrix([[q0, 0], [0, -q0inv]])
S1n = mp.matrix([[-1 / (q0**3 + q0), 1],
                 [(q0**4 + q0**2 + 1) / (q0**2 + 1) ** 2, q0**3 / (q0**2 + 1)]])


def f_poch(x):
    """prod_{m>=0}(1 + x q^{-1-2m}) = exp(-Li_2^q(-x)/h)."""
    return mp.exp(-li_2_q(-x, q0, q0inv) / h0) if x >= 0 else _f_direct(x)


def _f_direct(x):
    return mp.nprod(lambda m: 1 + x * q0 ** (-1 - 2 * m), [0, mp.inf])


def F_of(alpha, beta, Sn):
    """F(alpha*sigma + beta) blockwise via eigenvalues of sigma in {q, -1/q}."""
    lp, lm = f_direct_or(alpha * q0 + beta), f_direct_or(-alpha * q0inv + beta)
    # spectral projectors of sigma: P+ = (sigma + q^-1)/(q + q^-1)
    s = q0 + q0inv
    Pp = (Sn + q0inv * mp.eye(2)) / s
    Pm = (q0 * mp.eye(2) - Sn) / s
    return (lp, lm, lp * Pp + lm * Pm)   # (triv, sign, 2x2)


def f_direct_or(x):
    return _f_direct(x)


def trn(t, s, M):
    return W_num[0] * t + W_num[1] * s + W_num[2] * (M[0, 0] + M[1, 1])


def C2(a0_, b0_, a1_, b1_):
    t0, s0, M0 = F_of(b0_, a0_, S0n)
    t1, s1, M1 = F_of(b1_, a1_, S1n)
    j = trn(t0 * t1, s0 * s1, M0 * M1)
    return mp.log(j) - mp.log(trn(t0, s0, M0)) - mp.log(trn(t1, s1, M1)), M0 * M1 - M1 * M0


# check f_poch identity once
xx = mp.mpf("0.3")
print("  check h ln F(0.3) + Li2q(-0.3) =",
      mp.nstr(h0 * mp.log(_f_direct(xx)) + li_2_q(-xx, q0, q0inv), 5))

print("\n  (a) raw generators W_i = g_i sigma_i:")
for g0, g1 in (("0.01", "0.02"), ("0.1", "0.1"), ("0.5", "0.3")):
    c, comm = C2(0, mp.mpf(g0), 0, mp.mpf(g1))
    print(f"    g=({g0},{g1})  C2 = {mp.nstr(c, 5)}   |[F0,F1]|_[2,1] = "
          f"{mp.nstr(mp.mnorm(comm, 1), 8)}")

print("\n  (b) V-hat-type images W_i = alpha_i sigma_i + beta_i (proton, A=1, H_3):")
try:
    import mass_at_3A_proper as m3
    word = m3.atom_braid_word_3A(1, 0, include_inter=True)
    by = [[], []]
    for (c, d, g) in word:
        if 0 <= g < 2:
            by[g].append((mp.mpf(c), mp.mpf(d)))
    ab = []
    for i in range(2):
        a_, b_ = mp.mpf(0), mp.mpf(1)
        for (c, d) in by[i]:
            a_, b_ = a_ * c * h0 + a_ * d + b_ * c, a_ * c + b_ * d
        ab.append((a_, b_))
    V = [trn(ab[i][0] * q0 + ab[i][1], -ab[i][0] * q0inv + ab[i][1],
             ab[i][0] * (S0n if i == 0 else S1n) + ab[i][1] * mp.eye(2)) for i in range(2)]
    print("    (alpha,beta)_0 =", [mp.nstr(x, 12) for x in ab[0]],
          " (alpha,beta)_1 =", [mp.nstr(x, 12) for x in ab[1]])
    print("    V-hat_0 =", mp.nstr(V[0], 20), " V-hat_1 =", mp.nstr(V[1], 20))
    for eps in ("1", "0.1", "0.01"):
        e = mp.mpf(eps)
        c, comm = C2(e * ab[0][1], e * ab[0][0], e * ab[1][1], e * ab[1][0])
        print(f"    coupling eps={eps}: C2 = {mp.nstr(c, 5)}   |[F0,F1]|_[2,1] = "
              f"{mp.nstr(mp.mnorm(comm, 1), 8)}")
    out_rows["V"] = V
except Exception as e:  # pragma: no cover
    print("    V-hat route failed:", repr(e))
    V = None

section("3. Coefficient comparison (A3)")
z0sq = z0**2
br2 = 1 / (q0 + q0inv) ** 2
print("  derived kappa (Markov cumulant)   = 0   (exact, Q(q,z))")
print("  z^2 = q^6/(q^2+1)^2               =", mp.nstr(z0sq, 25))
print("  [2]_q^-2 = q^2/(q^2+1)^2          =", mp.nstr(br2, 25))
print("  ratio z^2 / [2]^-2 = q^4          =", mp.nstr(z0sq / br2, 25))
for nm in contrasts:
    k = out_rows["contrast:" + nm]
    kv = sp.N(k.subs(q, sp.Float(str(q0), 60)), 25)
    print(f"  contrast kappa [{nm}] = {k} = {kv}")

section("4. Connectedness of the CODE's pair term")
print("  C2 vanishes when W1 = g*1 for ANY trace (F(g) is a scalar): connected.")
if V is not None:
    vi = abs(V[0])
    term = z0sq * (-li_2_q(-vi, q0, q0inv))
    print("  code pair term z^2 f(|V0 * 1|) with identity slot (V-hat_1 = tr 1 = 1):")
    print("    = z^2 * (-Li2q(-|V0|)) =", mp.nstr(term, 20), " != 0  -> NOT connected")
print("\nVERDICT: kappa = 0 exactly (Markov factorisation, all orders, every z);")
print("the code's z^2 * f(|V_i V_j|) is not the Markov cumulant of the operator")
print("q-Pochhammer, and is not connected (survives an identity slot).")
