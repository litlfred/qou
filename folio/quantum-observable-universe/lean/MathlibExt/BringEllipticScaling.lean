/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringEllipticQuotients

/-!
# The elliptic coordinates of Bring's curve under scaling

Over a commutative ring: the equations of Bring's curve are homogeneous, `b` is linear and `y` is
quadratic in the coordinates.
-/

set_option autoImplicit false

namespace BringEllipticQuotients

variable {K : Type*} [CommRing K]

theorem OnCurve.smul {v : Fin 5 → K} (h : OnCurve v) (c : K) : OnCurve (c • v) := by
  refine ⟨?_, ?_, ?_⟩
  · simp only [Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, h.1, mul_zero]
  · simp only [Pi.smul_apply, smul_eq_mul, mul_pow, ← Finset.mul_sum, h.2.1, mul_zero]
  · simp only [Pi.smul_apply, smul_eq_mul, mul_pow, ← Finset.mul_sum, h.2.2, mul_zero]

theorem cb_smul (c : K) (v : Fin 5 → K) : cb (c • v) = c * cb v := by
  simp only [cb, Pi.smul_apply, smul_eq_mul]; ring

theorem cy_smul (c : K) (v : Fin 5 → K) : cy (c • v) = c ^ 2 * cy v := by
  simp only [cy, Pi.smul_apply, smul_eq_mul]; ring

end BringEllipticQuotients
