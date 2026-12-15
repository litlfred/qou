"""Generate QOU/StandardModel/ComptonHelicityTrace.lean (basis-free form).

Computes, in exact sympy, the kappa_0-linear helicity-difference trace of tree Compton
scattering with a Pauli vertex inside the Clifford algebra Cl(1,3) itself: every element is
written in the 16 ordered monomials g_S of the generators, products use the Clifford
relations only, and the trace of a monomial other than 1 is zero. It then writes a Lean file
that states each intermediate element in those coordinates and closes the final identity by
linear_combination with the sympy quotients modulo i^2 + 1, sn^2 + c^2 - 1 and
w(1 + x(1 - c)) - x. Exact arithmetic only.

Usage: python3 gen_compton_trace_lean.py OUT.lean
"""
import sys
import sympy as sp

x, c, sn, w, i = sp.symbols('x c sn w i')
ETA = [1, -1, -1, -1]


def mulmono(s, t):
    seq = [k for k in range(4) if s >> k & 1] + [k for k in range(4) if t >> k & 1]
    sign = 1
    while True:
        done = True
        for j in range(len(seq) - 1):
            if seq[j] > seq[j + 1]:
                seq[j], seq[j + 1] = seq[j + 1], seq[j]; sign = -sign; done = False; break
            if seq[j] == seq[j + 1]:
                sign *= ETA[seq[j]]; del seq[j:j + 2]; done = False; break
        if done:
            break
    return sign, sum(1 << k for k in seq)


TABLE = {(s, t): mulmono(s, t) for s in range(16) for t in range(16)}


def cl(d):
    v = [sp.Integer(0)] * 16
    for k, a in d.items():
        v[k] = sp.sympify(a)
    return v


def mul(u, v):
    r = [sp.Integer(0)] * 16
    for s in range(16):
        if u[s] == 0:
            continue
        for t in range(16):
            if v[t] == 0:
                continue
            sg, k = TABLE[(s, t)]
            r[k] += sg * u[s] * v[t]
    return [sp.expand(e) for e in r]


def add(*us): return [sp.expand(sum(z)) for z in zip(*us)]
def sm(a, u): return [sp.expand(a * e) for e in u]
def sub(u, v): return add(u, sm(-1, v))
def M(*us):
    r = us[0]
    for u in us[1:]:
        r = mul(r, u)
    return r


ONE = cl({0: 1})
G = [cl({1 << k: 1}) for k in range(4)]
def sl(p0, p1, p2, p3): return add(sm(p0, G[0]), sm(-p1, G[1]), sm(-p2, G[2]), sm(-p3, G[3]))
def cm(a, b): return sub(mul(a, b), mul(b, a))

G5 = sm(i, M(G[0], G[1], G[2], G[3]))
Ss = add(sl(1 + x, 0, 0, x), ONE)
Su = add(sl(1 - w, -w * sn, 0, -w * c), ONE)
P = add(sl(1 + x - w, -w * sn, 0, x - w * c), ONE)
rho = M(add(sl(1, 0, 0, 0), ONE), G5, sl(0, 0, 0, 1))
E0 = sl(0, -1, -i, 0); E0c = sl(0, -1, i, 0)
kS = sl(x, 0, 0, x); mkS = sl(-w, -w * sn, 0, -w * c)
E1 = cm(E0, kS); E1c = cm(E0c, kS)
um1, sm1 = -2 * w, 2 * x
T4 = 0; data = {}
for mu in range(4):
    V0 = G[mu]; C1 = cm(V0, mkS)
    A0 = add(sm(um1, M(V0, Ss, E0)), sm(sm1, M(E0, Su, V0)))
    A1 = add(sm(um1, add(M(C1, Ss, E0), M(V0, Ss, E1))), sm(sm1, add(M(E1, Su, V0), M(E0, Su, C1))))
    B0 = add(sm(um1, M(E0c, Ss, V0)), sm(sm1, M(V0, Su, E0c)))
    B1 = add(sm(um1, add(M(E1c, Ss, V0), M(E0c, Ss, C1))), sm(sm1, add(M(V0, Su, E1c), M(C1, Su, E0c))))
    X0 = M(P, A0, rho); X1 = M(P, A1, rho)
    t1 = mul(X1, B0)[0]; t0 = mul(X0, B1)[0]
    T4 += -ETA[mu] * (-t1 + t0)
    data[mu] = dict(C1=C1, A0=A0, A1=A1, B0=B0, B1=B1, X0=X0, X1=X1, t1=t1, t0=t0)
