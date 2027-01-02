import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.LintegralAffine
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Structure
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.VolApply

/-!
# Hyperbolic 3-space as a group: structure

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

instance : vol.IsMulLeftInvariant where
  map_mul_left_eq_self h := by
    refine Measure.ext fun s hs => ?_
    have hc : Continuous fun x : H3 => h * x := continuous_const.mul continuous_id
    have hm := isOpenEmbedding_coords.measurableEmbedding.measurableSet_image.2 hs
    rw [Measure.map_apply hc.measurable hs, vol_apply (hc.measurable hs), vol_apply hs]
    have hd : Measurable fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹) := by fun_prop
    have hb := h.pos
    have e : ∀ p : ℂ × ℝ, (coords '' ((fun x => h * x) ⁻¹' s)).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) p =
        ENNReal.ofReal (h.t ^ 3) * (coords '' s).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹))
          (h.z + h.t * p.1, h.t * p.2) := fun p => by
      have iff : p ∈ coords '' ((fun x => h * x) ⁻¹' s) ↔ (h.z + h.t * p.1, h.t * p.2) ∈ coords '' s := by
        constructor
        · rintro ⟨x, hx, rfl⟩; exact ⟨h * x, hx, rfl⟩
        · rintro ⟨x, hx, e⟩
          have e1 : x.z = h.z + h.t * p.1 := congrArg Prod.fst e
          have e2 : x.t = h.t * p.2 := congrArg Prod.snd e
          have hp : 0 < p.2 := (mul_pos_iff_of_pos_left hb).1 (e2 ▸ x.pos)
          refine ⟨⟨p.1, p.2, hp⟩, ?_, rfl⟩
          have : h * ⟨p.1, p.2, hp⟩ = x := H3.ext e1.symm e2.symm
          change h * ⟨p.1, p.2, hp⟩ ∈ s
          rwa [this]
      by_cases hp : p ∈ coords '' ((fun x => h * x) ⁻¹' s)
      · rw [indicator_of_mem hp, indicator_of_mem (iff.1 hp), ← ENNReal.ofReal_mul (by positivity)]
        congr 1
        rw [mul_pow, mul_inv, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]
      · rw [indicator_of_notMem hp, indicator_of_notMem (fun h => hp (iff.2 h)), mul_zero]
    simp only [e]
    have hmeas : Measurable fun p : ℂ × ℝ =>
        (coords '' s).indicator (fun p : ℂ × ℝ => ENNReal.ofReal ((p.2 ^ 3)⁻¹)) (h.z + h.t * p.1, h.t * p.2) :=
      (hd.indicator hm).comp (f := fun p : ℂ × ℝ => (h.z + h.t * p.1, h.t * p.2)) (by fun_prop)
    rw [lintegral_const_mul _ hmeas, lintegral_affine h.z hb (hd.indicator hm), ← mul_assoc,
      ← ENNReal.ofReal_mul (by positivity), mul_inv_cancel₀ (by positivity), ENNReal.ofReal_one, one_mul]

/-- The flows. -/
noncomputable def flow (a : Fin 3) (s : ℝ) : H3 :=
  ⟨⟨if a = 0 then s else 0, if a = 1 then s else 0⟩, if a = 2 then exp s else 1, by split_ifs <;> positivity⟩

end QOU.FluidDynamics.H3
