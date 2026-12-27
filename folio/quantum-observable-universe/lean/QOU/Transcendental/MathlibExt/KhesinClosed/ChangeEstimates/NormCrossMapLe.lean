import QOU.Transcendental.MathlibExt.KhesinClosed.ChangeEstimates.NormSingleLe

/-!
# Estimates under a change of charts: `norm_cross_map_le`

One step towards `cross_change`; see `ChangeEstimates.lean`.

Archimedean step: T2 norm_cross_map_le
-/

set_option autoImplicit false
open Filter Topology Set
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The cross product under a linear map. -/
lemma norm_cross_map_le {C : ℝ} (hC : 0 ≤ C) (L : E3 →L[ℝ] E3) (hL : ‖L‖ ≤ C) (a b : E3) :
    ‖L a ⨯₃ L b‖ ≤ 6 * C ^ 2 * ‖a ⨯₃ b‖ := by
  let e : Fin 3 → E3 := fun i => Pi.single i 1
  have hx : ∀ a : E3, L a = a 0 • L (e 0) + a 1 • L (e 1) + a 2 • L (e 2) := fun a => by
    rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
    congr 1
    funext i; fin_cases i <;> simp [e]
  have h1 : L a ⨯₃ L b = (a ⨯₃ b) 2 • (L (e 0) ⨯₃ L (e 1)) + (a ⨯₃ b) 1 • (L (e 2) ⨯₃ L (e 0)) +
      (a ⨯₃ b) 0 • (L (e 1) ⨯₃ L (e 2)) := by
    rw [hx a, hx b]
    funext i
    simp only [cross_apply]
    fin_cases i <;> simp <;> ring
  have he : ∀ i j, ‖L (e i) ⨯₃ L (e j)‖ ≤ 2 * C ^ 2 := fun i j => by
    have h2 : ∀ i, ‖L (e i)‖ ≤ C := fun i => by
      exact (L.le_of_opNorm_le hL (e i)).trans (mul_le_of_le_one_right hC (norm_single_le i))
    refine (norm_cross_le _ _).trans ?_
    rw [pow_two]
    exact mul_le_mul_of_nonneg_left (mul_le_mul (h2 i) (h2 j) (norm_nonneg _) hC) (by norm_num)
  have h4 : ∀ (l i j : Fin 3), ‖(a ⨯₃ b) l • (L (e i) ⨯₃ L (e j))‖ ≤
      ‖a ⨯₃ b‖ * (2 * C ^ 2) := fun l i j => by
    rw [norm_smul]
    exact mul_le_mul (norm_le_pi_norm (a ⨯₃ b) l) (he i j) (norm_nonneg _) (norm_nonneg _)
  rw [h1]
  refine norm_add₃_le.trans ?_
  linarith [h4 2 0 1, h4 1 2 0, h4 0 1 2]

end MathlibExt.KhesinClosed