T4 = sp.expand(T4)
rels = [i**2 + 1, sn**2 + c**2 - 1, w * (1 + x * (1 - c)) - x]
q, r = sp.reduced(T4, rels, i, sn, w, x, c, order='lex')
target = sp.expand(-128 * (x - w) * (w**2 + 2 * w * x**2 + w * x - 2 * x**2))
assert sp.expand(r - target) == 0, sp.factor(r)
print("T4 reduces to -128 (x-w)(w^2+2wx^2+wx-2x^2) * tau(1)", file=sys.stderr)

# ---------------------------------------------------------------- Lean emission
def S(e): return sp.sstr(sp.expand(e)).replace('**', '^')
NAMES = ['g0', 'g1', 'g2', 'g3']
def word(k):
    idx = [j for j in range(4) if k >> j & 1]
    if not idx:
        return "(1 : A)"
    out = f"C.{NAMES[idx[-1]]}"
    for j in reversed(idx[:-1]):
        out = f"C.{NAMES[j]} * {out}"
    return "(" + out + ")"
def EV(v): return "E (K := K) C " + " ".join(f"({S(e)})" for e in v)
AV = " ".join(f"a{k}" for k in range(16)); BV = " ".join(f"b{k}" for k in range(16))
coef = [[] for _ in range(16)]
for s_ in range(16):
    for t in range(16):
        sg, k = TABLE[(s_, t)]
        coef[k].append(("-" if sg < 0 else "") + f"a{s_} * b{t}")
CS = ["(" + " + ".join(cc).replace("+ -", "- ") + ")" for cc in coef]
RULES = ("MinkowskiClifford.sq0', MinkowskiClifford.sq1', MinkowskiClifford.sq2', "
         "MinkowskiClifford.sq3', MinkowskiClifford.a10', MinkowskiClifford.a20', "
         "MinkowskiClifford.a30', MinkowskiClifford.a21', MinkowskiClifford.a31', "
         "MinkowskiClifford.a32', C.sq0, C.sq1, C.sq2, C.sq3, C.a10, C.a20, C.a30, C.a21, "
         "C.a31, C.a32")
