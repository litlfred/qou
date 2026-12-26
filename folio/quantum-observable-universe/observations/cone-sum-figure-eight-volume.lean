import QOU.Transcendental.ConeJacksonLimit.FigureEightConeSum

/-!
# The figure-eight volume as a double Jackson sum

Backs `prop:cone-sum-figure-eight-volume`: the ring identity (`cone_double_telescope`), the continuity of
the Bloch–Wigner function and its vanishing on `ℝ`, and the limit of the cone sums. No measured value.
-/

set_option autoImplicit false

universe u v

open Finset Filter Topology QOU.MassTheory.ConeJacksonVolume QOU.Archimedean.FiveTermProof
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.KnotComplementVolume

namespace QOU.MassTheory.ConeSumFigureEight

/-- **The figure-eight volume as a double Jackson sum over a cone.** -/
theorem cone_sum_figure_eight_volume :
    (∀ (R : Type u) (M : Type v) [CommRing R] [AddCommGroup M] (p : R) (F : R → M) (N : ℕ),
      ∑ a ∈ range N, ∑ b ∈ range N, jacksonDiff p (jacksonDiff p F) (p ^ (a + b))
        = F 1 - 2 • F (p ^ N) + F (p ^ (2 * N))) ∧
    (Continuous blochD ∧ ∀ r : ℝ, blochD (r : ℂ) = 0) ∧
    ∀ F : ℝ → ℝ, (∀ x, F x = 2 * blochD (Complex.exp ((Real.pi / 3 : ℝ) * Complex.I) * x)) →
      Continuous F ∧ F 0 = 0 ∧ F 1 = (quotientVolume rileyGroup₄₁).toReal ∧
      ∀ p : ℝ, 0 ≤ p → p < 1 → Tendsto (fun N : ℕ => (∑ a ∈ range N, ∑ b ∈ range N,
          jacksonDiff p (jacksonDiff p F) (p ^ (a + b))) / (1 - p) ^ 2) atTop
        (𝓝 ((quotientVolume rileyGroup₄₁).toReal / (1 - p) ^ 2)) := by
  refine ⟨fun R M _ _ p F N => cone_double_telescope p F N, ⟨continuous_blochD, blochD_ofReal⟩,
    fun F hF => ?_⟩
  have h := ConeJacksonLimit.tendsto_cone_volume le_rfl zero_lt_one F hF
  exact ⟨h.1, h.2.1, h.2.2.1, fun p h0 h1 =>
    (ConeJacksonLimit.tendsto_cone_volume h0 h1 F hF).2.2.2⟩

end QOU.MassTheory.ConeSumFigureEight
