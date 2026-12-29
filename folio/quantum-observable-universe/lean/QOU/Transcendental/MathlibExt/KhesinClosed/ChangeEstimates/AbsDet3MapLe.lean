import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.NormCrossMapLe

/-!
# Estimates under a change of charts: `abs_det3_map_le`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 abs_det3_map_le
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The volume under a linear map. -/
lemma abs_det3_map_le {C : ℝ} (hC : 0 ≤ C) (L : E3 →L[ℝ] E3) (hL : ‖L‖ ≤ C) (a b c : E3) :
    |det3 (L a) (L b) (L c)| ≤ 6 * C ^ 3 * |det3 a b c| := by
  let e : Fin 3 → E3 := fun i => Pi.single i 1
  have hx : ∀ a : E3, L a = a 0 • L (e 0) + a 1 • L (e 1) + a 2 • L (e 2) := fun a => by
    rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
    congr 1
    funext i; fin_cases i <;> simp [e]
  have h1 : det3 (L a) (L b) (L c) = det3 a b c * det3 (L (e 0)) (L (e 1)) (L (e 2)) := by
    rw [hx a, hx b, hx c]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have h2 : ∀ i, ‖L (e i)‖ ≤ C := fun i => by
    exact (L.le_of_opNorm_le hL (e i)).trans (mul_le_of_le_one_right hC (norm_single_le i))
  rw [h1, abs_mul, mul_comm]
  refine mul_le_mul_of_nonneg_right ((abs_det3_le' _ _ _).trans ?_) (abs_nonneg _)
  have h3 : ‖L (e 0)‖ * ‖L (e 1)‖ * ‖L (e 2)‖ ≤ C * C * C :=
    mul_le_mul (mul_le_mul (h2 0) (h2 1) (norm_nonneg _) hC) (h2 2) (norm_nonneg _) (by positivity)
  linarith [show C ^ 3 = C * C * C by ring]

end MathlibExt.KhesinClosed
