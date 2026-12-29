import QOU.Core.VectorAction
import Mathlib.Algebra.Regular.Basic

/-!
# A matrix with three eigenlines is a scalar

The three lines are in general position: their brackets can be cancelled. The ring is any commutative ring.
-/

set_option autoImplicit false

namespace QOU.Core.VectorAction

open QOU.Core.MobiusDivisionRing

variable {R : Type*} [CommRing R]

/-- **An element of `SL(2, R)` with three eigenlines in general position is a scalar**, with square `1`. -/
theorem scalar_of_three (g : SL2 R) {u v w : Fin 2 → R} (huv : IsLeftRegular (br u v)) (huw : IsLeftRegular (br u w)) (hvw : IsLeftRegular (br v w))
    {a b c : R} (hu : act g u = a • u) (hv : act g v = b • v) (hw : act g w = c • w) : g 1 0 = 0 ∧ g 0 1 = 0 ∧ g 0 0 * g 0 0 = 1 := by
  have hs : ∀ {u v : Fin 2 → R} {a b : R}, IsLeftRegular (br u v) → act g u = a • u → act g v = b • v → a * b = 1 := fun {u v a b} h hu hv => by
    have := br_act g u v
    rw [hu, hv, br_smul_left, br_smul_right] at this
    exact h (by show br u v * _ = br u v * _; linear_combination this)
  have e1 := hs huv hu hv
  have e2 := hs huw hu hw
  have e3 := hs hvw hv hw
  have hbc : b = c := by linear_combination c * e1 - b * e2
  have hab : a = b := by linear_combination b * e2 - a * e3
  have ha : a * a = 1 := by rw [← hab] at e1; exact e1
  have hu0 := congrFun hu 0
  have hu1 := congrFun hu 1
  have hv0 := congrFun hv 0
  have hv1 := congrFun hv 1
  simp only [act, Pi.smul_apply, smul_eq_mul, ← hab] at hu0 hu1 hv0 hv1
  have m00 : g 0 0 = a := huv (by show br u v * _ = br u v * _; unfold br; linear_combination v 1 * hu0 - u 1 * hv0)
  refine ⟨huv ?_, huv ?_, by rw [m00, ha]⟩
  · show br u v * _ = br u v * _
    unfold br; linear_combination v 1 * hu1 - u 1 * hv1
  · show br u v * _ = br u v * _
    unfold br; linear_combination u 0 * hv0 - v 0 * hu0

end QOU.Core.VectorAction
