import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.TendstoTailProf

/-!
# `WhiteheadInnerGaussianProof`, step 10 of 11: `two_mul_tailF_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem two_mul_tailF_le {N : ℕ} {t : ℝ} (hN : 4 ≤ N) (ht1 : 1 ≤ t) (hN5 : t ^ 5 = N) :
    2 * N * tailF N (t ^ 3) ≤ tailProf t := by
  have ht0 : 0 < t := by linarith
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hrate := nat_mul_masterErr_le hN
  have hexp : Real.exp (4 + 4 * ((N : ℝ) * masterErr N)) ≤ Real.exp 244 * t ^ 1200 := by
    have hlog : Real.exp (240 * Real.log N) = t ^ 1200 := by
      rw [show (240 : ℝ) * Real.log N = ((240 : ℕ) : ℝ) * Real.log N by norm_num,
        Real.exp_nat_mul, Real.exp_log hNpos, ← hN5, ← pow_mul]
    rw [← hlog, ← Real.exp_add]
    apply Real.exp_le_exp.mpr; linarith
  have hR : -((t ^ 3) ^ 2 / (2 * N)) = -(t / 2) := by
    rw [← hN5]; field_simp; try ring
  unfold tailF tailProf
  rw [hR, ← hN5]
  have : 0 ≤ 2 * t ^ 5 * Real.exp (-(t / 2)) := by positivity
  calc 2 * t ^ 5 * (Real.exp (-(t / 2)) * (Real.exp (4 + 4 * ((t ^ 5 : ℝ) * masterErr N)) + 1))
      = 2 * t ^ 5 * Real.exp (-(t / 2)) * (Real.exp (4 + 4 * ((N : ℝ) * masterErr N)) + 1) := by
        rw [hN5]; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) this

end QOU.Knot.WhiteheadInner
