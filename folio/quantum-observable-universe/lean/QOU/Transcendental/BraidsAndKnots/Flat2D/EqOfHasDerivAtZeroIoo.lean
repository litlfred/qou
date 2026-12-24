import QOU.Transcendental.BraidsAndKnots.Flat2D.HasDerivAtInverseMul

/-!
# `Flat2D`, step 14 of 15: `eq_of_hasDerivAt_zero_Ioo`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 eq_of_hasDerivAt_zero_Ioo
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem eq_of_hasDerivAt_zero_Ioo {h : ℝ → R} {a b : ℝ}
    (hh : ∀ x ∈ Ioo a b, HasDerivAt h 0 x) {x y : ℝ} (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) :
    h x = h y :=
  isOpen_Ioo.is_const_of_deriv_eq_zero isPreconnected_Ioo
    (fun z hz => (hh z hz).differentiableAt.differentiableWithinAt)
    (fun z hz => (hh z hz).deriv) hx hy

end QOU.KZ.Flat2D
