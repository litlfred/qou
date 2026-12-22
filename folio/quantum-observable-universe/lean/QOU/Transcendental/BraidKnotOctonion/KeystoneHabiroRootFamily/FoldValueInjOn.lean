import QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily
import BraidKnotOctonion.KeystoneGaugeRowRigidity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneHabiroRootFamily`, step 2 of 4: `foldValue_injOn`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneHabiroRootFamily` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 foldValue_injOn
-/


namespace QOU.BraidKnot.KeystoneHabiroRootFamily

open Polynomial Real


/-- **The fold values are distinct.** `k ↦ 2cos(kπ/N)` is injective on `[1, N−1]`,
because `cos` is strictly antitone on `[0, π]` and `k ↦ kπ/N` is injective there. -/
theorem foldValue_injOn (N : ℕ) (hN : 0 < N) :
    Set.InjOn (foldValue N) ↑(Finset.Icc 1 (N - 1)) := by
  intro k hk k' hk' heq
  simp only [Finset.coe_Icc, Set.mem_Icc] at hk hk'
  have hkN : k ≤ N := le_trans hk.2 (Nat.sub_le N 1)
  have hk'N : k' ≤ N := le_trans hk'.2 (Nat.sub_le N 1)
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  -- strip the factor 2 and apply cos-injectivity on [0,π]
  have hcos : Real.cos ((k : ℝ) * π / N) = Real.cos ((k' : ℝ) * π / N) := by
    have : (2 : ℝ) * Real.cos ((k : ℝ) * π / N) = 2 * Real.cos ((k' : ℝ) * π / N) := heq
    linarith
  have hangle : (k : ℝ) * π / N = (k' : ℝ) * π / N :=
    Real.strictAntiOn_cos.injOn (angle_mem_Icc hN hkN) (angle_mem_Icc hN hk'N) hcos
  -- kπ/N = k'π/N with π, N > 0 ⇒ k = k' (cancel N, then π)
  have hπ : (0 : ℝ) < π := Real.pi_pos
  have hNr : (0 : ℝ) < (N : ℝ) := by exact_mod_cast hN
  have h1 : (k : ℝ) * π * N = (k' : ℝ) * π * N :=
    (div_eq_div_iff hNr.ne' hNr.ne').mp hangle
  have h2 : (k : ℝ) * π = (k' : ℝ) * π := mul_right_cancel₀ hNr.ne' h1
  have hkk' : (k : ℝ) = (k' : ℝ) := mul_right_cancel₀ (ne_of_gt hπ) h2
  exact_mod_cast hkk'


end QOU.BraidKnot.KeystoneHabiroRootFamily
