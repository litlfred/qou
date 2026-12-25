import QOU.Transcendental.HyperbolicVolume.Straightening
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Topology

/-!
# The action of `SL₂(ℂ)` on `H³` is continuous in the group element

Archimedean step: T3 continuous_smulH_left
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex QOU.FluidDynamics

/-- `g ↦ g y` is continuous. -/
theorem continuous_smulH_left (y : H3) : Continuous fun g : SL2 => smulH g y := by
  refine continuous_coords_ptOf (Y := fun g : SL2 => hermAct (ent g) (liftH y)) ?_ _ _
  have hj : Continuous fun z : ℂ => (starRingEnd ℂ) z := continuous_conj
  have key : ∀ (r : ℝ) (w : ℂ) (r' : ℝ), Continuous fun x : ℂ × ℂ × ℂ × ℂ =>
      (r * (x.1 * (starRingEnd ℂ) x.2.2.1) + x.2.1 * (starRingEnd ℂ) x.2.2.1 * (starRingEnd ℂ) w +
        x.1 * (starRingEnd ℂ) x.2.2.2 * w + r' * (x.2.1 * (starRingEnd ℂ) x.2.2.2) : ℂ) := by
    intro r w r'
    fun_prop
  have h : Continuous (entries (R := ℂ)) := continuous_induced_dom
  have h1 := continuous_fst.comp h
  have h2 := continuous_fst.comp (continuous_snd.comp h)
  have h3 := continuous_fst.comp (continuous_snd.comp (continuous_snd.comp h))
  have h4 := continuous_snd.comp (continuous_snd.comp (continuous_snd.comp h))
  have k0 := (key (liftH y).1 (liftH y).2.1 (liftH y).2.2).comp (h1.prodMk (h2.prodMk (h1.prodMk h2)))
  have k1 := (key (liftH y).1 (liftH y).2.1 (liftH y).2.2).comp (h1.prodMk (h2.prodMk (h3.prodMk h4)))
  have k2 := (key (liftH y).1 (liftH y).2.1 (liftH y).2.2).comp (h3.prodMk (h4.prodMk (h3.prodMk h4)))
  exact (Complex.continuous_re.comp k0).prodMk (k1.prodMk (Complex.continuous_re.comp k2))

end QOU.HyperbolicVolume
