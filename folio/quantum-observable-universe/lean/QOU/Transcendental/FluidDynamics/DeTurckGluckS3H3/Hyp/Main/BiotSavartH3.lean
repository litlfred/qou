import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Main

/-!
# DeTurck–Gluck, Theorem 2: assembly: `biotSavartH3`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Main`.

Archimedean step: T3 `biotSavartH3`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory

namespace QOU.FluidDynamics.DeTurckGluck

/-- **DeTurck–Gluck, Theorem 2, on `H³`**, with finite energy for fields without divergence. -/
theorem biotSavartH3 : BiotSavartH3 := by
  refine fun n V hn hV hs => ?_
  have h := hV.mono hn
  have hB := h.BS hs
  refine ⟨hV.BS hs, H3.div_BS h hs, fun ⟨f, hf, e⟩ => H3.BS_grad h hs hf e, h.pot hs, H3.maxwell h hs, fun hd => ?_⟩
  have hc : ∀ y, H3.curl (H3.BS V) y = V y := fun y => by rw [H3.maxwell h hs, H3.grad_pot_zero hd, sub_zero]
  have hE := H3.memLp_BS h hs hd
  refine ⟨hE, hc, fun W hW hW2 hWd hWc => funext fun y => sub_eq_zero.1 ?_⟩
  refine H3.eq_zero (W := fun y => W y - H3.BS V y) (hW.sub hB) (hW2.sub hE) (fun x => ?_) (fun x => ?_) y
  · rw [H3.div_sub hW hB, hWd, H3.div_BS h hs, sub_zero]
  · rw [H3.curl_sub hW hB, hWc, hc, sub_self]

end QOU.FluidDynamics.DeTurckGluck
