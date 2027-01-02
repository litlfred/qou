import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.Point
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner

/-!
# Straight simplices with vertices near a point stay near the point

Archimedean step: T3 straightPt_near
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint

/-- **Small straight simplices.** -/
theorem straightPt_near (n : ℕ) {y : Fin 3 → ℝ} (hy : 0 < y 2) {B : Set (Fin 3 → ℝ)} (hB : B ∈ 𝓝 y) :
    ∃ B' : Set (Fin 3 → ℝ), IsOpen B' ∧ y ∈ B' ∧ B' ⊆ B ∧ ∀ v : Fin (n + 1) → Fin 3 → ℝ, (∀ i, v i ∈ B') → ∀ q ∈ corner ℝ n, 0 < rad v q ∧ straightPt v q ∈ B := by
  have hb : ∀ i, Continuous fun q : Fin n → ℝ => baryCoord q i := fun i => by
    refine Fin.cases ?_ (fun j => ?_) i
    · show Continuous fun q : Fin n → ℝ => 1 - ∑ j, q j
      fun_prop
    · exact continuous_apply j
  have hm : ∀ k, Continuous fun z : (Fin (n + 1) → Fin 3 → ℝ) × (Fin n → ℝ) => meanCoord z.1 z.2 k := fun k =>
    continuous_finset_sum _ fun i _ => ((hb i).comp continuous_snd).mul (by fun_prop)
  have hr : Continuous fun z : (Fin (n + 1) → Fin 3 → ℝ) × (Fin n → ℝ) => rad z.1 z.2 :=
    ((continuous_finset_sum _ fun i _ => ((hb i).comp continuous_snd).mul (by fun_prop)).sub ((hm 0).pow 2)).sub ((hm 1).pow 2)
  have hp : Continuous fun z : (Fin (n + 1) → Fin 3 → ℝ) × (Fin n → ℝ) => straightPt z.1 z.2 := continuous_pi fun k => by
    fin_cases k
    exacts [hm 0, hm 1, Real.continuous_sqrt.comp hr]
  have c1 : ∀ q k, meanCoord (fun _ : Fin (n + 1) => y) q k = y k := fun q k => by
    show ∑ i, baryCoord q i * y k = y k
    rw [← Finset.sum_mul, sum_baryCoord, one_mul]
  have c2 : ∀ q : Fin n → ℝ, rad (fun _ : Fin (n + 1) => y) q = y 2 ^ 2 := fun q => by
    rw [rad, c1, c1, ← Finset.sum_mul, sum_baryCoord]; ring
  have c3 : ∀ q : Fin n → ℝ, straightPt (fun _ : Fin (n + 1) => y) q = y := fun q => funext fun k => by
    fin_cases k
    · exact c1 q 0
    · exact c1 q 1
    · show Real.sqrt (rad (fun _ => y) q) = y 2
      rw [c2, Real.sqrt_sq hy.le]
  have h : ∀ᶠ v in 𝓝 (fun _ : Fin (n + 1) => y), ∀ q ∈ corner ℝ n, 0 < rad v q ∧ straightPt v q ∈ B := by
    refine (isCompact_corner n).eventually_forall_of_forall_eventually fun q _ => ?_
    refine (hr.continuousAt.eventually (lt_mem_nhds ?_)).and (hp.continuousAt.eventually ?_)
    · show 0 < rad (fun _ => y) q
      rw [c2]; positivity
    · show ∀ᶠ p in 𝓝 (straightPt (fun _ => y) q), p ∈ B
      rw [c3]; exact hB
  rw [nhds_pi] at h
  obtain ⟨I, -, t, ht, hI⟩ := mem_pi.1 h
  have h2 : (B ∩ ⋂ i, t i) ∈ 𝓝 y := inter_mem hB (iInter_mem.2 ht)
  obtain ⟨B', h3, h4, h5⟩ := mem_nhds_iff.1 h2
  exact ⟨B', h4, h5, fun p hp => (h3 hp).1, fun v hv q hq => hI (fun i _ => Set.mem_iInter.1 (h3 (hv i)).2 i) q hq⟩

end QOU.HyperbolicVolume.Neumann
