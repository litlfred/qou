import QOU.Transcendental.MathlibExt.StateHeight.HeightSymm

/-!
# The action and complex conjugation

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 action_conj
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open ComplexConjugate in
/-- Complex conjugation exchanges `A` and `D` and the sign of `m`. -/
theorem action_conj (A D : ℕ) (m : ℝ) {z : ℂ} (hz : |z.re| < 1) :
    action A D m (conj z) = conj (action D A (-m) z) ∧ actionDer A D m (conj z) = conj (actionDer D A (-m) z) := by
  have d : heightDer (conj z) = conj (heightDer z) := by
    simp only [heightDer]
    rw [← log_conj _ (slitPlane_arg_ne_pi (hasDerivAt_height hz).1), map_mul, ← cos_conj, map_div₀, map_mul,
      conj_ofReal, map_ofNat]
  constructor
  · rw [action, action, (height_symm hz).2]
    simp only [map_add, map_sub, map_mul, map_div₀, map_pow, conj_ofReal, conj_I, map_natCast, map_ofNat]
    push_cast; ring
  · rw [actionDer, actionDer, d]
    simp only [map_add, map_sub, map_mul, map_div₀, conj_ofReal, conj_I, map_natCast, map_ofNat]
    push_cast; ring

end Complex.StateHeight
