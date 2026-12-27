import QOU.Transcendental.MathlibExt.TwoLevelSummation.Expansion.KMulBorelTerm

/-!
# The first transform and the expansion of the sum: `Avoids.laplace_borel`

A step of `Expansion`.

Archimedean step: T2 Avoids.laplace_borel
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- **The first transform.** For `|x|² < |p|` the Laplace integral of the `q`-Borel transform of
the square converges, and it is
`G(x) / (1 - x²/p)`. -/
theorem Avoids.laplace_borel (H : L.Avoids) {w : ℂ} (hw : w ∈ L.D)
    (hx : ‖Complex.exp w‖ ^ 2 < ‖Complex.exp L.ℓ‖) :
    HasSum (fun n => ∫ s, L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n ∂μ) (L.mid w) ∧
    (Summable fun n => ∫ s, ‖L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n‖ ∂μ) ∧
    L.laplace (fun u => ∑' n, borelTerm L.ℓ u n) w = L.mid w := by
  have hp := norm_pos_iff.2 (Complex.exp_ne_zero L.ℓ)
  have hr : ‖Complex.exp w ^ 2 / Complex.exp L.ℓ‖ < 1 := by
    rwa [norm_div, norm_pow, div_lt_one hp]
  have hi := integrable_K_mul hw H.bdd_cay
  have hint : ∀ n, Integrable (fun s => L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n) μ := fun n => by
    simp only [K_mul_borelTerm]
    exact ((integral_shift (fun u => L.K (u - w) * cay u) (2 * n)).2 hi).const_mul _
  have hval : ∀ n, ∫ s, L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n ∂μ =
      (Complex.exp w ^ 2 / Complex.exp L.ℓ) ^ n * L.G w := fun n => by
    simp only [K_mul_borelTerm]
    rw [integral_const_mul, (integral_shift (fun u => L.K (u - w) * cay u) _).1]
    rfl
  have hnorm : ∀ n, ∫ s, ‖L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n‖ ∂μ =
      ‖Complex.exp w ^ 2 / Complex.exp L.ℓ‖ ^ n * ∫ s, ‖L.K (L.ω s - w) * cay (L.ω s)‖ ∂μ :=
          fun n => by
    simp only [K_mul_borelTerm, norm_mul, norm_pow]
    rw [integral_const_mul, (integral_shift (fun u => ‖L.K (u - w)‖ * ‖cay u‖) _).1]
  have h1 : HasSum (fun n => ∫ s, L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n ∂μ) (L.mid w) := by
    simp only [hval]
    exact (hasSum_geometric_of_norm_lt_one hr).mul_right _
  have h2 : Summable fun n => ∫ s, ‖L.K (L.ω s - w) * borelTerm L.ℓ (L.ω s) n‖ ∂μ := by
    simp only [hnorm]
    exact (summable_geometric_of_lt_one (norm_nonneg _) hr).mul_right _
  refine ⟨h1, h2, ?_⟩
  rw [laplace]
  simp only [← tsum_mul_left]
  exact (hasSum_integral_of_summable_integral_norm hint h2).unique h1

end MathlibExt.TwoLevel.LaplaceKernel
