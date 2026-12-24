import QOU.Transcendental.MathlibExt.BasicForms
import QOU.Transcendental.MathlibExt.ExactInvariantForm
import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth

/-!
# An invariant form that is exact for a discrete group is zero, step 1 of 2: `growth_pullNormalise`

The overview is in `QOU.Transcendental.MathlibExt.ExactFormGrowth`.

Archimedean step: T3 `SquareIntegrableForms.growth_pullNormalise`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  HomogeneousFunction TopologicalSpace
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A] {Γ : Type} [Group Γ]
  {E : Type} [NormedAddCommGroup E]

section Growth

variable [NormedSpace ℝ E] {n : ℕ}

omit [FiniteDimensional ℝ A] [NormOneClass A] in
/-- The growth of the pullback along the normalisation. -/
theorem growth_pullNormalise (N : HomogeneousFunction A) {S : Set Aˣ} {H : S → ℝ}
    (hH : ∀ g, 1 ≤ H g) {e : ℕ} {ξ : smoothForms E (cone A) n}
    (h : ∀ j, ∃ C, 0 ≤ C ∧ ∀ g : S, ‖iteratedFDeriv ℝ j (pullAct (N.unit g) ξ).1 1‖ ≤
      C * H g ^ (e + j)) :
    Growth (fun g : S => (sandwich ((g : Aˣ) : A) (star ((g : Aˣ) : A)) : Herm A →L[ℝ] Herm A))
      (fun g => (action A).mapsTo g) 1 H e (N.pullNormalise ξ) := fun j => by
  obtain ⟨C, hC, h₁⟩ := exists_norm_iteratedFDeriv_pull_le (F := E) (n := n) N.contDiffOn_normalise
    N.normalise_mapsTo (one_mem_squares (A := A)) j
  choose C' hC' h' using h
  have hs : 0 ≤ ∑ i ∈ Finset.range (j + 1), C' i := Finset.sum_nonneg fun i _ => hC' i
  refine ⟨C * ∑ i ∈ Finset.range (j + 1), C' i, mul_nonneg hC hs, fun g => ?_⟩
  change ‖iteratedFDeriv ℝ j (pullAct (g : Aˣ) (N.pullNormalise ξ)).1 1‖ ≤ _
  rw [N.pull_normalise_act, mul_assoc]
  refine h₁ _ _ fun i hi => ?_
  have hN₁ : N.toFun 1 = 1 := (congrArg N.toFun (one_smul ℝ _)).symm.trans (N.smul_one 1 one_pos)
  have hN₂ : N.normalise 1 = 1 := by
    rw [HomogeneousFunction.normalise, hN₁, inv_one, one_smul]
  rw [hN₂]
  exact (h' i g).trans (mul_le_mul (Finset.single_le_sum (f := C') (fun i _ => hC' i)
    (Finset.mem_range.2 (Nat.lt_succ_of_le hi))) (pow_le_pow_right₀ (hH g) (by omega))
    (pow_nonneg (zero_le_one.trans (hH g)) _) hs)

end Growth

end MathlibExt.SquareIntegrableForms
