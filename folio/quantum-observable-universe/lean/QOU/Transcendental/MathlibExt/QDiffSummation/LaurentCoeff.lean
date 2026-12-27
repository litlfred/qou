import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Laurent coefficients of a function on the punctured plane

For `f` holomorphic on `ℂ \ {0}` with values in a complex Banach space, the `n`-th Laurent
coefficient is `(2πi)⁻¹ ∮ z^{-n-1} f(z) dz`. By Cauchy's theorem on an annulus the circle does not
matter.

Archimedean step: T1 laurentCoeff_eq
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- The `n`-th Laurent coefficient at `0` of a function on `ℂ \ {0}`. -/
noncomputable def laurentCoeff (f : ℂ → E) (n : ℤ) : E :=
  (2 * Real.pi * I : ℂ)⁻¹ • ∮ z in C(0, 1), z ^ (-n - 1) • f z

/-- The coefficient may be computed on every circle around `0`. -/
theorem laurentCoeff_eq {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ) (n : ℤ) {r : ℝ} (hr : 0 < r) :
    laurentCoeff f n = (2 * Real.pi * I : ℂ)⁻¹ • ∮ z in C(0, r), z ^ (-n - 1) • f z := by
  have hg : DifferentiableOn ℂ (fun z => z ^ (-n - 1) • f z) {0}ᶜ := fun z hz =>
    ((differentiableAt_zpow.2 (Or.inl hz)).differentiableWithinAt).smul (hf z hz)
  have key : ∀ {a b : ℝ}, 0 < a → a ≤ b → (∮ z in C(0, b), z ^ (-n - 1) • f z) =
      ∮ z in C(0, a), z ^ (-n - 1) • f z := by
    intro a b ha hab
    refine circleIntegral_eq_of_differentiable_on_annulus_off_countable ha hab
      Set.countable_empty (hg.continuousOn.mono ?_) ?_
    · rintro z ⟨-, hz⟩ rfl
      exact hz (mem_ball_self ha)
    · rintro z ⟨⟨-, hz⟩, -⟩
      refine hg.differentiableAt (isOpen_compl_singleton.mem_nhds ?_)
      rintro rfl
      exact hz (mem_closedBall_self ha.le)
  rw [laurentCoeff]
  rcases le_total r 1 with h | h
  · rw [key hr h]
  · rw [key one_pos h]

end MathlibExt.QDiffSummation