ALG = "simp only [E_mul, E_add, E_sub, E_smul]; apply E_congr <;> ring"
ARGS = "(i x c sn w : K)"; A_ = "i x c sn w"
out = []; o = out.append
o(r"""/-
  Tree Compton scattering with a Pauli vertex: the polarised squared amplitude as an identity in
  any algebra with the Cl(1,3) relations and a cyclic trace. No matrix representation is used.

  Algebra. `C : MinkowskiClifford A` is four elements g⁰ … g³ of a `K`-algebra `A` with
  (g⁰)² = 1, (gᵏ)² = −1 and gᵃgᵇ = −gᵇgᵃ for a ≠ b (the relation gᵃgᵇ + gᵇgᵃ = 2ηᵃᵇ with
  η = diag(1, −1, −1, −1); `QOU.QFTMath.Clifford.CliffordFamily` is the same data with η general).
  `τ : A → K` is additive, `K`-homogeneous and cyclic, τ(ab) = τ(ba), and 2 is a non-zero-divisor in `K`. Every element
  met below is a `K`-combination `E C a₀ … a₁₅` of the sixteen ordered monomials g_S; `E_mul`
  is the multiplication rule that the Clifford relations force on those coordinates, and
  `trace_E` says τ(E a) = a₀ · τ(1), because every monomial other than 1 anticommutes with
  some generator whose square is ±1. The statements hold in every such algebra; the monomials
  are a spanning set used in the proofs, not a basis assumed of `A`.

  Kinematics. Electron of mass 1 at rest, p = (1,0,0,0); photon in k = (x,0,0,x) with circular
  polarisation ε = (0,−1,−i,0) (√2 times the helicity +1 vector); photon out
  k' = (w, w·sn, 0, w·c); electron out p' = p + k − k'. The ring elements satisfy i² = −1,
  sn² = 1 − c² and w(1 + x(1 − c)) = x (Compton's relation ω' = ω/(1 + ω(1 − cos θ)) with
  x = ω, w = ω'). The vertex is Γ^μ(q) = g^μ − (κ₀/4)[g^μ, q̸] (that is g^μ + (iκ₀/2)σ^{μν}q_ν
  with σ^{μν} = (i/2)[g^μ, g^ν]), q the photon momentum into the vertex; the sign convention is
  the one in which κ₀ > 0 is a positive Pauli moment. With the cleared propagator numerators
  Ss = p̸ + k̸ + 1, Su = p̸ − k̸' + 1 and denominators s − 1 = 2x, u − 1 = −2w, the amplitude is
  A^μ/((s − 1)(u − 1)) with
    A^μ = (u−1)·Γ^μ(−k') Ss ε̸Γ(k) + (s−1)·ε̸Γ(k) Su Γ^μ(−k'),
  and A0, A1 are its κ₀⁰ and κ₀¹ parts (A1 with the factor −1/4 taken out); B0, B1 are the
  same for the Dirac adjoint (products reversed, ε → ε*, and the Pauli part with the opposite
  sign). ρ = (p̸ + 1)γ⁵S̸ with γ⁵ = i g⁰g¹g²g³ and S = (0,0,0,1) is u ū(S) − u ū(−S), the
  initial spin along +z minus along −z, so with ε of helicity +1 the difference is
  J_z = 3/2 minus J_z = 1/2 (a labelling convention, checked in the probe, not proved here).
  P = p̸' + 1 sums the final electron spin, and −g_{μν} sums the final photon polarisation.

  Results. `T4_eq`: T4 = −128 (x − w)(w² + 2wx² + wx − 2x²) · τ(1). In the Dirac matrix
  representation τ(1) = 4. `T4_cleared`: under Compton's relation, with y = 1 + x(1 − c),
  that value times y³ is 128 x⁵(1 − c)(2c²x − 2cx − 3c + 1), so (τ(1) = 4)
  T4/(8(2x)²(2w)²) · (w/x)² = 4 f(x, c) with f the integrand of
  `QOU.Transcendental.StandardModel.ComptonHelicityAngular`.

  `ward_A0` … `ward_B1`: contracting the photon index with k' gives zero between the on-shell
  projectors, part by part in κ₀ (gauge invariance of the amplitude). That is the hypothesis under
  which the transverse polarisation sum may be replaced by −g_{μν}.

  Named inputs, not proved here: the tree Feynman rules with the Pauli vertex, the identification
  of the trace with the spin sum, the completeness step from the Ward identity to the −g_{μν}
  polarisation sum, and the lab-frame cross section dσ/dΩ = (e⁴/64π²)(ω'/ω)²|M|², which with
  e² = 4πα turns 2π∫f dc into PHV 2004 Eq. 12. No measured value appears.

  Ring-first: any commutative ring `K` with 2 a non-zero-divisor, no fractions, no order.
  Generated by `computations/probes/anomalous_moment_dgdh/gen_compton_trace_lean.py`.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU.StandardModel.ComptonHelicityTrace

/-- Four generators with the Cl(1,3) relations, η = diag(1, −1, −1, −1). -/
structure MinkowskiClifford (A : Type*) [Ring A] where
  /-- The generators. -/
  g0 : A
  g1 : A
  g2 : A
  g3 : A
  sq0 : g0 * g0 = 1
  sq1 : g1 * g1 = -1
  sq2 : g2 * g2 = -1
  sq3 : g3 * g3 = -1
  a10 : g1 * g0 = -(g0 * g1)
  a20 : g2 * g0 = -(g0 * g2)
  a30 : g3 * g0 = -(g0 * g3)
  a21 : g2 * g1 = -(g1 * g2)
  a31 : g3 * g1 = -(g1 * g3)
  a32 : g3 * g2 = -(g2 * g3)

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (C : MinkowskiClifford A)

namespace MinkowskiClifford
theorem sq0' (z : A) : C.g0 * (C.g0 * z) = z := by rw [← mul_assoc, C.sq0, one_mul]
""")
for k in (1, 2, 3):
    o(f"theorem sq{k}' (z : A) : C.g{k} * (C.g{k} * z) = -z := by rw [← mul_assoc, C.sq{k}, neg_one_mul]")
