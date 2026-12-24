import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.ExistsGenericMemBall

/-!
# `ConfGeneric`, step 6 of 9: `phiForm_apply`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 phiForm_apply
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- The form `φ_x = L₁(x) L₂ − L₂(x) L₁`. -/
noncomputable def phiForm (x : Fin (m + 1) → ℂ) (q : PairPair m) :
    (Fin (m + 1) → ℂ) →ₗ[ℝ] ℝ :=
  tieL q.1.1 q.1.2.1 x • tieL q.1.2.2.1 q.1.2.2.2 - tieL q.1.2.2.1 q.1.2.2.2 x • tieL q.1.1 q.1.2.1

lemma phiForm_apply (x : Fin (m + 1) → ℂ) (q : PairPair m) (z : Fin (m + 1) → ℂ) :
    phiForm x q z = tieL q.1.1 q.1.2.1 x * tieL q.1.2.2.1 q.1.2.2.2 z -
      tieL q.1.2.2.1 q.1.2.2.2 x * tieL q.1.1 q.1.2.1 z := rfl

end KZHolonomy
