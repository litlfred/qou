import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula.TendstoAllSectors

/-!
# `EvenPeriodic.tendsto_rat`

A step of `LimitFormula`.

Archimedean step: T2 EvenPeriodic.tendsto_rat
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- At a rational point where there is a vertical limit, there is a limit in every sector. -/
theorem EvenPeriodic.tendsto_rat (h : EvenPeriodic N g) (r : ℚ) {L : ℂ}
    (hL : Tendsto (fun t : ℝ => partialTheta g (r + I * t)) (𝓝[>] 0) (𝓝 L)) {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (fun u => partialTheta g (r + u)) (𝓝[sector δ] 0) (𝓝 L) := by
  have h1 := h.twist r (h.mean_of_limit r hL)
  have h2 : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → Tendsto (fun u => partialTheta g (r + u)) (𝓝[sector δ] 0)
      (𝓝 ((∑' l, medCoeff (N * r.den) (PartialTheta.twist g r) l))) := fun δ h3 h4 =>
    (h1.tendsto_partialTheta h3 h4).congr' (eventually_nhdsWithin_of_forall fun w hw =>
      (h.partialTheta_add r (sector_im h3 hw)).symm)
  have h3 := (h2 1 one_pos le_rfl).comp (tendsto_vertical le_rfl)
  rw [tendsto_nhds_unique hL h3]
  exact tendsto_all_sectors h2 hδ

end MathlibExt.PartialTheta
