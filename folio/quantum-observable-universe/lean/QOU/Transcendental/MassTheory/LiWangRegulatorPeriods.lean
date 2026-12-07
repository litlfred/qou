import Mathlib.Geometry.Manifold.MFDeriv.Basic
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Algebra.MvPolynomial.Basic

/-!
# QOU.MassTheory.LiWangRegulatorPeriods — Li–Wang, Theorem 3.3 (periods of the regulator form on the A-polynomial curve)

-- Ref: [arxiv-math-0604057v2] W. Li, Q. Wang, *Volume conjecture, regulator and SL₂(ℂ)-character
-- variety of a knot*, §3.3, Theorem 3.3, pp. 5–6 (with (3.6), Prop. 3.2 and Lemma 3.4).

**Scope.** `K` is a hyperbolic knot, `D_K` the zero locus of its A-polynomial `A(l, m)`, `Y` an
irreducible component of `D_K` through the discrete faithful character `y₀ = χ₀` with `m(y₀) = 1`,
`Ỹ` a smooth projective model, `S(l, m)` the finite set of zeros and poles of `l, m`,
`Y_h = Ỹ ∖ S(l, m)`, and `t₀ = y₀` (or a fixed preimage of `y₀` in `Ỹ` when `y₀` is singular).
Theorem 3.3 says:

* (i) the closed real 1-form `η(l, m) = log|l| d arg m − log|m| d arg l` is **exact** on `Y_h`;
* (ii) for every loop `γ` in `Y_h` based at `t₀`,
  `(1/4π²) ∫_γ (log|m| d log|l| + arg l d arg m) = k / N` for some `k ∈ ℤ`,
  where `N` is the order of the torsion symbol `{l, m} ∈ K₂(ℂ(Y))` (Prop. 3.2).

