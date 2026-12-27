import QOU.Transcendental.MathlibExt.StokesLie.Germ.HoloOnContinuousOn

/-!
# Germs of solutions extend to the full preimage of the horizon: `HoloOn.mono`

A step of `Germ`.

Archimedean step: T2 HoloOn.mono
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem HoloOn.mono {U V : Set ℂˣ} {X : ℂˣ → E} (h : HoloOn U X) (hV : V ⊆ U) : HoloOn V X :=
  fun z hz => h z (hV hz)

end MathlibExt.StokesLie