for (p_, q_) in [(1, 0), (2, 0), (3, 0), (2, 1), (3, 1), (3, 2)]:
    o(f"theorem a{p_}{q_}' (z : A) : C.g{p_} * (C.g{q_} * z) = -(C.g{q_} * (C.g{p_} * z)) := by\n  rw [← mul_assoc, C.a{p_}{q_}, neg_mul, mul_assoc]")
o("end MinkowskiClifford\n")
o("/-- The element with coordinates `a` in the ordered monomials g_S (S read as a bit mask). -/\n"
  f"def E ({AV} : K) : A :=\n  " + " +\n    ".join(f"a{k} • {word(k)}" for k in range(16)) + "\n")
o(f"""/-- The product rule forced by the Clifford relations. -/
theorem E_mul ({AV} {BV} : K) :
    E (K := K) C {AV} * E C {BV} =
      E C {" ".join(CS)} := by
  simp only [E, add_mul, mul_add, smul_mul_smul_comm, mul_assoc, one_mul, mul_one, mul_neg, neg_neg,
    {RULES}]
  module

theorem E_add ({AV} {BV} : K) :
    E (K := K) C {AV} + E C {BV} = E C {" ".join(f"(a{k} + b{k})" for k in range(16))} := by
  simp only [E]; module

theorem E_sub ({AV} {BV} : K) :
    E (K := K) C {AV} - E C {BV} = E C {" ".join(f"(a{k} - b{k})" for k in range(16))} := by
  simp only [E]; module

theorem E_smul (t {AV} : K) :
    t • E (K := K) C {AV} = E C {" ".join(f"(t * a{k})" for k in range(16))} := by
  simp only [E]; module

theorem E_congr {{{AV} {BV} : K}} {" ".join(f"(h{k} : a{k} = b{k})" for k in range(16))} :
    E (K := K) C {AV} = E C {BV} := by
  subst_vars; rfl

theorem one_eq : (1 : A) = E (K := K) C 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 := by
  simp only [E]; module
""")
for k in range(4):
    v = " ".join("1" if j == (1 << k) else "0" for j in range(16))
    o(f"theorem g{k}_eq : C.g{k} = E (K := K) C {v} := by\n  simp only [E]; module\n")
o("""/-- A trace kills anything that anticommutes with an element squaring to a unit ±1. -/
theorem trace_eq_zero_of_anticomm (τ : A → K) (hadd : ∀ a b : A, τ (a + b) = τ a + τ b)
    (hsmul : ∀ (t : K) (a : A), τ (t • a) = t * τ a) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (h2 : IsLeftRegular (2 : K)) (Γ m : A) (e : K) (he : e * e = 1)
    (hΓ : Γ * Γ = algebraMap K A e) (hm : Γ * m = -(m * Γ)) : τ m = 0 := by
  have h1 := hτ Γ (Γ * m)
  have hl : Γ * (Γ * m) = e • m := by
    rw [← mul_assoc, hΓ, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  have hr : Γ * m * Γ = -(e • m) := by
    rw [hm, neg_mul, mul_assoc, hΓ, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  rw [hl, hr, ← neg_smul, hsmul, hsmul] at h1
  have h3 : 2 * τ m = 2 * 0 := by linear_combination e * h1 - 2 * τ m * he
  exact h2 h3
""")
def gam_sq(k): return ("1", "rw [C.sq0, map_one]") if k == 0 else ("-1", f"rw [C.sq{k}, map_neg, map_one]")
tau_lemmas = []
for m in range(1, 16):
    idx = [j for j in range(4) if m >> j & 1]
    if len(idx) % 2 == 1:
        G_ = [j for j in range(4) if j not in idx][0]
    elif len(idx) == 2:
        G_ = idx[0]
    else:
        G_ = 0
    ev, tac = gam_sq(G_)
    o(f"""theorem tau_mono_{m} (τ : A → K) (hadd : ∀ a b : A, τ (a + b) = τ a + τ b)
    (hsmul : ∀ (t : K) (a : A), τ (t • a) = t * τ a) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (h2 : IsLeftRegular (2 : K)) : τ {word(m)} = 0 := by
  refine trace_eq_zero_of_anticomm τ hadd hsmul hτ h2 C.g{G_} _ ({ev} : K) (by norm_num) (by {tac}) ?_
  simp only [mul_assoc, mul_neg, neg_mul, neg_neg, {RULES}]
""")
    tau_lemmas.append(f"tau_mono_{m} C τ hadd hsmul hτ h2")
