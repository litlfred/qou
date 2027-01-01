import QOU.Transcendental.MathlibExt.StokesLie.Pure.NormBack

/-!
# Solutions of a pure equation on a sector: `spiralProd_eq`

A step of `Pure`.

Archimedean step: T2 spiralProd_eq
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

theorem spiralProd_eq (q z : ℂˣ) (m : ℕ) :
    spiralProd q z m = ‖(z : ℂ)‖ ^ m * ∏ l ∈ Finset.range m, (‖(q : ℂ)‖⁻¹) ^ (l + 1) := by
  simp only [spiralProd, norm_back, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_range]
  ring

end MathlibExt.StokesLie
