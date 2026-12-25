import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.LogKashaevErrLeWindowPrime
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 3 of 10: `abs_kashaev_sub_model_le_explicit`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 abs_kashaev_sub_model_le_explicit
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The full-sum bound at an explicit level.** For every `N ≥ 100` and every window `W` with
`12(W+1) ≤ N`, `abs_kashaev_sub_model_le` holds at `w = ⌊(2N+2)/3⌋`, `M = 16`, `K = 4`, `B = cutB N W`. -/
theorem abs_kashaev_sub_model_le_explicit {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    |kashaev N
        - kashaevProd N (5 * N / 6)
          * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
             * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)))|
      ≤ kashaevProd N (5 * N / 6)
        * (((Real.exp (cutB N W) - 1)
              * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
                   * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6))
                 + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                     (kashaevTilt N (5 * N / 6)) (W))
            + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                (kashaevTilt N (5 * N / 6)) (W))
           + ((winSplit N : ℝ) / (N : ℝ) ^ 2
              + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
                / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
                   * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)))
           + (N : ℝ) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ)
                                   / (Real.sqrt 3 * N)))
           + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ)
                                   / N))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have hθ := abs_le.mp hθ_
  have hπN : π / N ≤ π / 100 :=
    div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  obtain ⟨_, hθhi⟩ := argmax_angle_mem (N := N) (by omega)
  unfold saddleAngle at hθ
  have hmemW : ∀ x ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + W : ℕ) : ℝ) * π / N), 3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 :=
    fun x hx => window_mem' (by omega) hW hx
  refine abs_kashaev_sub_model_le (M := 16) (K := 4) (by omega) (by omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by unfold winSplit; omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by omega) (by omega) (by omega)
    (by linarith) (by linarith) ?_ ?_ ?_ ?_
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    exact ⟨by linarith, by linarith⟩
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [div_le_iff₀ (by positivity)]; nlinarith
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [abs_div, abs_of_pos (by linarith : 0 < Real.sin x), div_le_iff₀ (by linarith)]
    have := Real.abs_cos_le_one x
    linarith
  · intro k' hk'
    have hkstar : 5 * N / 6 ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W) :=
      Finset.mem_Icc.mpr ⟨Nat.sub_le _ _, Nat.le_add_right _ _⟩
    have e1 := logKashaevErr_le_window' (by omega) hW hkstar
    have e2 := logKashaevErr_le_window' (by omega) hW hk'
    obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
    have hWk : W ≤ 5 * N / 6 := by omega
    have hd : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ≤ W := by
      rw [abs_le]
      have a1 : ((5 * N / 6 - W : ℕ) : ℝ) ≤ k' := by exact_mod_cast hk1
      have a2 : (k' : ℝ) ≤ ((5 * N / 6 + W : ℕ) : ℝ) := by exact_mod_cast hk2
      rw [Nat.cast_sub hWk] at a1; push_cast at a2
      constructor <;> linarith
    have hd0 := abs_nonneg ((k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ))
    have hd3 : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 ≤ (W : ℝ) ^ 3 :=
      pow_le_pow_left₀ hd0 hd 3
    unfold cutB
    have t1 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (W : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2) := by gcongr
    have t2 : 4 * π * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (N : ℝ)
        ≤ 4 * π * (W : ℝ) / N := by gcongr
    have t3 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (6 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (W : ℝ) / (6 * (N : ℝ) ^ 2) := by gcongr
    have e3 : 42 / (N : ℝ) ^ 2 + 42 / (N : ℝ) ^ 2 = 84 / (N : ℝ) ^ 2 := by ring
    linarith

end QOU.Knot.FigureEightVolume
