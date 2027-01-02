import Mathlib.Topology.Algebra.Group.Units
import QOU.Transcendental.MathlibExt.ConeMeasure.ImageMemNhds

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 5 of 11: `eventually_sandwich_mem`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.eventually_sandwich_mem`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem eventually_sandwich_mem (g₀ : Aˣ) {B : Set (Herm A)} (hB : IsOpen B)
    (hB₁ : 1 ∈ B) : ∀ᶠ p : Aˣ × Herm A in 𝓝 (1, square g₀),
      sandwich (↑(g₀ * p.1)⁻¹ : A) (star (↑(g₀ * p.1)⁻¹ : A)) p.2 ∈ B := by
  let i (p : Aˣ × Herm A) : Aˣ × Herm A := ((g₀ * p.1)⁻¹, p.2)
  have hi : Continuous i :=
    ((continuous_const.mul continuous_fst).inv).prodMk continuous_snd
  have hc : Continuous fun p => sandwich ((i p).1 : A) (star ((i p).1 : A)) (i p).2 :=
    Continuous.comp (g := fun p : Aˣ × Herm A => sandwich (p.1 : A) (star (p.1 : A)) p.2)
      continuous_sandwich hi
  have h₀ : sandwich ((i (1, square g₀)).1 : A) (star ((i (1, square g₀)).1 : A))
      (i (1, square g₀)).2 = 1 := by
    have h : i (1, square g₀) = (g₀⁻¹, square g₀) := by
      simp only [i, mul_one]
    rw [h]
    exact sandwich_inv_sandwich g₀ 1
  refine hc.continuousAt.eventually (hB.mem_nhds ?_)
  exact (congrArg (· ∈ B) h₀).mpr hB₁

end MathlibExt.HermitianSquares
