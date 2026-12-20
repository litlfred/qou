import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction

/-!
# `MuonCarrierHeckeObstruction`, step 2 of 6: `rational_chart_leading_coeff_hbar`

Split from `QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rational_chart_leading_coeff_hbar
-/

namespace QOU.Transcendental.MuonCarrierHeckeObstruction

open Filter Topology Polynomial

/-- **The same with the corpus's `ℏ_q = 1 − q⁻¹`.** If `ℏ_q² · P(q)/Q(q) → V ≠ 0` as `q → 1`,
then `V ∈ K`. So a finite Hecke chart with `w_μ/w_e ~ Vol(4₁)/ℏ_q²` forces `Vol(4₁) ∈ K`. -/
theorem rational_chart_leading_coeff_hbar {K : Type*} [Field K] [Algebra K ℝ]
    (P Q : K[X]) (hQ : Q ≠ 0) (V : ℝ) (hV : V ≠ 0)
    (hlim : Tendsto (fun q : ℝ => (1 - q⁻¹) ^ 2 * (aeval q P / aeval q Q)) (𝓝[≠] 1)
      (𝓝 V)) :
    ∃ r : K, algebraMap K ℝ r = V := by
  refine rational_chart_leading_coeff P Q hQ V hV ?_
  have hq2 : Tendsto (fun q : ℝ => q ^ 2) (𝓝[≠] 1) (𝓝 1) := by
    have : Tendsto (fun q : ℝ => q ^ 2) (𝓝 1) (𝓝 ((1 : ℝ) ^ 2)) :=
      (continuous_pow 2).tendsto 1
    simpa using this.mono_left nhdsWithin_le_nhds
  have hprod := hq2.mul hlim
  rw [one_mul] at hprod
  refine hprod.congr' ?_
  have hnz : ∀ᶠ q in 𝓝[≠] (1 : ℝ), q ≠ 0 := by
    have : ∀ᶠ q in 𝓝 (1 : ℝ), q ≠ 0 := eventually_ne_nhds one_ne_zero
    exact nhdsWithin_le_nhds this
  filter_upwards [hnz] with q hq
  field_simp

end QOU.Transcendental.MuonCarrierHeckeObstruction
