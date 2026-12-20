import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.ConcaveOnLob
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 7 of 9: `Lob_nonneg_of_le_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Lob_nonneg_of_le_pi_div_two
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


open Real Set in
/-- **`Λ ≥ 0` on `[0, π/2]`** — a concave function vanishing at both endpoints
is nonnegative between them, and `Λ 0 = Λ(π/2) = 0`.

Derived here rather than imported: the corpus's `Lob_nonneg_of_lt_pi_div_two`
lives in `QOU.Archimedean.HyperbolicVolume` (`OrthoschemeWedgePair`), whose cone
is the orthoscheme/measure-theory development — far heavier than this one line
needs, and this version also covers the endpoint. -/
theorem Lob_nonneg_of_le_pi_div_two {x : ℝ} (hx0 : 0 ≤ x) (hx : x ≤ π / 2) :
    0 ≤ Lob x := by
  have hpi := Real.pi_pos
  have hzero : (0:ℝ) ∈ Icc (0:ℝ) (π / 2) := ⟨le_refl _, by linarith⟩
  have hhalf : (π / 2) ∈ Icc (0:ℝ) (π / 2) := ⟨by linarith, le_refl _⟩
  have hb : 0 ≤ 2 * x / π := by positivity
  have ha : 0 ≤ 1 - 2 * x / π := by
    rw [sub_nonneg, div_le_one hpi]; linarith
  have hab : (1 - 2 * x / π) + 2 * x / π = 1 := by ring
  have h := concaveOn_Lob.2 hzero hhalf ha hb hab
  have he : (1 - 2 * x / π) • (0:ℝ) + (2 * x / π) • (π / 2) = x := by
    simp only [smul_eq_mul, mul_zero, zero_add]
    field_simp
  rw [he] at h
  simpa [Lob_zero, Lob_pi_div_two, smul_eq_mul] using h


end QOU.Archimedean.LobMonotonicity
