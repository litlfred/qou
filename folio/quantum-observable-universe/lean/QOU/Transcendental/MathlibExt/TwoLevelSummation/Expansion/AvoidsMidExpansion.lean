import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.AvoidsGExpansion

/-!
# The first transform and the expansion of the sum: `Avoids.mid_expansion`

A step of `Expansion`.

Archimedean step: T2 Avoids.mid_expansion
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The expansion of the first sum**, with a bounded remainder on the path. -/
theorem Avoids.mid_expansion (H : L.Avoids) (N : ℕ) : ∃ b : ℂ → ℂ, L.Bdd b ∧ ∀ s,
    L.mid (L.ω s) = ∑ m ∈ range N, midCoeff (Complex.exp L.ℓ) m * Complex.exp (L.ω s) ^ m +
      Complex.exp (L.ω s) ^ N * b (L.ω s) := by
  obtain ⟨r, hr, hG⟩ := H.G_expansion N
  -- `(1 - x²/p) T_N = Γ_N - x^N (a + b x)` for the partial sums
  have key : ∀ p : ℂ, ∃ a b : ℂ,
      (midCoeff p N = cayCoeff N * p ^ (N * (N - 1) / 2) + a) ∧
      (midCoeff p (N + 1) = cayCoeff (N + 1) * p ^ ((N + 1) * N / 2) + b) ∧
      ∀ x : ℂ, (1 - x ^ 2 / p) * ∑ m ∈ range N, midCoeff p m * x ^ m =
        ∑ m ∈ range N, cayCoeff m * p ^ (m * (m - 1) / 2) * x ^ m - x ^ N * (a + b * x) :=
            fun p => by
    clear hG
    induction N with
    | zero => exact ⟨0, 0,
        by simp [midCoeff, cayCoeff], by simp [midCoeff, cayCoeff], fun x => by simp⟩
    | succ N ih =>
      obtain ⟨a, b, ha, hb, h⟩ := ih
      refine ⟨b, midCoeff p N / p, hb, ?_, fun x => ?_⟩
      · rw [midCoeff, cayCoeff, if_neg (by omega)]
      · rw [sum_range_succ, mul_add, h, sum_range_succ, ha]
        ring
  obtain ⟨a, b, -, -, h⟩ := key (Complex.exp L.ℓ)
  obtain ⟨M₂, hM₂⟩ := H.bdd₂
  obtain ⟨M₃, hM₃⟩ := H.bdd₃
  have b2 : L.Bdd fun u => (1 - Complex.exp u ^ 2 / Complex.exp L.ℓ)⁻¹ :=
      .of_measurable (by fun_prop) hM₂
  have b3 : L.Bdd fun u => Complex.exp u * (1 - Complex.exp u ^ 2 / Complex.exp L.ℓ)⁻¹ :=
    .of_measurable (by fun_prop) hM₃
  refine ⟨_, (b2.mul (hr.add (.const a))).add ((Bdd.const b).mul b3), fun s => ?_⟩
  have hs := inv_mul_cancel₀ (H.ne₂ s)
  have h1 := h (Complex.exp (L.ω s))
  rw [mid, hG _ (L.ω_mem s)]
  linear_combination (-(1 - Complex.exp (L.ω s) ^ 2 / Complex.exp L.ℓ)⁻¹) * h1 +
    (∑ m ∈ range N, midCoeff (Complex.exp L.ℓ) m * Complex.exp (L.ω s) ^ m) * hs

end MathlibExt.TwoLevel.LaplaceKernel
