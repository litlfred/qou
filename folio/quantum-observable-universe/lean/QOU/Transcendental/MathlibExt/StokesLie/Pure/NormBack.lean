import QOU.Transcendental.MathlibExt.StokesLie.Pure.SpiralProdSucc

/-!
# Solutions of a pure equation on a sector: `norm_back`

A step of `Pure`.

Archimedean step: T2 norm_back
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

theorem norm_back (q z : ℂˣ) (m : ℕ) :
    ‖((back q m z : ℂˣ) : ℂ)‖ = (‖(q : ℂ)‖⁻¹) ^ m * ‖(z : ℂ)‖ := by
  simp [back]

end MathlibExt.StokesLie