**What Mathlib lacks, and the foundation structure.** Mathlib has no A-polynomial or character
variety of a knot, no smooth projective model of a plane curve, no Milnor `K₂` of a field, and no
line integrals of 1-forms on a manifold. `APolynomialCurveComponent` therefore bundles, as a
foundation: the A-polynomial (an honest `MvPolynomial (Fin 2) ℤ`), a compact connected Riemann
surface `Ỹ` (Mathlib's `ChartedSpace ℂ` + `IsManifold 𝓘(ℂ) ∞`), the finite set `S`, the
punctured surface `Y_h` (Mathlib's open-subset manifold structure on `Sᶜ`), the functions `l, m`
on `Y_h` (holomorphic and nowhere zero, landing on `A = 0`), the base point `t₀` with `m(t₀) = 1`,
and the **order `N` of `{l, m}` in `K₂(ℂ(Y))` as a positive natural number** — this last field is
data Lean cannot check (no `K₂`); the statement is relative to any instance of the structure.

**Line integrals.** Along a loop `γ : [0,1] → Y_h` the forms pull back through `L = l ∘ γ` and
`M = m ∘ γ` only: `d log|l| = Re(L'/L) dt` and `d arg l = Im(L'/L) dt`. So the two period
integrals are defined here concretely (`etaPeriod`, `xiPeriod`) as Mathlib interval integrals of
the pulled-back integrands. We quantify over loops `γ` for which `l ∘ γ` and `m ∘ γ` are `C¹` on
`[0,1]`; every smooth loop is one, so this is the source's "any loop" restricted to loops along
which the integral is defined.

**Reading of (i).** A closed 1-form on a connected manifold is exact iff all its periods over
loops at one base point vanish (de Rham). Mathlib has no de Rham theory on manifolds, so (i) is
stated as the period condition: `etaPeriod (l ∘ γ) (m ∘ γ) = 0` for every based loop. This is
also exactly what the source's proof shows (`Im = 0` in its display after (3.8)).

**Branch of `arg`.** The source fixes `log z` with `0 ≤ arg z < 2π` (§3.2, after (3.6)); `argLW`
below is that branch. In (ii) changing the branch shifts the integral by a multiple of `(2π)²`
(the source: `Re` "is well-defined up to `(2π)²ℤ`"), i.e. shifts `k/N` by an integer, so the
statement does not depend on the choice; we state it with the source's branch.

**Corpus correction (triage, item 32).** `mass-theory/quantum-bloch-group-framework-connection.md`
(ll. 30–34) says `η` is exact "and its loop integrals, divided by `4π²`, lie in `(1/N)ℤ`". By (i)
the loop integrals of `η` are **zero** (because `η` is exact); the `(1/N)ℤ` statement (ii) is
about the *different* form `log|m| d log|l| + arg l d arg m` (`xiPeriod`). Both clauses are stated
separately below.

**Degenerate instances.** Nothing in Lean ties `symbolOrder` to `K₂`; an instance with
`symbolOrder = 1` makes (ii) say the normalised period is an integer, which is the claim for that
`N`, not a vacuity. `m` is required non-constant (on the geometric component, `m` is a
non-constant function: it is the meridian eigenvalue, which varies under hyperbolic Dehn filling),
which excludes the degenerate constant-curve instance on which every period is `0`.

§7c: the base field is `ℂ` because the character variety is a complex curve and `l, m` are
`ℂ`-valued rational functions on it; the periods are real (`ℝ`), as in the source; the
A-polynomial has integer coefficients (`ℤ`), as for every knot.

The cited result is the named hypothesis `LiWangThm33`; it is not an axiom and has no `sorry`.
-/

namespace QOU.MassTheory.LiWangRegulatorPeriods

open scoped Manifold ContDiff
open Real

/-- The branch of the argument used by Li–Wang (§3.2): `0 ≤ argLW z < 2π`. -/
noncomputable def argLW (z : ℂ) : ℝ :=
  if 0 ≤ Complex.arg z then Complex.arg z else Complex.arg z + 2 * π

/-- The period of `η(l, m) = log|l| d arg m − log|m| d arg l` along the loop whose images under
`l` and `m` are `L, M : ℝ → ℂ` on `[0, 1]`. -/
noncomputable def etaPeriod (L M : ℝ → ℂ) : ℝ :=
  ∫ t in (0 : ℝ)..1,
    (Real.log ‖L t‖ * (deriv M t / M t).im - Real.log ‖M t‖ * (deriv L t / L t).im)

/-- The period of `log|m| d log|l| + arg l d arg m` along the loop with images `L, M`, with the
source's branch `argLW` of `arg l`. -/
noncomputable def xiPeriod (L M : ℝ → ℂ) : ℝ :=
  ∫ t in (0 : ℝ)..1,
    (Real.log ‖M t‖ * (deriv L t / L t).re + argLW (L t) * (deriv M t / M t).im)

/-- **Foundation: an irreducible component of the A-polynomial curve through the discrete
faithful character, with its smooth projective model punctured at the zeros and poles of
`l, m`.** Mathlib has no A-polynomial, character variety, smooth projective model or `K₂`; this
structure carries those objects as data with the properties Mathlib can express. Theorem 3.3 is
stated relative to any instance. -/
structure APolynomialCurveComponent where
  /-- The A-polynomial `A(l, m)` of the knot; variable `0` is `l`, variable `1` is `m`. -/
  A : MvPolynomial (Fin 2) ℤ
  A_ne_zero : A ≠ 0
  /-- The smooth projective model `Ỹ` of the component `Y`, a compact connected Riemann surface. -/
  Ytilde : Type
  [top : TopologicalSpace Ytilde]
  [t2 : T2Space Ytilde]
  [compact : CompactSpace Ytilde]
  [connected : ConnectedSpace Ytilde]
  [charted : ChartedSpace ℂ Ytilde]
  [manifold : IsManifold 𝓘(ℂ) ∞ Ytilde]
  /-- `S(l, m)`: the zeros and poles of `l` and `m`. -/
  S : Finset Ytilde
  /-- `l` and `m`, holomorphic and nowhere zero on `Y_h = Ỹ ∖ S`. -/
  l : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde) → ℂ
  m : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde) → ℂ
  l_holo : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) l
  m_holo : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) m
  l_ne_zero : ∀ y, l y ≠ 0
  m_ne_zero : ∀ y, m y ≠ 0
  /-- The curve lies on the zero locus `D_K` of the A-polynomial. -/
  on_zero_locus : ∀ y, MvPolynomial.eval ![l y, m y] (MvPolynomial.map (Int.castRingHom ℂ) A) = 0
  /-- `m` is not constant on the component (rules out the degenerate constant curve). -/
  m_nonconst : ∃ y y', m y ≠ m y'
  /-- The base point `t₀` (the discrete faithful character, or a fixed preimage of it). -/
  t0 : (⟨(↑S : Set Ytilde)ᶜ, S.finite_toSet.isClosed.isOpen_compl⟩ :
        TopologicalSpace.Opens Ytilde)
  m_t0 : m t0 = 1
  /-- The order `N` of the torsion symbol `{l, m} ∈ K₂(ℂ(Y))` (Prop. 3.2). Not checkable in
  Lean: Mathlib has no Milnor `K₂`. -/
  symbolOrder : ℕ
  symbolOrder_pos : 0 < symbolOrder

