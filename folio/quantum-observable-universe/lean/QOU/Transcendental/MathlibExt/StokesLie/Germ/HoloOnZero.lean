import QOU.Transcendental.MathlibExt.StokesLie.Germ.HoloOnCongr

/-!
# Germs of solutions extend to the full preimage of the horizon: `holoOn_zero`

A step of `Germ`.

Archimedean step: T2 holoOn_zero
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem holoOn_zero (U : Set ℂˣ) : HoloOn U (fun _ => (0 : E)) :=
  fun _ _ => ⟨fun _ => 0, differentiableAt_const _, Eventually.of_forall fun _ => rfl⟩

end MathlibExt.StokesLie
