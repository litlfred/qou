import QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly

/-!
# `KashaevSaddleWindow`, step 2 of 3: `angle_mem_window`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 angle_mem_window
-/


namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt


/-- Every index in the window has its angle inside the window's angular range.
Monotonicity of `x ↦ xπ/N`, nothing more — but it is what lets one pair of
angular hypotheses serve every `k'`. -/
theorem angle_mem_window {N k W : ℕ} (hN : 0 < N) {k' : ℕ}
    (hk' : k' ∈ Finset.Icc (k - W) (k + W)) :
    ((k' : ℝ) * π / N) ∈ Set.Icc (((k - W : ℕ) : ℝ) * π / N)
      (((k + W : ℕ) : ℝ) * π / N) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hpn : (0 : ℝ) ≤ π / N := by positivity
  rw [Finset.mem_Icc] at hk'
  have h1 : ((k - W : ℕ) : ℝ) ≤ (k' : ℝ) := by exact_mod_cast hk'.1
  have h2 : (k' : ℝ) ≤ ((k + W : ℕ) : ℝ) := by exact_mod_cast hk'.2
  rw [Set.mem_Icc]
  constructor
  · calc ((k - W : ℕ) : ℝ) * π / N = ((k - W : ℕ) : ℝ) * (π / N) := by ring
      _ ≤ (k' : ℝ) * (π / N) := mul_le_mul_of_nonneg_right h1 hpn
      _ = (k' : ℝ) * π / N := by ring
  · calc (k' : ℝ) * π / N = (k' : ℝ) * (π / N) := by ring
      _ ≤ ((k + W : ℕ) : ℝ) * (π / N) := mul_le_mul_of_nonneg_right h2 hpn
      _ = ((k + W : ℕ) : ℝ) * π / N := by ring


end QOU.Knot.FigureEightVolume
