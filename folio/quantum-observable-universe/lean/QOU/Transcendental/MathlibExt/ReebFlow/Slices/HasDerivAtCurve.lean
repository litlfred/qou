import QOU.Transcendental.MathlibExt.ReebFlow.Slices.NormCurveLe

/-!
# Slices, step 4 of 5: `hasDerivAt_curve`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsPerturbation`.

Archimedean step: T3 hasDerivAt_curve
-/

set_option autoImplicit false

open Set Complex Topology

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

variable {n h}

section curve

variable {P : ℕ → ℝ × ℝ} {γ : ℕ → ℝ → ℝ × ℝ} {M : ℝ}

theorem hasDerivAt_curve (h0 : ∀ j < n, γ j 0 = P j) (h1 : ∀ j < n, γ j 1 = P (j + 1))
    (hγ : ∀ j < n, ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (γ j) (field (h j) (γ j t)) t) {θ : ℝ}
    (hθ : 0 ≤ θ) (hθ' : θ ≤ 2 * Real.pi) : HasDerivAt (curve n P γ)
      (∑ j ∈ Finset.range n, b n j (cexp (θ * I)) • field (h j) (curve n P γ θ)) θ := by
  have H : HasDerivAt (curve n P γ) (∑ j ∈ Finset.range n,
      b n j (cexp (θ * I)) • field (h j) (γ j (σ n j θ))) θ :=
    (HasDerivAt.fun_sum fun j hj => by
      rw [Finset.mem_range] at hj
      exact ((hγ j hj _ (σ_mem hj hθ hθ')).scomp θ (hasDerivAt_σ n j θ)).sub_const _).const_add _
  convert H using 1
  refine Finset.sum_congr rfl fun j hj => ?_
  rw [Finset.mem_range] at hj
  by_cases hb : b n j (cexp (θ * I)) = 0
  · rw [hb, zero_smul, zero_smul]
  · have hh := fun i (hi : i < n) => σ_of_b_ne_zero hj hθ hθ' hb hi
    rw [curve, sum_pieces_eq h0 h1 hj (fun i hi => (hh i (hi.trans hj)).1 hi) fun i hi => (hh i hi).2]

end curve

end MathlibExt.SliceFlow

end