o(f"""/-- The trace of an element is its coefficient of 1 times τ(1). -/
theorem trace_E (τ : A → K) (hadd : ∀ a b : A, τ (a + b) = τ a + τ b)
    (hsmul : ∀ (t : K) (a : A), τ (t • a) = t * τ a) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (h2 : IsLeftRegular (2 : K)) ({AV} : K) :
    τ (E C {AV}) = a0 * τ 1 := by
  simp only [E, hadd, hsmul, {", ".join(tau_lemmas)}]
  ring
""")
o(f"""/-- Feynman slash with η = diag(1, −1, −1, −1). -/
def sl (p0 p1 p2 p3 : K) : A := p0 • C.g0 - p1 • C.g1 - p2 • C.g2 - p3 • C.g3

/-- The generators as a family. -/
def gam : Fin 4 → A := ![C.g0, C.g1, C.g2, C.g3]

/-- The Minkowski signature. -/
def η : Fin 4 → K := ![1, -1, -1, -1]

/-- Commutator. -/
def cm (X Y : A) : A := X * Y - Y * X

/-- γ⁵ = i g⁰g¹g²g³. -/
def γ5 (i : K) : A := i • (C.g0 * C.g1 * C.g2 * C.g3)

def Ss {ARGS} : A := sl (K := K) C (1 + x) 0 0 x + 1
def Su {ARGS} : A := sl (K := K) C (1 - w) (-(w * sn)) 0 (-(w * c)) + 1
def P {ARGS} : A := sl (K := K) C (1 + x - w) (-(w * sn)) 0 (x - w * c) + 1
def rho (i : K) : A := (sl (K := K) C 1 0 0 0 + 1) * γ5 C i * sl (K := K) C 0 0 0 1
def E0 (i : K) : A := sl (K := K) C 0 (-1) (-i) 0
def E0c (i : K) : A := sl (K := K) C 0 (-1) i 0
def E1 (i x : K) : A := cm (E0 C i) (sl (K := K) C x 0 0 x)
def E1c (i x : K) : A := cm (E0c C i) (sl (K := K) C x 0 0 x)
def Cv {ARGS} (μ : Fin 4) : A := cm (gam C μ) (sl (K := K) C (-w) (-(w * sn)) 0 (-(w * c)))

/-- κ₀⁰ part of the cleared amplitude. -/
def A0 {ARGS} (μ : Fin 4) : A :=
  (-2 * w) • (gam C μ * Ss C {A_} * E0 C i) + (2 * x) • (E0 C i * Su C {A_} * gam C μ)
/-- κ₀¹ part of the cleared amplitude (times −4). -/
def A1 {ARGS} (μ : Fin 4) : A :=
  (-2 * w) • (Cv C {A_} μ * Ss C {A_} * E0 C i + gam C μ * Ss C {A_} * E1 C i x)
    + (2 * x) • (E1 C i x * Su C {A_} * gam C μ + E0 C i * Su C {A_} * Cv C {A_} μ)
/-- κ₀⁰ part of the cleared adjoint. -/
def B0 {ARGS} (μ : Fin 4) : A :=
  (-2 * w) • (E0c C i * Ss C {A_} * gam C μ) + (2 * x) • (gam C μ * Su C {A_} * E0c C i)
/-- κ₀¹ part of the cleared adjoint (times 4). -/
def B1 {ARGS} (μ : Fin 4) : A :=
  (-2 * w) • (E1c C i x * Ss C {A_} * gam C μ + E0c C i * Ss C {A_} * Cv C {A_} μ)
    + (2 * x) • (gam C μ * Su C {A_} * E1c C i x + Cv C {A_} μ * Su C {A_} * E0c C i)

/-- Four times the κ₀-coefficient of the spin-dependent, polarisation-summed trace. -/
def T4 (τ : A → K) {ARGS} : K :=
  ∑ μ, -η μ * (-τ (P C {A_} * A1 C {A_} μ * rho C i * B0 C {A_} μ)
    + τ (P C {A_} * A0 C {A_} μ * rho C i * B1 C {A_} μ))
""")
G_EQ = "g0_eq (K := K) C, g1_eq (K := K) C, g2_eq (K := K) C, g3_eq (K := K) C"
P0,P1,P2,P3 = sp.symbols('p0 p1 p2 p3')
o(f"theorem sl_eq (p0 p1 p2 p3 : K) : sl C p0 p1 p2 p3 = {EV(sl(P0,P1,P2,P3))} := by\n  simp only [sl, {G_EQ}, E_smul, E_sub]; apply E_congr <;> ring\n")
for k in range(4):
    o(f"theorem gam_eq_{k} : gam C {k} = {EV(G[k])} := by\n  simp only [gam]; exact g{k}_eq C\n" if False else
      f"theorem gam_eq_{k} : gam C {k} = {EV(G[k])} := g{k}_eq (K := K) C\n")
