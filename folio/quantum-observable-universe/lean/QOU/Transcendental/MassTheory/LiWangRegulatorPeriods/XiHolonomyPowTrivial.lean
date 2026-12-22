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
# `LiWangRegulatorPeriods`, step 1 of 2: `xi_holonomy_pow_trivial`

Split from `QOU.Transcendental.MassTheory.LiWangRegulatorPeriods` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T1 xi_holonomy_pow_trivial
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

/-- The argument of `L` continued along the path from the value `argLW (L 0)`:
`argLW (L 0) + ∫₀ᵗ Im(L'/L)`. -/
noncomputable def argCont (L : ℝ → ℂ) (t : ℝ) : ℝ :=
  argLW (L 0) + ∫ s in (0 : ℝ)..t, (deriv L s / L s).im

/-- The period of `log|m| d log|l| + arg l d arg m` along the loop with images `L, M`, where
`arg l` starts at the source's branch `argLW` and is continued along the loop (`argCont`).

*Reading.* The source fixes `0 ≤ arg < 2π` (§3.2) and proves clause (ii) from its (3.8), in which
`log l` is continued along the loop. With the fixed branch the clause is false: each time `l`
crosses the positive real axis the integrand jumps by `2π d arg m`, so a contractible loop that
crosses at two points with different `arg m` has a non-zero period that varies continuously with
the loop. This happens for the knot `5₂` (numerically, `arg m` varies along `l > 0`). -/
noncomputable def xiPeriod (L M : ℝ → ℂ) : ℝ :=
  ∫ t in (0 : ℝ)..1,
    (Real.log ‖M t‖ * (deriv L t / L t).re + argCont L t * (deriv M t / M t).im)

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

end QOU.MassTheory.LiWangRegulatorPeriods
