import QOU.Transcendental.HyperbolicVolume.Height.LintegralIciInvPowThree
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The height integral over a fan: `vol_above`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `vol_above`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- The part of hyperbolic space above the hemisphere of centre `o`, radius `R`, over `S`. -/
def above (o : ℂ) (R : ℝ) (S : Set ℂ) : Set H3 :=
  {p | p.z ∈ S ∧ R ^ 2 ≤ ‖p.z - o‖ ^ 2 + p.t ^ 2}

/-- The density left after integrating out the height: `1/(2(R² − |w − o|²))`. -/
noncomputable def heightDensity (o : ℂ) (R : ℝ) (w : ℂ) : ENNReal :=
  ENNReal.ofReal (1 / (2 * (R ^ 2 - ‖w - o‖ ^ 2)))

/-- **Integrating out the height.** Over a measurable shadow `S` inside the open disc, the
hyperbolic volume above the hemisphere is `∫_S 1/(2(R² − |w − o|²))`. -/
theorem vol_above {o : ℂ} {R : ℝ} {S : Set ℂ} (hS : MeasurableSet S)
    (hSR : S ⊆ Metric.ball o R) :
    H3.vol (above o R S) = ∫⁻ w in S, heightDensity o R w := by
  set E : Set (ℂ × ℝ) := {x | 0 < x.2 ∧ x.1 ∈ S ∧ R ^ 2 ≤ ‖x.1 - o‖ ^ 2 + x.2 ^ 2}
  have hE : H3.coords '' above o R S = E := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨q.pos, hq.1, hq.2⟩
    · rintro ⟨h1, h2, h3⟩; exact ⟨⟨x.1, x.2, h1⟩, ⟨h2, h3⟩, rfl⟩
  have hEm : MeasurableSet E := by
    refine (measurableSet_lt measurable_const measurable_snd).inter
      ((measurable_fst hS).inter (measurableSet_le (f := fun _ : ℂ × ℝ => R ^ 2)
        (g := fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2) measurable_const
        ((by fun_prop : Continuous fun x : ℂ × ℝ => ‖x.1 - o‖ ^ 2 + x.2 ^ 2).measurable)))
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    hE, H3.coordVol, withDensity_apply _ hEm,
    ← lintegral_indicator hEm]
  have hdens : Measurable fun x : ℂ × ℝ => ENNReal.ofReal ((x.2 ^ 3)⁻¹) := by fun_prop
  rw [lintegral_prod _ (hdens.indicator hEm).aemeasurable, ← lintegral_indicator hS]
  congr 1; funext w
  by_cases hw : w ∈ S
  · rw [indicator_of_mem hw]
    have hd : ‖w - o‖ < R := by
      have := hSR hw; rwa [Metric.mem_ball, Complex.dist_eq] at this
    have hpos : 0 < R ^ 2 - ‖w - o‖ ^ 2 := by nlinarith [norm_nonneg (w - o)]
    set c := √(R ^ 2 - ‖w - o‖ ^ 2)
    have hc : 0 < c := Real.sqrt_pos.mpr hpos
    have e : ∀ t : ℝ, E.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (w, t)
        = (Ici c).indicator (fun t => ENNReal.ofReal ((t ^ 3)⁻¹)) t := by
      intro t
      have : (w, t) ∈ E ↔ t ∈ Ici c := by
        simp only [E, mem_setOf_eq, mem_Ici, c]
        constructor
        · rintro ⟨h1, -, h3⟩
          exact Real.sqrt_le_iff.mpr ⟨h1.le, by linarith⟩
        · intro h
          have ht : 0 < t := hc.trans_le h
          refine ⟨ht, hw, ?_⟩
          nlinarith [Real.sq_sqrt hpos.le, pow_le_pow_left₀ hc.le h 2]
      by_cases ht : (w, t) ∈ E
      · rw [indicator_of_mem ht, indicator_of_mem (this.1 ht)]
      · rw [indicator_of_notMem ht, indicator_of_notMem fun h => ht (this.2 h)]
    simp only [e]
    rw [lintegral_indicator measurableSet_Ici, lintegral_Ici_inv_pow_three hc, heightDensity,
      Real.sq_sqrt hpos.le]
  · rw [indicator_of_notMem hw]
    have e : ∀ t : ℝ, E.indicator (fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)) (w, t) = 0 :=
      fun t => indicator_of_notMem (fun h => hw h.2.1) _
    simp only [e, lintegral_zero]

end QOU.HyperbolicVolume
