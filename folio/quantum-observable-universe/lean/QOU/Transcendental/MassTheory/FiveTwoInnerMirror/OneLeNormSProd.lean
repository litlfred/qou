import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.NormOneAddSNPow

/-!
# `FiveTwoInnerMirror`, step 4 of 9: `one_le_norm_sProd`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerMirror` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerMirror.lean`.

Archimedean step: T3 one_le_norm_sProd
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- `Π_j = ∏_{1≤m<j} (1 + s^m)`, `|Π_j| = ∏_{1≤m<j} 2 cos(πm/2N)`. -/
noncomputable def sProd (N j : ℕ) : ℂ := ∏ m ∈ Finset.Ico 1 j, (1 + sN N ^ m)

theorem one_le_norm_sProd {N : ℕ} (hN : N ≠ 0) : ∀ j, 2 * j ≤ N + 2 → 1 ≤ ‖sProd N j‖
  | 0, _ => by simp [sProd]
  | 1, _ => by simp [sProd]
  | j + 2, hj => by
    have ih := one_le_norm_sProd hN (j + 1) (by omega)
    have hsp : sProd N (j + 2) = sProd N (j + 1) * (1 + sN N ^ (j + 1)) :=
      QOU.Core.geomPoch_add_succ (sN N) (by omega : 1 ≤ j + 1)
    rw [hsp, norm_mul, norm_one_add_sN_pow hN (by omega)]
    have hpi := Real.pi_pos
    have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
    have hθ : ((j + 1 : ℕ) : ℝ) * π / (2 * N) ≤ π / 4 := by
      have : 2 * ((j + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : 2 * (j + 1) ≤ N)
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hcos : 1 / 2 ≤ Real.cos (((j + 1 : ℕ) : ℝ) * π / (2 * N)) := by
      rw [← Real.cos_pi_div_three]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (by linarith) (by linarith)
    nlinarith

end QOU.Knot.FiveTwoHorn
