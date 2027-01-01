import QOU.Transcendental.MathlibExt.StokesLie.Germ.HoloOnZero

/-!
# Germs of solutions extend to the full preimage of the horizon: `continuous_back`

A step of `Germ`.

Archimedean step: T2 continuous_back
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem continuous_back (q : ℂˣ) (m : ℕ) : Continuous (back q m) :=
  continuous_const.mul continuous_id

end MathlibExt.StokesLie
