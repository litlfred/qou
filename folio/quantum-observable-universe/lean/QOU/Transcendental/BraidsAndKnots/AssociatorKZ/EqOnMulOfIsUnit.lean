import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.EqOnOfIsKZSol

/-!
# `AssociatorKZ`, step 6 of 13: `eqOn_mul_of_isUnit`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `eqOn_mul_of_isUnit`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- **Connection matrix from one invertible value.** If `G` and `X` solve KZ on `(0, 1)` and
`G(t*)` is a unit, then `X = G · (G(t*)⁻¹ X(t*))` on `(0, 1)`. -/
theorem eqOn_mul_of_isUnit {A B : R} {G X : ℝ → R} (hG : IsKZSol A B G) (hX : IsKZSol A B X)
    {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) (hu : IsUnit (G t)) :
    EqOn X (fun s => G s * (Ring.inverse (G t) * X t)) (Ioo 0 1) :=
  eqOn_of_isKZSol hX (hG.mul_const _) ht (by rw [Ring.mul_inverse_cancel_left _ _ hu])

end QOU.KZ.AssociatorKZ
