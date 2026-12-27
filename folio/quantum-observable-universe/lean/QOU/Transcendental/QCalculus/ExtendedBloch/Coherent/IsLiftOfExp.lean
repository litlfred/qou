import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.LogOfExp
import QOU.Transcendental.QCalculus.ExtendedBloch.NeumannProposition25

/-!
# Lifts from logarithms up to sign

A point `(z, a, b)` lies on the cover when `a` is a logarithm of `± z` and `b` is a logarithm of `± (1 - z)⁻¹`.

Archimedean step: T3 isLift_of_exp
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- **A lift from two logarithms up to sign.** -/
theorem isLift_of_exp {z a b : ℂ} (h0 : z ≠ 0) (h1 : 1 - z ≠ 0) (ha : exp (2 * a) = z ^ 2) (hb : exp (2 * -b) = (1 - z) ^ 2) :
    IsLift (z, a, b) := by
  obtain ⟨p, hp⟩ := exists_eq_log_add h0 ha
  obtain ⟨q, hq⟩ := exists_eq_log_add h1 hb
  exact ⟨h0, fun h => h1 (sub_eq_zero.2 h.symm), ⟨p, hp⟩, -q, by push_cast; linear_combination -hq⟩

end ExtendedBloch