o(f"theorem η_eq_0 : (η 0 : K) = 1 := rfl\ntheorem η_eq_1 : (η 1 : K) = -1 := rfl\ntheorem η_eq_2 : (η 2 : K) = -1 := rfl\ntheorem η_eq_3 : (η 3 : K) = -1 := rfl\n")
def lem(name, sig, lhs, v, pre, tac=ALG):
    o(f"set_option maxHeartbeats 4000000 in\nset_option maxRecDepth 20000 in\ntheorem {name} {sig} : {lhs} = {EV(v)} := by\n  {pre}\n  {tac}\n")
lem("γ5_eq", "(i : K)", "γ5 C i", G5, f"simp only [γ5, {G_EQ}]")
lem("Ss_eq", ARGS, f"Ss C {A_}", Ss, "rw [Ss, sl_eq, one_eq (K := K) C]")
lem("Su_eq", ARGS, f"Su C {A_}", Su, "rw [Su, sl_eq, one_eq (K := K) C]")
lem("P_eq", ARGS, f"P C {A_}", P, "rw [P, sl_eq, one_eq (K := K) C]")
lem("rho_eq", "(i : K)", "rho C i", rho, "rw [rho, sl_eq, sl_eq, γ5_eq, one_eq (K := K) C]")
lem("E0_eq", "(i : K)", "E0 C i", E0, "rw [E0, sl_eq]", "apply E_congr <;> ring")
lem("E0c_eq", "(i : K)", "E0c C i", E0c, "rw [E0c, sl_eq]", "apply E_congr <;> ring")
lem("E1_eq", "(i x : K)", "E1 C i x", E1, "rw [E1, cm, E0_eq, sl_eq]")
lem("E1c_eq", "(i x : K)", "E1c C i x", E1c, "rw [E1c, cm, E0c_eq, sl_eq]")
for mu in range(4):
    d = data[mu]
    lem(f"Cv_eq_{mu}", ARGS, f"Cv C {A_} {mu}", d['C1'], f"rw [Cv, cm, gam_eq_{mu} (K := K) C, sl_eq]")
    lem(f"A0_eq_{mu}", ARGS, f"A0 C {A_} {mu}", d['A0'], f"rw [A0, Ss_eq, Su_eq, E0_eq, gam_eq_{mu} (K := K) C]")
    lem(f"A1_eq_{mu}", ARGS, f"A1 C {A_} {mu}", d['A1'], f"rw [A1, Cv_eq_{mu}, Ss_eq, Su_eq, E0_eq, E1_eq, gam_eq_{mu} (K := K) C]")
    lem(f"B0_eq_{mu}", ARGS, f"B0 C {A_} {mu}", d['B0'], f"rw [B0, Ss_eq, Su_eq, E0c_eq, gam_eq_{mu} (K := K) C]")
    lem(f"B1_eq_{mu}", ARGS, f"B1 C {A_} {mu}", d['B1'], f"rw [B1, Cv_eq_{mu}, Ss_eq, Su_eq, E0c_eq, E1c_eq, gam_eq_{mu} (K := K) C]")
    lem(f"X0_eq_{mu}", ARGS, f"P C {A_} * A0 C {A_} {mu} * rho C i", d['X0'], f"rw [P_eq, A0_eq_{mu}, rho_eq]")
    lem(f"X1_eq_{mu}", ARGS, f"P C {A_} * A1 C {A_} {mu} * rho C i", d['X1'], f"rw [P_eq, A1_eq_{mu}, rho_eq]")
