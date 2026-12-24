import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance.FiveSumOfReal

/-!
# `BlochWignerFiveTermInstance`, step 22 of 24: `fiveSum_ofReal_snd`

Split from `QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerFiveTermInstance.lean`.

Archimedean step: T1 fiveSum_ofReal_snd
-/

open Complex QOU.MathlibExt
namespace QOU.Archimedean.FiveTermProof

/-- Step A: the five-term sum vanishes when the second argument is real. -/
theorem fiveSum_ofReal_snd {x : ℂ} {b : ℝ} (hx0 : x ≠ 0) (hx1 : x ≠ 1) (hb0 : b ≠ 0)
    (hb1 : b ≠ 1) (hxb : x ≠ (b : ℂ)) : fiveSum x b = 0 := by
  set S : Set ℂ := ({0, 1, (b : ℂ)} : Set ℂ)ᶜ with hS
  have hfin : ({0, 1, (b : ℂ)} : Set ℂ).Finite := by simp
  have hpc : IsPathConnected S := hfin.countable.isPathConnected_compl_of_one_lt_rank
    one_lt_rank_complex
  have hopen : IsOpen S := hfin.isClosed.isOpen_compl
  have hmem : ∀ w, w ∈ S ↔ w ≠ 0 ∧ w ≠ 1 ∧ w ≠ (b : ℂ) := by intro w; simp [S]
  have hb0' : (b : ℂ) ≠ 0 := by exact_mod_cast hb0
  have hb1' : (b : ℂ) ≠ 1 := by exact_mod_cast hb1
  have hd : ∀ w ∈ S, HasFDerivAt (fun w => fiveSum w b) (0 : ℂ →L[ℝ] ℝ) w := by
    intro w hw
    obtain ⟨h0, h1, h2⟩ := (hmem w).1 hw
    exact hasFDerivAt_fiveSum_fst h0 h1 hb0' hb1' h2
  set x0 : ℝ := |b| + 2 with hx0def
  have hx0S : (x0 : ℂ) ∈ S := by
    rw [hmem]
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · have : x0 = 0 := by exact_mod_cast h
      linarith [abs_nonneg b]
    · have : x0 = 1 := by exact_mod_cast h
      linarith [abs_nonneg b]
    · have : x0 = b := by exact_mod_cast h
      linarith [le_abs_self b]
  have hc := hopen.is_const_of_fderiv_eq_zero (𝕜 := ℝ) hpc.isConnected.isPreconnected
    (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).fderiv) ((hmem x).2 ⟨hx0, hx1, hxb⟩) hx0S
  rw [hc, fiveSum_ofReal]

end QOU.Archimedean.FiveTermProof
