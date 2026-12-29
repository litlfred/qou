/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.LawvereCut
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Algebraic Harmonic-Form Binding Assembly & Finite-Resolution Trace-Ratio Cuts

Constructive / algebraic core of `DeltaLambdaBindingAssembly` outside `QOU/Transcendental/`
(owner rulings 2026-11-27 & 2026-11-30 Row 427, bean `qou-dk7p`, Strangulation Batch `W2b`),
isolating the ring-theoretic harmonic binding quadratic, rational trace-ratio observables,
and constructive finite-resolution cuts with zero `Real.log`, `Real.sqrt`, `Complex.arg`,
`[Coev E]`, or `QOU.Transcendental` imports:

1. **`harmonicBindingQuad` (`[CommRing R]`):** The exact polynomial binding form
   `A * κ * (reU ^ 2 - imU ^ 2)` over any commutative ring `R`, together with equal-boost
   mirror-pair subtraction `harmonicBindingQuad_sub_of_same_re`.
2. **Ordered-ring regime & diagonal-crossing theorems (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
   `harmonicBindingQuad_pos_of_boost`, `harmonicBindingQuad_neg_of_spin`, and
   `harmonic_sign_flip_forces_both_regimes`.
3. **Rational trace-ratio observable & constructive `CutEvaluation` bounds
   (`traceRatioObservable`, `traceRatio_interval_sound`, `traceRatio_withinResolution_of_bounds`):**
   Evaluates rational `F`-valued trace ratios `F_bound / F_free` and proves interval soundness
   and finite-resolution `WithinResolution ε` directly from accepted lower/upper probes with
   zero non-constructive axioms.

The `ℂ`/`ℝ` figure-eight specialization (`V₄₁`, `cuspModulus = √3 / 4`, `Real.log`, `Complex.arg`)
lives behind the boundary in `QOU.Transcendental.Nuclear.DeltaLambdaBindingAssemblyReal` in the
same namespace.

-- Ref: [leitner2026] docs/coordination/delta-lambda-magnitude-derivation.md
-- Ref: [garoufalidis-gu-marino2023peacock] S. Garoufalidis, J. Gu, M. Mariño, Res. Math. Sci. 10 (2023), Paper No. 29; arXiv:2012.00062, Theorem 9.
-/

set_option autoImplicit false

namespace QOU.QBeta.DeltaLambdaBindingAssembly

open QOU.Core.LawvereCut

/-! ## 1. Polynomial harmonic-form binding quadratic over `[CommRing R]` -/

/-- Exact harmonic-form binding polynomial `A * κ * (reU ^ 2 - imU ^ 2)` over any `[CommRing R]`. -/
def harmonicBindingQuad {R : Type*} [CommRing R] (A κ reU imU : R) : R :=
  A * κ * (reU ^ 2 - imU ^ 2)

/-- Mirror-pair difference at equal boost `reU₁ = reU₂` over any `[CommRing R]`. -/
theorem harmonicBindingQuad_sub_of_same_re {R : Type*} [CommRing R]
    (A κ reU₁ imU₁ reU₂ imU₂ : R) (hre : reU₁ = reU₂) :
    harmonicBindingQuad A κ reU₁ imU₁ - harmonicBindingQuad A κ reU₂ imU₂ =
      A * κ * (imU₂ ^ 2 - imU₁ ^ 2) := by
  unfold harmonicBindingQuad
  rw [hre]
  ring

/-- Vanishing at the complete-structure origin `(reU, imU) = (0, 0)` over any `[CommRing R]`. -/
@[simp] theorem harmonicBindingQuad_zero {R : Type*} [CommRing R] (A κ : R) :
    harmonicBindingQuad A κ 0 0 = 0 := by
  unfold harmonicBindingQuad
  ring

/-! ## 2. Boost- vs spin-dominated sign characterizations over strict ordered rings -/

section OrderedRingRegimes

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Boost-dominated positivity (`imU² < reU²`) for positive Stokes/cusp factors `A, κ > 0`. -/
theorem harmonicBindingQuad_pos_of_boost {A κ reU imU : R}
    (hA : 0 < A) (hκ : 0 < κ) (hboost : imU ^ 2 < reU ^ 2) :
    0 < harmonicBindingQuad A κ reU imU := by
  unfold harmonicBindingQuad
  exact mul_pos (mul_pos hA hκ) (sub_pos.mpr hboost)

/-- Spin-dominated negativity (`reU² < imU²`) for positive Stokes/cusp factors `A, κ > 0`. -/
theorem harmonicBindingQuad_neg_of_spin {A κ reU imU : R}
    (hA : 0 < A) (hκ : 0 < κ) (hspin : reU ^ 2 < imU ^ 2) :
    harmonicBindingQuad A κ reU imU < 0 := by
  unfold harmonicBindingQuad
  exact mul_neg_of_pos_of_neg (mul_pos hA hκ) (sub_neg.mpr hspin)

/-- Opposite signs at two deformations force one boost-dominated and one spin-dominated
(diagonal crossing `im₁² < re₁² ∧ re₂² < im₂²`) over any strict ordered commutative ring. -/
theorem harmonic_sign_flip_forces_both_regimes {A κ re₁ im₁ re₂ im₂ : R}
    (hA : 0 < A) (hκ : 0 < κ)
    (hpos : 0 < harmonicBindingQuad A κ re₁ im₁)
    (hneg : harmonicBindingQuad A κ re₂ im₂ < 0) :
    im₁ ^ 2 < re₁ ^ 2 ∧ re₂ ^ 2 < im₂ ^ 2 := by
  unfold harmonicBindingQuad at hpos hneg
  have hAκ : 0 < A * κ := mul_pos hA hκ
  constructor
  · by_contra hc
    have hle : re₁ ^ 2 - im₁ ^ 2 ≤ 0 := sub_nonpos.mpr (le_of_not_gt hc)
    exact not_le_of_gt hpos (mul_nonpos_of_nonneg_of_nonpos hAκ.le hle)
  · by_contra hc
    have hge : 0 ≤ re₂ ^ 2 - im₂ ^ 2 := sub_nonneg.mpr (le_of_not_gt hc)
    exact not_le_of_gt hneg (mul_nonneg hAκ.le hge)

end OrderedRingRegimes

/-! ## 3. Rational `ℚ(q)` / `[Field F]` trace-ratio observable and constructive cut bounds -/

section TraceRatioCutsRing

/-- Trace-ratio observable `F_bound · F_free⁻¹` over any commutative ring, with the free
trace inverted by `Ring.inverse`. -/
noncomputable def traceRatioObservableR {F : Type*} [CommRing F] (fBound fFree : F) : F :=
  fBound * Ring.inverse fFree

/-- Multiplicative composition of trace ratios over any commutative ring, with no
hypotheses. -/
theorem traceRatioObservableR_mul {F : Type*} [CommRing F] (a₁ b₁ a₂ b₂ : F) :
    traceRatioObservableR a₁ b₁ * traceRatioObservableR a₂ b₂ =
      traceRatioObservableR (a₁ * a₂) (b₁ * b₂) := by
  unfold traceRatioObservableR
  rw [Ring.mul_inverse_rev]
  ring

/-- Constructive `ev` interval soundness for the ring trace-ratio observable. -/
theorem traceRatioR_interval_sound {F K : Type*} [CommRing F] [LE K]
    (E : CutEvaluation F K) (fBound fFree : F) {lo hi : K}
    (hlo : (E.cut (traceRatioObservableR fBound fFree)).lower lo)
    (hhi : (E.cut (traceRatioObservableR fBound fFree)).upper hi) :
    lo ≤ hi :=
  (E.cut (traceRatioObservableR fBound fFree)).ev lo hi hlo hhi

/-- Constructive finite-resolution witness for the ring trace-ratio observable. -/
theorem traceRatioR_withinResolution_of_bounds {F K : Type*} [CommRing F]
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (E : CutEvaluation F K) (fBound fFree : F) {lo hi ε : K}
    (hlo : (E.cut (traceRatioObservableR fBound fFree)).lower lo)
    (hhi : (E.cut (traceRatioObservableR fBound fFree)).upper hi)
    (hgap : hi - lo ≤ ε) :
    (E.cut (traceRatioObservableR fBound fFree)).WithinResolution ε :=
  ⟨lo, hi, hlo, hhi, hgap⟩

end TraceRatioCutsRing

section TraceRatioCuts

variable {F : Type*} [Field F]

/-- Rational trace-ratio observable `F_bound / F_free` in any field `F` (e.g. `ℚ(q)`),
prior to any Archimedean `Real.log` or MeV unit conversion. -/
def traceRatioObservable (fBound fFree : F) : F :=
  fBound / fFree

theorem traceRatioObservable_eq_R (fBound fFree : F) :
    traceRatioObservable fBound fFree = traceRatioObservableR fBound fFree := by
  simp only [traceRatioObservable, traceRatioObservableR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Multiplicative composition of rational trace ratios over any field `F`
(the algebraic pre-image of additive log-binding composition). -/
theorem traceRatioObservable_mul (a₁ b₁ a₂ b₂ : F) :
    traceRatioObservable a₁ b₁ * traceRatioObservable a₂ b₂ =
      traceRatioObservable (a₁ * a₂) (b₁ * b₂) := by
  simp only [traceRatioObservable_eq_R]
  exact traceRatioObservableR_mul a₁ b₁ a₂ b₂

/-- Constructive `ev` interval soundness for a rational trace-ratio observable evaluated
under `E : CutEvaluation F K`. -/
theorem traceRatio_interval_sound {K : Type*} [LE K]
    (E : CutEvaluation F K) (fBound fFree : F) {lo hi : K}
    (hlo : (E.cut (traceRatioObservable fBound fFree)).lower lo)
    (hhi : (E.cut (traceRatioObservable fBound fFree)).upper hi) :
    lo ≤ hi := by
  rw [traceRatioObservable_eq_R] at hlo hhi
  exact traceRatioR_interval_sound E fBound fFree hlo hhi

/-- Constructive finite-resolution witness (`WithinResolution ε`) from accepted lower and upper
probes separated by at most `ε` in `K`. -/
theorem traceRatio_withinResolution_of_bounds {K : Type*}
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (E : CutEvaluation F K) (fBound fFree : F) {lo hi ε : K}
    (hlo : (E.cut (traceRatioObservable fBound fFree)).lower lo)
    (hhi : (E.cut (traceRatioObservable fBound fFree)).upper hi)
    (hgap : hi - lo ≤ ε) :
    (E.cut (traceRatioObservable fBound fFree)).WithinResolution ε := by
  rw [traceRatioObservable_eq_R] at hlo hhi ⊢
  exact traceRatioR_withinResolution_of_bounds E fBound fFree hlo hhi hgap

end TraceRatioCuts

end QOU.QBeta.DeltaLambdaBindingAssembly
