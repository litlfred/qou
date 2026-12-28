import QOU.Transcendental.MathlibExt.CauchyHeine.SectorCauchy

/-!
# A tempered function on a ray grows more slowly than an exponential

One step of the chain in `FurtherSingularities.lean`.

`t⁻ᴷ` is at most a constant times `e^{ε/t}`.

Archimedean step: T3 tempered_ray
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- A function with at most a power growth at `0`, on a ray of the left half disc. -/
theorem tempered_ray {r C : ℝ} {K : ℕ} {L : ℂ → ℂ} {u : ℂ} (hu : ‖u‖ = 1) (hu' : u.re ≤ 0)
    (dL : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → DifferentiableAt ℂ L τ)
    (hC : ∀ τ : ℂ, τ ≠ 0 → ‖τ‖ ≤ r → τ.re ≤ 0 → ‖τ ^ K * L τ‖ ≤ C) :
    AEStronglyMeasurable (fun t : ℝ => L (t * u)) (volume.restrict (Ioc 0 r)) ∧
      ∀ ε : ℝ, 0 < ε → ∃ C' : ℝ, ∀ t ∈ Ioc 0 r, ‖L (t * u)‖ ≤ C' * Real.exp (ε / t) := by
  have geo : ∀ t ∈ Ioc 0 r, (t : ℂ) * u ≠ 0 ∧ ‖(t : ℂ) * u‖ = t ∧ ((t : ℂ) * u).re ≤ 0 := fun t ht => by
    have n : ‖(t : ℂ) * u‖ = t := by rw [norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg ht.1.le]
    refine ⟨by rw [← norm_pos_iff, n]; exact ht.1, n, ?_⟩
    rw [re_ofReal_mul]; exact mul_nonpos_of_nonneg_of_nonpos ht.1.le hu'
  refine ⟨ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioc, fun ε hε => ?_⟩
  · obtain ⟨a, b, c⟩ := geo t ht
    exact ((dL _ a (b.trans_le ht.2) c).continuousAt.comp (f := fun t : ℝ => (t : ℂ) * u)
      (by fun_prop)).continuousWithinAt
  · refine ⟨C * (K.factorial / ε ^ K), fun t ht => ?_⟩
    obtain ⟨a, b, c⟩ := geo t ht
    have k := hC _ a (b.trans_le ht.2) c
    rw [norm_mul, norm_pow, b] at k
    have f := Real.pow_div_factorial_le_exp (ε / t) (div_pos hε ht.1).le K
    have p := ht.1
    have C0 : 0 ≤ C := le_trans (by positivity) k
    calc ‖L (t * u)‖ = t ^ K * ‖L (t * u)‖ * (K.factorial / ε ^ K) * ((ε / t) ^ K / K.factorial) := by
          rw [div_pow]; field_simp
      _ ≤ _ := by gcongr

end Complex.CauchyHeine
