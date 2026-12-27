import QOU.Transcendental.MathlibExt.KhesinClosed.PairNumerator.CrossGrowth

/-!
# The volume spanned by the difference of two curves and their velocities: `det_same`

One step towards `det_other`; see `PairNumerator.lean`.

Archimedean step: T2 det_same
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open QOU.FluidDynamics.KhesinHelicityR3
local infixl:74 " ⨯₃ " => crossProduct

/-- Times with the same sign: `w = y + a u' + O(a²)` and `u' = v' + y' + O(a)`. -/
theorem det_same {w y y' u' v' : E3} {a K : ℝ} (hK : 1 ≤ K)
    (h1 : ‖w - y - a • u'‖ ≤ K * a ^ 2) (h2 : ‖u' - v' - y'‖ ≤ K * |a|) (hv : ‖v'‖ ≤ K) :
    |det3 w u' v'| ≤ 12 * K ^ 3 * (‖y ⨯₃ y'‖ + |a| * ‖y‖ + a ^ 2 * ‖y'‖ + |a| ^ 3) := by
  set e := w - y - a • u' with he
  set f := u' - v' - y' with hf
  have ex : det3 w u' v' = det3 y y' v' + det3 y f v' + det3 e (y' + f) v' := by
    have a1 : w = y + a • (v' + y' + f) + e := by rw [he, hf]; abel_nf
    have a2 : u' = v' + y' + f := by rw [hf]; abel
    rw [a1]; conv_lhs => rw [a2]
    simp only [det3_expand, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hK0 : 0 ≤ K := by linarith
  have hKK : K ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have hKK' : K ^ 2 ≤ K ^ 3 := by nlinarith [mul_nonneg hK0 hK0]
  have b1 : |det3 y y' v'| ≤ 12 * K ^ 3 * ‖y ⨯₃ y'‖ := by
    calc _ ≤ 3 * (‖y ⨯₃ y'‖ * K) := (abs_det3_le _ _ _).trans (by gcongr)
      _ = 3 * K * ‖y ⨯₃ y'‖ := by ring
      _ ≤ 12 * K ^ 3 * ‖y ⨯₃ y'‖ := by gcongr; norm_num
  have b2 : |det3 y f v'| ≤ 12 * K ^ 3 * (|a| * ‖y‖) := by
    calc _ ≤ 6 * (‖y‖ * (K * |a|) * K) := (abs_det3_le' _ _ _).trans (by gcongr)
      _ = 6 * K ^ 2 * (|a| * ‖y‖) := by ring
      _ ≤ _ := by gcongr; norm_num
  have b3 : |det3 e (y' + f) v'| ≤ 12 * K ^ 3 * (a ^ 2 * ‖y'‖ + |a| ^ 3) := by
    calc _ ≤ 6 * (K * a ^ 2 * (‖y'‖ + K * |a|) * K) :=
          (abs_det3_le' _ _ _).trans (by gcongr; exact (norm_add_le _ _).trans (by gcongr))
      _ ≤ 6 * (K * a ^ 2 * (K * ‖y'‖ + K * |a|) * K) := by
          gcongr; exact le_mul_of_one_le_left (norm_nonneg _) hK
      _ = 6 * K ^ 3 * (a ^ 2 * ‖y'‖ + |a| ^ 3) := by rw [← sq_abs a]; ring
      _ ≤ _ := by gcongr; norm_num
  rw [ex]
  refine (abs_add_three _ _ _).trans ?_
  linarith

end MathlibExt.KhesinClosed
