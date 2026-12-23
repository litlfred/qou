import QOU.Transcendental.MathlibExt.ReebFlow.Slices.PathPieces

/-!
# Slices, step 3 of 5: `norm_curve_le`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsPerturbation`.

Archimedean step: T3 norm_curve_le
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

/-- The curve that follows the pieces one after the other. -/
def curve (n : ℕ) (P : ℕ → ℝ × ℝ) (γ : ℕ → ℝ → ℝ × ℝ) (θ : ℝ) : ℝ × ℝ :=
  P 0 + ∑ j ∈ Finset.range n, (γ j (σ n j θ) - P j)

theorem norm_curve_le (hP : ∀ j, ‖P j‖ ≤ M) (h0 : ∀ j < n, γ j 0 = P j)
    (h1 : ∀ j < n, γ j 1 = P (j + 1)) (hγ : ∀ j < n, ∀ t ∈ Icc (0 : ℝ) 1, ‖γ j t‖ ≤ M) {θ : ℝ}
    (hθ : 0 ≤ θ) (hθ' : θ ≤ 2 * Real.pi) : ‖curve n P γ θ‖ ≤ M := by
  classical
  by_cases h : ∃ i, i < n ∧ σ n i θ ≠ 1
  · have hs := Nat.find_spec h
    rw [curve, sum_pieces_eq h0 h1 hs.1 (fun i hi => by
      by_contra hn; exact Nat.find_min h hi ⟨hi.trans hs.1, hn⟩)
      fun i hi hij => σ_order hij hi hθ hθ' hs.2]
    exact hγ _ hs.1 _ (σ_mem hs.1 hθ hθ')
  · push_neg at h
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simpa [curve] using hP 0
    · have hn' : n - 1 < n := by omega
      rw [curve, sum_pieces_eq h0 h1 hn' (fun i hi => h i (hi.trans hn')) fun i hi hij => absurd hij (by omega)]
      exact hγ _ hn' _ (σ_mem hn' hθ hθ')

end curve

end MathlibExt.SliceFlow

end
