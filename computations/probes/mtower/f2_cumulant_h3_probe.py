#!/usr/bin/env python3
"""f2_cumulant_h3 probe (epic qou-mtwr, PR #10489, front F2).

Question (items P2/G4, A3).  Is the tower's pair term  z^2 * f(|V_0 V_1|)
(computations/mass_at_3A_proper.py::mass_from_tower_safe, f = -Li_2^q(-x))
the connected two-slot cumulant of the per-slot operator q-Pochhammer

    F(W) = prod_{m>=0} (1 + W q^{-1-2m}),    h ln F(x) = -Li_2^q(-x) = f(x),

on H_3(q) = [3] + [2,1] + [1^3], under the trace the code actually uses?

    C2 = ln w(F(W0) F(W1)) - ln w(F(W0)) - ln w(F(W1)),   W_i in <sigma_i>.

Three trace functionals are live in the code, and the probe treats each:

  J  binding_3A_tower(weight_scheme="jones_wenzl"): V = sum_lam w_lam chi_lam,
     the Ocneanu/Markov trace at convention D (= Lean HeckeMarkov3 markovWeight0/1/2).
  M  mass_endomorphism.additive_wedderburn_volumes (the proton V-hat kept by the
     owner ruling of 2026-11-20): w_sym chi_triv + w_std (z a + b) + w_alt chi_sgn,
     with w = d_q^2/[3]_q! normalised to sum 1.  A trace, NOT a Markov trace.
  P  per_generator_V_hat_3A(weight_scheme="normalized_plancherel"):
     sum_lam omega_lam chi_lam / d_lam, omega = d_q^2 / sum d_q^2.

Results proved here (exact, sympy in Q(q, z) or Q(q, u0, u1)):
  A. For ANY normalised trace w on H_3 and F_i = a_i + b_i sigma_i (every function
     of a slot operator reduces to this by sigma^2 = h sigma + 1):
         w(F0 F1) - w(F0) w(F1) = b0 b1 cov_w,   cov_w = w(s0 s1) - w(s0)^2,
     so C2 = ln(1 + b0 b1 cov_w / (w(F0) w(F1))) EXACTLY, to all orders.
  B. cov_w = 0  <=>  w is the Ocneanu (Markov) trace with z = w(sigma).
     So C2 == 0 for J, and C2 != 0 for M and P.
  C. The code's pair-term argument V0 V1 is NOT what a connected cumulant
     multiplies: C2 depends on the slots only through b0 b1 (the sigma
     coefficients), never through the identity parts that V also carries.

Then (A3) the derived leading coefficients kappa (h C2 = kappa V0 V1 + ...)
are compared with the code's z^2 and with [2]_q^{-2}.  Then (section 5) the
interleaving test: the real proton word alternates sigma_0 and sigma_1; the
code's per-generator grouping replaces it by W0 W1.  Under the Markov trace
the connected part lives entirely in that ordering.

WIP correction: the stopped agent's "normalized Plancherel" contrast took
d_q(2,1) = [3]_q = q^2 + 1 + q^-2.  The code's hook formula
(hecke_characters.dim_q) gives d_q(2,1) = [3]!/([3][1][1]) = [2]_q; checked
numerically below.  Its kappa_P = -105.38 is therefore not the code's number.

Precision: sympy exact; numerics mpmath at COMPUTE_DPS, q0 from load_q_50dps.
No float64 in any reported number.  Nothing fitted; derived coefficients are
reported whatever they give.

Run from the repository root:
    python3 computations/probes/mtower/f2_cumulant_h3_probe.py
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
for p in (COMP, COMP / "substrate", COMP / "hecke"):
    if str(p) not in sys.path:
        sys.path.insert(0, str(p))

import sympy as sp
import mpmath as mp

from _precision import COMPUTE_DPS, set_compute_dps  # noqa: E402

set_compute_dps(COMPUTE_DPS)
from _li_2_q_util import load_q_50dps, li_2_q  # noqa: E402

q, z = sp.symbols("q z", positive=True)
h = q - 1 / q
br = lambda k: sp.simplify((q**k - q**-k) / (q - 1 / q))  # symmetric [k]_q
zD = q**3 / (q**2 + 1)                                    # convention D


def section(t):
    print("\n" + "=" * 78 + "\n" + t + "\n" + "=" * 78)


# ---- H_3(q) Wedderburn model (HoefsmitRep.lean S0, S1; sigma^2 = h sigma + 1) --
S0 = sp.Matrix([[q, 0], [0, -1 / q]])
S1 = sp.Matrix([[-1 / (q**3 + q), 1],
                [(q**4 + q**2 + 1) / (q**2 + 1) ** 2, q**3 / (q**2 + 1)]])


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


def tr_w(x, W):
    """w(x) = W0 chi_(3)(x) + W1 chi_(1^3)(x) + W2 chi_(2,1)(x)."""
    return W[0] * x.t + W[1] * x.s + W[2] * x.M.trace()


# Ocneanu weights (HeckeMarkov3.lean markovWeight0/1/2), free z
OC = (
    (q * z + 1) * (q**3 * z + q * z + 1) / ((q**2 + 1) * (q**4 + q**2 + 1)),
    q**2 * (z - q) * (z * (q**2 + 1) - q**3) / ((q**2 + 1) * (q**4 + q**2 + 1)),
    -q * (z - q) * (q * z + 1) / (q**4 + q**2 + 1),
)
OC_D = tuple(sp.simplify(w.subs(z, zD)) for w in OC)

# code functionals, exact in q
dq = {"3": sp.Integer(1), "111": sp.Integer(1), "21": br(2)}   # hook formula
pl = {k: v**2 for k, v in dq.items()}
plS = sum(pl.values())
w_sym, w_std, w_alt = (sp.simplify(pl[k] / plS) for k in ("3", "21", "111"))
# M: w_sym chi_triv + w_std tr_M + w_alt chi_sgn, tr_M = OC_D
MIX = (sp.simplify(w_sym + w_std * OC_D[0]),
       sp.simplify(w_alt + w_std * OC_D[1]),
       sp.simplify(w_std * OC_D[2]))
# P: sum omega chi / d with integer block dims d = 1, 1, 2
NPL = (w_sym, w_alt, sp.simplify(w_std / 2))
FUNCS = {"J (jones_wenzl = Ocneanu, conv. D)": OC_D,
         "M (mass_endomorphism proton V-hat mixture)": MIX,
         "P (normalized_plancherel, sum w chi/d)": NPL}

# =============================================================================
section("0. Checks: Hecke, braid, weights, d_q(2,1)")
for name, X in (("S0", S0), ("S1", S1)):
    print(f"  {name}^2 - h {name} - 1 = 0 :",
          sp.simplify(X * X - h * X - sp.eye(2)) == sp.zeros(2))
print("  braid S0S1S0 = S1S0S1 :", sp.simplify(S0 * S1 * S0 - S1 * S0 * S1) == sp.zeros(2))
print("  [S0,S1] != 0 :", sp.simplify(S0 * S1 - S1 * S0) != sp.zeros(2))
for nm, W in FUNCS.items():
    print(f"  {nm}: w(1) = {sp.simplify(tr_w(ONE, W))}, "
          f"w(s0) - w(s1) = {sp.simplify(tr_w(SIG0, W) - tr_w(SIG1, W))}")
print("  J: w(s0) - z_D =", sp.simplify(tr_w(SIG0, OC_D) - zD),
      "; sign-block weight at conv. D =", OC_D[1])

q0, q0inv, z0 = load_q_50dps()
h0 = q0 - q0inv
subs0 = {q: sp.Float(str(q0), COMPUTE_DPS + 10)}


def num(e):
    return mp.mpf(str(sp.N(sp.sympify(e).subs(subs0), COMPUTE_DPS + 5)))


try:
    from hecke_characters import dim_q as code_dim_q
    from mass_at_3A_proper import jones_wenzl_weight
    import mass_endomorphism as me
    d21 = mp.mpf(code_dim_q((2, 1), q0))
    print("  code dim_q((2,1), q0) =", mp.nstr(d21, 25),
          "; [2]_q0 =", mp.nstr(q0 + q0inv, 25), "; [3]_q0 =", mp.nstr(q0**2 + 1 + q0inv**2, 25))
    print("    -> d_q(2,1) = [2]_q (WIP used [3]_q; its kappa_P is corrected below)")
    jw = [jones_wenzl_weight(s, q=q0, z=z0) for s in ((3,), (1, 1, 1), (2, 1))]
    print("  max|jones_wenzl_weight - Lean OC_D| at q0 =",
          mp.nstr(max(abs(mp.mpf(a) - num(b)) for a, b in zip(jw, OC_D)), 5))
    print("  max|mass_endomorphism w_* (mp) - exact| =",
          mp.nstr(max(abs(me.w_sym_mp - num(w_sym)), abs(me.w_std_mp - num(w_std)),
                      abs(me.w_alt_mp - num(w_alt))), 5))
    HAVE_CODE = True
except Exception as e:  # pragma: no cover
    print("  code import failed:", repr(e))
    HAVE_CODE = False

# =============================================================================
section("1. Theorem A: exact two-slot covariance for ANY normalised trace")
u0, u1 = sp.symbols("u0 u1")
U = (u0, u1, (1 - u0 - u1) / 2)            # generic normalised trace, w(1) = 1
a0, b0, a1, b1 = sp.symbols("a0 b0 a1 b1")
X0 = ONE.scale(a0) + SIG0.scale(b0)
X1 = ONE.scale(a1) + SIG1.scale(b1)
covU = sp.expand(sp.simplify(tr_w(SIG0 * SIG1, U) - tr_w(SIG0, U) ** 2))
lhs = sp.simplify(tr_w(X0 * X1, U) - tr_w(X0, U) * tr_w(X1, U) - b0 * b1 * covU)
lhs_rev = sp.simplify(tr_w(X1 * X0, U) - tr_w(X0, U) * tr_w(X1, U) - b0 * b1 * covU)
print("  w(X0 X1) - w X0 w X1 - b0 b1 cov_w =", lhs, "   (X1 X0 order:", lhs_rev, ")")
print("  cov_w(u0,u1) =", sp.factor(covU))
print("  => C2 = ln(1 + b0 b1 cov_w / (w(F0) w(F1)))  exactly, all orders.")

section("2. Theorem B: cov_w = 0  <=>  w is Ocneanu with z = w(sigma)")
cov_oc = sp.simplify(tr_w(SIG0 * SIG1, OC) - tr_w(SIG0, OC) ** 2)
print("  Ocneanu family, free z: cov =", cov_oc, " (=> C2 == 0, every z)")
# converse: the 3x3 system (w(1), w(s), w(s0 s1)) -> weights is nonsingular
Msys = sp.Matrix([[1, 1, 2], [q, -1 / q, h], [q**2, q**-2, -1]])
print("  det of (w(1), w(s), w(s0s1)) system =", sp.factor(Msys.det()),
      "(!= 0 for q > 0): a normalised trace with w(s0 s1) = w(s)^2 =: t^2")
print("  satisfies the three Ocneanu equations at z = t, so it IS Ocneanu(t).")

# =============================================================================
section("3. The three code functionals: exact cov, kappa (A3)")
# leading order: ln F(W) = W/h + O(W^2); W_i = g_i sigma_i, V_i = g_i t
#   => h C2 = cov g0 g1 / h = kappa V0 V1,  kappa = cov / (h t^2)
z2 = zD**2
inv22 = 1 / br(2) ** 2
KAP = {}
for nm, W in FUNCS.items():
    t1 = sp.simplify(tr_w(SIG0, W))
    cv = sp.factor(sp.simplify(tr_w(SIG0 * SIG1, W) - t1**2))
    kap = sp.factor(sp.simplify(cv / (h * t1**2)))
    KAP[nm] = kap
    print(f"  {nm}:")
    print(f"     w(sigma) = {sp.factor(t1)} = {mp.nstr(num(t1), 20)}")
    print(f"     cov(s0,s1) = {cv} = {mp.nstr(num(cv), 20)}")
    print(f"     kappa = {kap} = {mp.nstr(num(kap), 20)}")
print("\n  Code weight     z^2       = q^6/(q^2+1)^2 =", mp.nstr(num(z2), 25))
print("  Candidate       [2]_q^-2  = q^2/(q^2+1)^2 =", mp.nstr(num(inv22), 25),
      "  (z^2/[2]^-2 = q^4 =", mp.nstr(num(sp.simplify(z2 / inv22)), 20), ")")
for nm in FUNCS:
    k = num(KAP[nm])
    if k == 0:
        print(f"  kappa[{nm[:1]}] / z^2 = 0")
    else:
        print(f"  kappa[{nm[:1]}] / z^2 = {mp.nstr(k / num(z2), 15)} ;"
              f"  kappa / [2]^-2 = {mp.nstr(k / num(inv22), 15)}")
# scalar non-linearity of f: f(x+y) - f(x) - f(y) = f''(0) x y + ...
f2_exact = -1 / br(2)
xs, ys = mp.mpf("1e-12"), mp.mpf("2e-12")


def f(x):
    return -li_2_q(-x, q0, q0inv)


fd = (f(xs + ys) - f(xs) - f(ys)) / (xs * ys)
print("\n  Joint-slot scalar cross term: f(x+y) - f(x) - f(y) = f''(0) x y + ...,"
      "\n    f''(0) = -1/[2]_q =", mp.nstr(num(f2_exact), 20),
      "; finite difference at x,y ~ 1e-12:", mp.nstr(fd, 20))
print("    (this is non-linearity of f, present for commuting scalars too;"
      " it is not a z^2)")

# =============================================================================
section("4. Numerics at q0: proton slot images, C2 under J, M, P")
print("  q0 =", mp.nstr(q0, 30), "; z0 =", mp.nstr(z0, 30))
WN = {nm: [num(w) for w in W] for nm, W in FUNCS.items()}
S0n = mp.matrix([[q0, 0], [0, -q0inv]])
S1n = mp.matrix([[-1 / (q0**3 + q0), 1],
                 [(q0**4 + q0**2 + 1) / (q0**2 + 1) ** 2, q0**3 / (q0**2 + 1)]])
SN = (S0n, S1n)


class N3:
    def __init__(self, t, s, M):
        self.t, self.s, self.M = t, s, M

    def __mul__(self, o):
        return N3(self.t * o.t, self.s * o.s, self.M * o.M)


def lin(c, d, g):
    """c sigma_g + d."""
    return N3(c * q0 + d, -c * q0inv + d, c * SN[g] + d * mp.eye(2))


def trn(x, W):
    return W[0] * x.t + W[1] * x.s + W[2] * (x.M[0, 0] + x.M[1, 1])


def poch(x):
    return mp.nprod(lambda m: 1 + x * q0 ** (-1 - 2 * m), [0, mp.inf])


def F_of(alpha, beta, g):
    """F(alpha sigma_g + beta) via the spectral projectors of sigma_g."""
    lp, lm = poch(alpha * q0 + beta), poch(-alpha * q0inv + beta)
    s = q0 + q0inv
    Pp = (SN[g] + q0inv * mp.eye(2)) / s
    Pm = (q0 * mp.eye(2) - SN[g]) / s
    return N3(lp, lm, lp * Pp + lm * Pm)


xx = mp.mpf("0.3")
print("  check h ln F(0.3) - f(0.3) =", mp.nstr(h0 * mp.log(poch(xx)) - f(xx), 5))

if HAVE_CODE:
    import mass_at_3A_proper as m3
    word = m3.atom_braid_word_3A(1, 0, include_inter=True)
    # exact word: d / h in {0, -1, -1/2} (sigma - h = sigma^-1); check, then rebuild
    exact_word = []
    dev = mp.mpf(0)
    # Exact classification (F11 audit I7): match d against the three exact candidates
    # r h0, r in {0, -1, -1/2}, at working precision -- no float64 nsimplify.
    _tol = mp.mpf("1e-40")   # the producer word carries d at its 50-dps q (dev 3.9e-50); candidates are 0.1h apart

    def exact_ratio(d):
        hits = [r for r in (sp.Integer(0), sp.Integer(-1), sp.Rational(-1, 2))
                if abs(mp.mpf(d) - num(r) * h0) < _tol]
        assert len(hits) == 1, (d, hits)
        return hits[0]

    for (c, d, g) in word:
        r = exact_ratio(d)
        assert mp.mpf(c) == 1, (c, d, r)
        dev = max(dev, abs(mp.mpf(d) - num(r) * h0))
        exact_word.append((mp.mpf(1), num(r) * h0, g))
    print("  proton word (A=1): gens", [g for *_, g in word])
    print("    d/h =", [str(exact_ratio(d)) for _, d, _ in word],
          "; max|d_code - (d/h) h0| =", mp.nstr(dev, 5))
    # per-generator grouping, as the code does (factors at one generator commute)
    ab = []
    for gi in range(2):
        a_, b_ = mp.mpf(0), mp.mpf(1)
        for (c, d, g) in exact_word:
            if g == gi:
                a_, b_ = a_ * c * h0 + a_ * d + b_ * c, a_ * c + b_ * d
        ab.append((a_, b_))
    print("  grouped slots W_i = alpha_i sigma_i + beta_i:")
    for gi in range(2):
        print(f"    i={gi}: alpha = {mp.nstr(ab[gi][0], 20)}, beta = {mp.nstr(ab[gi][1], 20)}")
    # tie M to the code: mass_endomorphism mixture on these slots
    for nm, W in WN.items():
        V = [trn(lin(ab[i][0], ab[i][1], i), W) for i in range(2)]
        print(f"  {nm[:1]}: V-hat = {mp.nstr(V[0], 20)}, {mp.nstr(V[1], 20)}")
        for eps in ("1", "0.1", "0.01"):
            e = mp.mpf(eps)
            Fs = [F_of(e * ab[i][0], e * ab[i][1], i) for i in range(2)]
            direct = mp.log(trn(Fs[0] * Fs[1], W)) - mp.log(trn(Fs[0], W)) - mp.log(trn(Fs[1], W))
            # closed form of Theorem A: F_i = A_i + B_i sigma_i
            AB = []
            for i in range(2):
                lp, lm = Fs[i].t, Fs[i].s
                Bi = (lp - lm) / (q0 + q0inv)
                AB.append((lp - Bi * q0, Bi))
            covn = trn(N3(q0**2, q0inv**2, S0n * S1n), W) - trn(lin(1, 0, 0), W) ** 2
            closed = mp.log(1 + AB[0][1] * AB[1][1] * covn
                            / (trn(Fs[0], W) * trn(Fs[1], W)))
            print(f"     eps={eps:<4}  C2 = {mp.nstr(direct, 15):>22}"
                  f"   |C2 - closed form| = {mp.nstr(abs(direct - closed), 3)}")
    # code's own V-hat for the proton (M) and code pair term, for scale
    pv = me.additive_wedderburn_volumes_mp(3, me.proton_cross)
    Vm = [trn(lin(ab[i][0], ab[i][1], i), WN["M (mass_endomorphism proton V-hat mixture)"])
          for i in range(2)]
    print("  mass_endomorphism.additive_wedderburn_volumes_mp(3, proton_cross):",
          [mp.nstr(v["full"], 20) for v in pv])
    print("    max|code proton V-hat - M on grouped atom word| =",
          mp.nstr(max(abs(pv[i]["full"] - Vm[i]) for i in range(2)), 5),
          "\n    (proton_cross is mpf(str(float)) at 16 digits: agreement to ~1e-16 ties M to the code)")
    VJ = [trn(lin(ab[i][0], ab[i][1], i), WN["J (jones_wenzl = Ocneanu, conv. D)"])
          for i in range(2)]
    print("  code pair term at J slots: z^2 f(|V0 V1|) =",
          mp.nstr(z0**2 * f(abs(VJ[0] * VJ[1])), 20))

# =============================================================================
section("5. Where the Markov-connected part lives: word ORDER (interleaving)")
if HAVE_CODE:
    # the true element: product in word order (non-commuting sigma_0, sigma_1)
    def word_elt(wd):
        x = N3(mp.mpf(1), mp.mpf(1), mp.eye(2))
        for (c, d, g) in wd:
            x = x * lin(c, d, g)
        return x

    x_true = word_elt(exact_word)
    W0e, W1e = lin(ab[0][0], ab[0][1], 0), lin(ab[1][0], ab[1][1], 1)
    x_grp = W0e * W1e
    for nm, W in WN.items():
        tt, tg = trn(x_true, W), trn(x_grp, W)
        conn = mp.log(abs(tt)) - mp.log(abs(trn(W0e, W))) - mp.log(abs(trn(W1e, W)))
        print(f"  {nm[:1]}: w(word, in order) = {mp.nstr(tt, 20)}"
              f"   w(W0 W1) = {mp.nstr(tg, 20)}")
        print(f"      ln|w(word)| - ln|w W0| - ln|w W1| = {mp.nstr(conn, 20)}")
    # exact symbolic, smallest interleaving: sigma_0 sigma_1 sigma_0 (electron word)
    t3 = sp.factor(sp.simplify(tr_w(SIG0 * SIG1 * SIG0, OC) - tr_w(SIG0, OC) ** 3))
    print("  exact, Ocneanu(z): w(s0 s1 s0) - w(s)^3 =", t3,
          "\n    = z (h z + 1) - z^3 = z(1 + h z - z^2): connected, nonzero at conv. D:",
          mp.nstr(num(t3.subs(z, zD)), 20))
    # Frobenius pairing tau(x^+ x) of the grouped product factorises under J
    WJ = WN["J (jones_wenzl = Ocneanu, conv. D)"]
    lhsF = trn(W1e * W0e * W0e * W1e, WJ)        # (W0 W1)^+ = W1 W0 (real coeffs)
    rhsF = trn(W0e * W0e, WJ) * trn(W1e * W1e, WJ)
    print("  Frobenius tau((W0W1)^+ W0W1) - tau(W0^2) tau(W1^2) [J] =",
          mp.nstr(lhsF - rhsF, 5), "  (factorises: no pair term from tau(x^+ y))")
    xd = N3(mp.mpf(1), mp.mpf(1), mp.eye(2))
    for (c, d, g) in reversed(exact_word):
        xd = xd * lin(c, d, g)
    frob_true = trn(xd * x_true, WJ)
    print("  Frobenius on the true word: tau(x^+ x) =", mp.nstr(frob_true, 20),
          "; tau(W0^2) tau(W1^2) =", mp.nstr(rhsF, 20),
          "; ln ratio =", mp.nstr(mp.log(frob_true / rhsF), 20))

# =============================================================================
section("6. Connectedness of the CODE's pair term (identity slot)")
print("  Theorem A: if W1 = g 1 then b1 = 0 and C2 = 0 for EVERY trace.")
if HAVE_CODE:
    term = z0**2 * f(abs(VJ[0]))
    print("  code pair term with an identity slot (V-hat_1 = w(1) = 1):"
          " z^2 f(|V0|) =", mp.nstr(term, 20), " != 0")
    print("  (live in binding_3A_tower for A >= 2, include_inter=False: the"
          " inter-nucleon generators have empty words, V-hat = 1)")

print("""
VERDICT
  J (binding_3A_tower, Ocneanu conv. D): C2 == 0 exactly, all orders, every z.
  M (proton mass_endomorphism mixture) and P (normalized_plancherel): C2 != 0,
    because those functionals are not Markov (Theorem B); their kappa is
    neither z^2 nor [2]^-2.
  The code's z^2 = w(s0 s1) is the full (disconnected) moment w(s0) w(s1),
    not a cumulant; z^2 f(|V0 V1|) survives an identity slot, so it is not
    connected under any trace.
  Under the Markov trace the only connected two-generator structure is the
    word ORDER (s0 s1 s0 ...), which the per-generator grouping discards.""")
