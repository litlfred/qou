import Mathlib.Algebra.Group.Units.Basic

namespace QOU.QResolventUnique

/-- **Uniqueness of the q-resolvent.** If `R_q` is a two-sided inverse of
`L = s + Δ_q`, any `R` with `L ∘ R = id` equals `R_q`. -/
theorem q_resolvent_unique {A : Type*} [Monoid A] (L Rq R : A) (hl : Rq * L = 1)
    (hR : L * R = 1) : R = Rq := by
  calc R = (Rq * L) * R := by rw [hl, one_mul]
    _ = Rq * (L * R) := mul_assoc _ _ _
    _ = Rq := by rw [hR, mul_one]

/-- `∃!` form: when `L` is a unit, `L⁻¹` is the unique right inverse. -/
theorem q_resolvent_existsUnique {A : Type*} [Monoid A] (L : Aˣ) :
    ∃! R : A, (L : A) * R = 1 :=
  ⟨↑L⁻¹, L.mul_inv, fun R h => q_resolvent_unique _ _ R L.inv_mul h⟩

end QOU.QResolventUnique
