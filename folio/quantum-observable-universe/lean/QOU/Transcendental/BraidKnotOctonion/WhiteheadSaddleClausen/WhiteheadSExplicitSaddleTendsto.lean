import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.TwoPiLogWhiteheadSLeAll

/-!
# `WhiteheadSaddleClausen`, step 27 of 28: `whiteheadS_explicit_saddle_tendsto`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T2 whiteheadS_explicit_saddle_tendsto
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- **Explicit saddle-term convergence (BRICK 3).**  At the saddle
    `(n*, k*) = (⌊N/2⌋, ⌊N/4⌋)`, `(2π/N)·log S_{n*,k*} → 4·catalanG = 4G`. -/
theorem whiteheadS_explicit_saddle_tendsto :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / N) * Real.log (QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) (N / 4)))
      Filter.atTop (nhds (4 * QOU.Knot.WhiteheadVC.catalanG)) := by
  have hkn := gridPrim_tendsto (fun N => N / 4 + N / 2) (3 * π / 2)
    (Filter.eventually_atTop.2 ⟨4, fun N hN => by (try simp only []); omega⟩)
    (Filter.eventually_atTop.2 ⟨4, fun N hN => by (try simp only []); omega⟩)
    (by
      have h := gridpt_tendsto (a := 3) (b := 4) (c := 5) (by norm_num) (fun N => N / 4 + N / 2)
        (fun N => by (try simp only []); omega) (fun N => by (try simp only []); omega)
      have heq : 2 * (((3 : ℕ) : ℝ) / ((4 : ℕ) : ℝ)) * π = 3 * π / 2 := by push_cast; ring
      rwa [heq] at h)
  have hk := gridPrim_tendsto (fun N => N / 4) (π / 2)
    (Filter.eventually_atTop.2 ⟨4, fun N hN => by (try simp only []); omega⟩)
    (Filter.eventually_atTop.2 ⟨1, fun N hN => by (try simp only []); omega⟩)
    (by
      have h := gridpt_tendsto (a := 1) (b := 4) (c := 3) (by norm_num) (fun N => N / 4)
        (fun N => by (try simp only []); omega) (fun N => by (try simp only []); omega)
      have heq : 2 * (((1 : ℕ) : ℝ) / ((4 : ℕ) : ℝ)) * π = π / 2 := by push_cast; ring
      rwa [heq] at h)
  have hn := gridPrim_tendsto (fun N => N / 2) π
    (Filter.eventually_atTop.2 ⟨2, fun N hN => by (try simp only []); omega⟩)
    (Filter.eventually_atTop.2 ⟨1, fun N hN => by (try simp only []); omega⟩)
    (by
      have h := gridpt_tendsto (a := 1) (b := 2) (c := 1) (by norm_num) (fun N => N / 2)
        (fun N => by (try simp only []); omega) (fun N => by (try simp only []); omega)
      have heq : 2 * (((1 : ℕ) : ℝ) / ((2 : ℕ) : ℝ)) * π = π := by push_cast; ring
      rwa [heq] at h)
  have hrhs := ((hkn.const_mul 4).sub (hk.const_mul 4)).sub (hn.const_mul 2)
  have hval : (4 : ℝ) * (-QOU.Knot.clausen (3 * π / 2) / 2)
        - 4 * (-QOU.Knot.clausen (π / 2) / 2) - 2 * (-QOU.Knot.clausen π / 2)
      = 4 * QOU.Knot.WhiteheadVC.catalanG := by
    rw [clausen_three_pi_div_two, QOU.Knot.clausen_pi, catalanG_eq_clausen_pi_div_two]; ring
  rw [hval] at hrhs
  refine Filter.Tendsto.congr' ?_ hrhs
  filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
  exact (two_pi_log_whiteheadS_eq (by omega) (by omega)).symm

end QOU.Knot.WhiteheadSaddle