attribute [instance] APolynomialCurveComponent.top APolynomialCurveComponent.t2
  APolynomialCurveComponent.compact APolynomialCurveComponent.connected
  APolynomialCurveComponent.charted APolynomialCurveComponent.manifold

namespace APolynomialCurveComponent

variable (Y : APolynomialCurveComponent)

/-- `Y_h = Ỹ ∖ S(l, m)`, as an open subset (a Riemann surface by Mathlib's open-subset
manifold structure). -/
abbrev Yh : TopologicalSpace.Opens Y.Ytilde :=
  ⟨(↑Y.S : Set Y.Ytilde)ᶜ, Y.S.finite_toSet.isClosed.isOpen_compl⟩

/-- A loop in `Y_h` based at `t₀` along which `l` and `m` pull back to `C¹` functions on `[0,1]`
(so that the period integrals are defined). -/
def IsAdmissibleLoop (γ : ℝ → Y.Yh) : Prop :=
  Continuous γ ∧ γ 0 = Y.t0 ∧ γ 1 = Y.t0 ∧
    ContDiffOn ℝ 1 (fun t => Y.l (γ t)) (Set.Icc 0 1) ∧
    ContDiffOn ℝ 1 (fun t => Y.m (γ t)) (Set.Icc 0 1)

end APolynomialCurveComponent

open APolynomialCurveComponent

/-- **Theorem 3.3 (i)**: `η(l, m)` is exact on `Y_h`, stated as the vanishing of all its periods
over based loops. -/
def LiWangEtaExact (Y : APolynomialCurveComponent) : Prop :=
  ∀ γ : ℝ → Y.Yh, Y.IsAdmissibleLoop γ →
    etaPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) = 0

/-- **Theorem 3.3 (ii)**: the periods of `log|m| d log|l| + arg l d arg m`, divided by `4π²`,
lie in `(1/N) ℤ`. -/
def LiWangXiRational (Y : APolynomialCurveComponent) : Prop :=
  ∀ γ : ℝ → Y.Yh, Y.IsAdmissibleLoop γ →
    ∃ k : ℤ, xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) =
      (k : ℝ) / Y.symbolOrder

/-- **Li–Wang, Theorem 3.3** (named hypothesis): clauses (i) and (ii) together.

Cited result: arxiv-math-0604057v2#theorem:3.3 -/
def LiWangThm33 (Y : APolynomialCurveComponent) : Prop :=
  LiWangEtaExact Y ∧ LiWangXiRational Y

/-- Consequence of (ii): `N` times the normalised period of the real part is an integer, so the
`U(1)`-holonomy `exp(2πi · N · (1/4π²) ∫_γ ξ)` is trivial — the Bohr–Sommerfeld form of the
statement. -/
theorem xi_holonomy_pow_trivial (Y : APolynomialCurveComponent) (h : LiWangThm33 Y)
    (γ : ℝ → Y.Yh) (hγ : Y.IsAdmissibleLoop γ) :
    Complex.exp (2 * π * Complex.I *
      ((Y.symbolOrder : ℂ) *
        ((xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) : ℝ) : ℂ))) = 1 := by
  obtain ⟨k, hk⟩ := h.2 γ hγ
  have hN : (Y.symbolOrder : ℝ) ≠ 0 := by exact_mod_cast Y.symbolOrder_pos.ne'
  have hmul : (Y.symbolOrder : ℝ) *
      (xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2)) = k := by
    rw [hk]; field_simp
  have hmulC : (Y.symbolOrder : ℂ) *
      ((xiPeriod (fun t => Y.l (γ t)) (fun t => Y.m (γ t)) / (4 * π ^ 2) : ℝ) : ℂ) = (k : ℂ) := by
    exact_mod_cast hmul
  rw [hmulC, Complex.exp_eq_one_iff]
  exact ⟨k, by ring⟩

/-- The source's branch takes values in `[0, 2π)`. -/
theorem argLW_mem_Ico (z : ℂ) : argLW z ∈ Set.Ico 0 (2 * π) := by
  unfold argLW
  have h1 := Complex.neg_pi_lt_arg z
  have h2 := Complex.arg_le_pi z
  split_ifs with h
  · exact ⟨h, by linarith [Real.pi_pos]⟩
  · push_neg at h
    exact ⟨by linarith, by linarith⟩

end QOU.MassTheory.LiWangRegulatorPeriods
