import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.FiveSumOfRealSnd

/-!
# `BlochWignerFiveTermInstance`, step 23 of 24: `fiveSum_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 fiveSum_eq_zero
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- **The five-term relation for Bloch–Wigner.** -/
theorem fiveSum_eq_zero {x y : ℂ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hy0 : y ≠ 0) (hy1 : y ≠ 1)
    (hxy : x ≠ y) : fiveSum x y = 0 := by
  set S : Set ℂ := ({0, 1, x} : Set ℂ)ᶜ with hS
  have hfin : ({0, 1, x} : Set ℂ).Finite := by simp
  have hpc : IsPathConnected S := hfin.countable.isPathConnected_compl_of_one_lt_rank
    one_lt_rank_complex
  have hopen : IsOpen S := hfin.isClosed.isOpen_compl
  have hmem : ∀ w, w ∈ S ↔ w ≠ 0 ∧ w ≠ 1 ∧ w ≠ x := by intro w; simp [S]
  have hd : ∀ w ∈ S, HasFDerivAt (fun w => fiveSum x w) (0 : ℂ →L[ℝ] ℝ) w := by
    intro w hw
    obtain ⟨h0, h1, h2⟩ := (hmem w).1 hw
    exact hasFDerivAt_fiveSum_snd hx0 hx1 h0 h1 (Ne.symm h2)
  set y0 : ℝ := ‖x‖ + 2 with hy0def
  have hy00 : y0 ≠ 0 := by intro h; linarith [norm_nonneg x]
  have hy01 : y0 ≠ 1 := by intro h; linarith [norm_nonneg x]
  have hxy0 : x ≠ (y0 : ℂ) := by
    intro h
    have := congrArg (fun z : ℂ => ‖z‖) h
    simp only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (by positivity : (0:ℝ) ≤ y0)]
      at this
    linarith
  have hy0S : (y0 : ℂ) ∈ S := by
    rw [hmem]
    exact ⟨by exact_mod_cast hy00, by exact_mod_cast hy01, Ne.symm hxy0⟩
  have hc := hopen.is_const_of_fderiv_eq_zero (𝕜 := ℝ) hpc.isConnected.isPreconnected
    (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).fderiv) ((hmem y).2 ⟨hy0, hy1, Ne.symm hxy⟩) hy0S
  rw [hc, fiveSum_ofReal_snd hx0 hx1 hy00 hy01 hxy0]

end QOU.Archimedean.FiveTermProof