TSIG = "(τ : A → K) (hadd : ∀ a b : A, τ (a + b) = τ a + τ b)\n    (hsmul : ∀ (t : K) (a : A), τ (t • a) = t * τ a) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (h2 : IsLeftRegular (2 : K))"
for mu in range(4):
    d = data[mu]
    o(f"set_option maxHeartbeats 4000000 in\nset_option maxRecDepth 20000 in\ntheorem tr1_{mu} {TSIG} {ARGS} :\n    τ (P C {A_} * A1 C {A_} {mu} * rho C i * B0 C {A_} {mu}) = ({S(d['t1'])}) * τ 1 := by\n  rw [X1_eq_{mu}, B0_eq_{mu}, E_mul, trace_E C τ hadd hsmul hτ h2]; ring\n")
    o(f"set_option maxHeartbeats 4000000 in\nset_option maxRecDepth 20000 in\ntheorem tr0_{mu} {TSIG} {ARGS} :\n    τ (P C {A_} * A0 C {A_} {mu} * rho C i * B1 C {A_} {mu}) = ({S(d['t0'])}) * τ 1 := by\n  rw [X0_eq_{mu}, B1_eq_{mu}, E_mul, trace_E C τ hadd hsmul hτ h2]; ring\n")
# Ward identity: k'_mu A^mu between on-shell projectors vanishes
KP = [w, w * sn, 0, w * c]
PP1 = add(sl(1, 0, 0, 0), ONE)
o(f"""/-- The outgoing photon momentum k' = (w, w·sn, 0, w·c). -/
def kOut (c sn w : K) : Fin 4 → K := ![w, w * sn, 0, w * c]

theorem kOut_0 (c sn w : K) : kOut c sn w 0 = w := rfl
theorem kOut_1 (c sn w : K) : kOut c sn w 1 = w * sn := rfl
theorem kOut_2 (c sn w : K) : kOut c sn w 2 = 0 := rfl
theorem kOut_3 (c sn w : K) : kOut c sn w 3 = w * c := rfl
""")
WARD_HYP = "(hi : i ^ 2 = -1) (hs : sn ^ 2 = 1 - c ^ 2) (hw : w * (1 + x * (1 - c)) = x)"
o("theorem zero_eq : (0 : A) = E (K := K) C 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 := by\n  simp only [E]; module\n")
for nm, side in (("A0", "L"), ("A1", "L"), ("B0", "R"), ("B1", "R")):
    contr = add(*[sm(ETA[mu] * KP[mu], data[mu][nm]) for mu in range(4)])
    summ = f"∑ μ, (η μ * kOut c sn w μ) • {nm} C {A_} μ"
    lem(f"contr_{nm}", ARGS, summ, contr,
        f"rw [Fin.sum_univ_four, {nm}_eq_0, {nm}_eq_1, {nm}_eq_2, {nm}_eq_3, η_eq_0, η_eq_1, η_eq_2, η_eq_3, kOut_0, kOut_1, kOut_2, kOut_3]",
        "simp only [E_smul, E_add]; apply E_congr <;> ring")
    if side == "L":
        half = M(P, contr); W = M(half, PP1)
        lem(f"half_{nm}", ARGS, f"P C {A_} * ({summ})", half, f"rw [P_eq, contr_{nm}]", "simp only [E_mul]; apply E_congr <;> ring")
        lhs = f"P C {A_} * ({summ}) * (sl (K := K) C 1 0 0 0 + 1)"
        rws = f"rw [half_{nm}, sl_eq, one_eq (K := K) C, zero_eq (K := K) C]"
    else:
        half = M(PP1, contr); W = M(half, P)
        lem(f"half_{nm}", ARGS, f"(sl (K := K) C 1 0 0 0 + 1) * ({summ})", half, f"rw [sl_eq, one_eq (K := K) C, contr_{nm}]", "simp only [E_add, E_mul]; apply E_congr <;> ring")
        lhs = f"(sl (K := K) C 1 0 0 0 + 1) * ({summ}) * P C {A_}"
        rws = f"rw [half_{nm}, P_eq, zero_eq (K := K) C]"
    qsw = [sp.reduced(e, rels, i, sn, w, x, c, order='lex') if e != 0 else ([], 0) for e in W]
    assert all(rr == 0 for _, rr in qsw), nm
    lc = []
    for (qq, _), e in zip(qsw, W):
        if len(qq) < 3:
            lc.append("ring")
            continue
        lc.append(f"linear_combination ({S(qq[0])}) * hi + ({S(qq[1])}) * hs + ({S(qq[2])}) * hw")
    o(f"""set_option maxHeartbeats 4000000 in
set_option maxRecDepth 20000 in
/-- **Ward identity** for `{nm}`: contracting the photon index with k' gives zero between the
on-shell projectors p̸' + 1 and p̸ + 1 (part by part in κ₀). This is what lets the outgoing
photon's polarisation sum be replaced by −g_μν in `T4`. -/
theorem ward_{nm} {ARGS} {WARD_HYP} :
    {lhs} = 0 := by
  {rws}
  simp only [E_add, E_mul]
  apply E_congr
""" + "\n".join("  · " + l for l in lc) + "\n")
qs = [S(qq) for qq in q]
tr = ", ".join(f"tr1_{m} C τ hadd hsmul hτ h2, tr0_{m} C τ hadd hsmul hτ h2" for m in range(4))
# cleared link to the angular integrand
y = 1 + x * (1 - c)
lhs = sp.expand(target * y**3); rhs = sp.expand(128 * x**5 * (1 - c) * (2*c**2*x - 2*c*x - 3*c + 1))
ql, rl = sp.reduced(lhs - rhs, [w * y - x], w, x, c, order='lex')
assert rl == 0
o(f"""/-- **The polarised Compton trace.** Under i² = −1, sn² = 1 − c² and Compton's relation
w(1 + x(1 − c)) = x, the κ₀-linear helicity-difference trace is −128 (x − w)(w² + 2wx² + wx − 2x²)
times τ(1), in every algebra with the Cl(1,3) relations and a cyclic trace. -/
theorem T4_eq {TSIG} {ARGS}
    (hi : i ^ 2 = -1) (hs : sn ^ 2 = 1 - c ^ 2) (hw : w * (1 + x * (1 - c)) = x) :
    T4 C τ {A_} = -128 * (x - w) * (w ^ 2 + 2 * w * x ^ 2 + w * x - 2 * x ^ 2) * τ 1 := by
  simp only [T4, Fin.sum_univ_four, {tr}, η_eq_0, η_eq_1, η_eq_2, η_eq_3]
  linear_combination ({qs[0]}) * τ 1 * hi + ({qs[1]}) * τ 1 * hs + ({qs[2]}) * τ 1 * hw

/-- **Link to the angular integrand.** Under Compton's relation, with y = 1 + x(1 − c), the
reduced trace times y³ is 128 x⁵(1 − c)(2c²x − 2cx − 3c + 1): over a field with x, w ≠ 0 and
τ(1) = 4 this is T4/(8(2x)²(2w)²) · (w/x)² = 4 f(x, c), f the integrand of
`ComptonHelicityAngular`. -/
theorem T4_cleared {{K : Type*}} [CommRing K] (x c w : K) (hw : w * (1 + x * (1 - c)) = x) :
    -128 * (x - w) * (w ^ 2 + 2 * w * x ^ 2 + w * x - 2 * x ^ 2) * (1 + x * (1 - c)) ^ 3
      = 128 * x ^ 5 * (1 - c) * (2 * c ^ 2 * x - 2 * c * x - 3 * c + 1) := by
  linear_combination ({S(ql[0])}) * hw

end QOU.StandardModel.ComptonHelicityTrace
""")
open(sys.argv[1], 'w').write("\n".join(out))
