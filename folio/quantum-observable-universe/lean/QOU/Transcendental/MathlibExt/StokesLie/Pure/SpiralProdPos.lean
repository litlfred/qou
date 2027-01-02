import QOU.Transcendental.MathlibExt.StokesLie.Pure.SpiralProdEq

/-!
# Solutions of a pure equation on a sector: `spiralProd_pos`

A step of `Pure`.

Archimedean step: T2 spiralProd_pos
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

theorem spiralProd_pos (q z : ℂˣ) (m : ℕ) : 0 < spiralProd q z m :=
  Finset.prod_pos fun _ _ => norm_pos_iff.2 (Units.ne_zero _)

end MathlibExt.StokesLie
