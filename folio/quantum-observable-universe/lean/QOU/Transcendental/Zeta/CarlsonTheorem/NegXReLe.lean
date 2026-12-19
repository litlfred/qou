import QOU.Transcendental.Zeta.CarlsonTheorem.XRe
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 9 of 15: `neg_X_re_le`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 neg_X_re_le
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem neg_X_re_le {w : ℂ} (hw : 0 ≤ w.re) : -(X w).re ≤ Real.pi / 2 * |w.im| := by
  rw [X_re]
  have hre : 0 < (1 + w).re := by simp; linarith
  have h1 : 0 ≤ (1 + w.re) * Real.log ‖1 + w‖ := by
    apply mul_nonneg (by linarith)
    apply Real.log_nonneg
    calc (1 : ℝ) ≤ |(1 + w).re| := by
          rw [abs_of_pos hre]; simp; linarith
      _ ≤ ‖1 + w‖ := abs_re_le_norm _
  have h2 : |arg (1 + w)| ≤ Real.pi / 2 := (abs_arg_lt_pi_div_two_iff.2 (Or.inl hre)).le
  have h3 : w.im * arg (1 + w) ≤ |w.im| * (Real.pi / 2) := by
    calc w.im * arg (1 + w) ≤ |w.im * arg (1 + w)| := le_abs_self _
      _ = |w.im| * |arg (1 + w)| := abs_mul _ _
      _ ≤ |w.im| * (Real.pi / 2) := by gcongr
  linarith

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
