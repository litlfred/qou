import QOU.Transcendental.MathlibExt.QAlien.Theta.NeIff

/-!
# The theta function as a function of the variable and the direction: `comp_holo`

A step of `Theta`.

Archimedean step: T1 comp_holo
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology MathlibExt.QDiffSummation

namespace IsTheta

variable {q : ℂ} {Θ : ℂ → ℂ} (h : IsTheta q Θ)

include h

theorem comp_holo {c : ℂ} (hc : c ≠ 0) : DifferentiableOn ℂ (fun z => Θ (z / c)) {0}ᶜ :=
  h.holo.comp (by fun_prop) fun _ hz => div_ne_zero hz hc

end IsTheta

end MathlibExt.QAlien
