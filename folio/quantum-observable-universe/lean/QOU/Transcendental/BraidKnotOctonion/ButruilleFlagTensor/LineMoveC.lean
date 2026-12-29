import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LineDiv

/-!
# The invariant tensors of the flag manifold, step 30 of 31: `line_moveC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_moveC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_moveC (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) (v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => moveC g (u + t • v) i)
      (dact (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u) (toC v) i) 0 := by
  have e : u + (0 : ℝ) • v = u := by rw [zero_smul, add_zero]
  have k0 : lin g (ptP (toC (u + (0 : ℝ) • v))) 0 ≠ 0 := by rw [e]; exact h0
  have k2 : lin' g (ptQ (toC (u + (0 : ℝ) • v))) 2 ≠ 0 := by rw [e]; exact h2
  have a1 := line_div (line_linP g u v 1) (line_linP g u v 0) k0
  have a2 := line_div (line_linP g u v 2) (line_linP g u v 0) k0
  have a3 := (line_div (line_linQ g u v 1) (line_linQ g u v 2) k2).neg
  rw [e] at a1 a2 a3
  fin_cases i
  · exact a1
  · exact a2
  · refine a3.congr_deriv ?_
    change _ = -((den2 g u)⁻¹ * (_ + -((den2 g u)⁻¹ * _) * _))
    rw [neg_mul, ← sub_eq_add_neg]
    rfl

end QOU.Eightfold.ButruilleNK.Flag
