import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.LintegralLine

/-!
# The absolute Gauss integral of two short, almost straight curves: `Tame.shift`

One step towards `lintegral_two_curves`; see `TwoCurves.lean`.

Archimedean step: T3 Tame.shift
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

/-- A curve run through from another starting time, perhaps backwards. -/
lemma Tame.shift {K L : ℝ} {u u' u'' : ℝ → E3} (h : Tame K L u u' u'') {ε : ℝ}
    (hε : ε = 1 ∨ ε = -1) (t : ℝ) (r : ℝ) (hr : r ∈ (fun r => t + ε * r) ⁻¹' Icc 0 L) :
    HasDerivWithinAt (fun r => u (t + ε * r)) (ε • u' (t + ε * r))
        ((fun r => t + ε * r) ⁻¹' Icc 0 L) r ∧
      HasDerivWithinAt (fun r => ε • u' (t + ε * r)) (u'' (t + ε * r))
        ((fun r => t + ε * r) ⁻¹' Icc 0 L) r := by
  have h1 : HasDerivWithinAt (fun r => t + ε * r) ε ((fun r => t + ε * r) ⁻¹' Icc 0 L) r := by
    simpa using (((hasDerivAt_id r).const_mul ε).const_add t).hasDerivWithinAt
  have hεε : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  refine ⟨(h.du _ hr).scomp r h1 fun x hx => hx, ?_⟩
  have h2 := ((h.du' _ hr).scomp r h1 fun x hx => hx).const_smul ε
  rwa [smul_smul, hεε, one_smul] at h2

end MathlibExt.KhesinClosed
