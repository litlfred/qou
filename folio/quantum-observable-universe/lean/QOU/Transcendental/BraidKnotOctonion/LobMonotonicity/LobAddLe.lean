import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.LobNonnegOfLePiDivTwo
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 8 of 9: `Lob_add_le`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Lob_add_le
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


open Real Set in
/-- **`Λ` is subadditive on `[0, π/2]`**: concave with `Λ 0 = 0`. -/
theorem Lob_add_le {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b ≤ π / 2) :
    Lob (a + b) ≤ Lob a + Lob b := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le (by linarith : (0:ℝ) ≤ a + b) with h0 | hs
  · have ha0 : a = 0 := by linarith
    have hb0 : b = 0 := by linarith
    simp [ha0, hb0]
  have hmem : a + b ∈ Icc (0:ℝ) (π / 2) := ⟨hs.le, hab⟩
  have hzero : (0:ℝ) ∈ Icc (0:ℝ) (π / 2) := ⟨le_refl _, by linarith⟩
  have key : ∀ c : ℝ, 0 ≤ c → c ≤ a + b →
      (c / (a + b)) * Lob (a + b) ≤ Lob c := by
    intro c hc hcab
    have h1 : 0 ≤ c / (a + b) := div_nonneg hc hs.le
    have h2 : 0 ≤ 1 - c / (a + b) := by
      rw [sub_nonneg, div_le_one hs]; exact hcab
    have h3 : c / (a + b) + (1 - c / (a + b)) = 1 := by ring
    have hcc := concaveOn_Lob.2 hmem hzero h1 h2 h3
    have he : (c / (a + b)) • (a + b) + (1 - c / (a + b)) • (0:ℝ) = c := by
      simp only [smul_eq_mul, mul_zero, add_zero]
      field_simp
    rw [he] at hcc
    simpa [Lob_zero, smul_eq_mul] using hcc
  have k1 := key a ha (by linarith)
  have k2 := key b hb (by linarith)
  have hsum : (a / (a + b)) * Lob (a + b) + (b / (a + b)) * Lob (a + b)
      = Lob (a + b) := by field_simp
  linarith


end QOU.Archimedean.LobMonotonicity
