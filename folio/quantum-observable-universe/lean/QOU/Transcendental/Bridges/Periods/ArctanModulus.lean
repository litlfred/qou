import QOU.Core.OddModulus
import QOU.Transcendental.Bridges.Periods.Arctan

/-!
# QOU.Transcendental.Bridges.Periods.ArctanModulus — the arctan cut is monotone

Owner, 2026-12-05. This answers a request from the per-theorem strangler thread. The
arctan stages `Σ (−1)ᵏ y^{2k+1}/(2k+1)` alternate in sign, so the stages are not monotone
term by term, unlike the log stages in `QOU.Core.OddModulus`. The monotonicity of the cut is
transported from `Real.arctan`'s monotonicity through the naming bridge `arctan_eq_value`.
With `QOU.Core.OddModulus.arctanCut_uniformOn`, this gives everything
`QOU.Core.CutApply.Cut.applyMono` needs to apply `arctan` to a real cut argument in `(−1, 1)`.
Only another bridge or the root imports this file.

Archimedean step: T2 arctanCut_monoOn

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ArctanModulus

open QOU.Core.OddModulus QOU.Core.OddPowerStep QOU.Core.ArchimedeanStep QOU.Core.CutApply
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Bridges.Periods.Arctan

/-- **`arctan` is monotone on cuts** over `[lo, hi] ⊂ (−1, 1)`. -/
theorem arctanCut_monoOn {lo hi : ℚ} (hlo : lo ^ 2 < 1) (hhi : hi ^ 2 < 1) :
    Cut.MonoOn arctanCut lo hi := by
  intro a' b' h1 h2 h3 a b ha hb
  have hin : ∀ y, lo ≤ y → y ≤ hi → y ^ 2 < 1 := fun y hl hh => by
    have h := abs_le_max_abs_abs hl hh
    have : y ^ 2 ≤ (max |lo| |hi|) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) h 2
    rcases le_total |lo| |hi| with h' | h'
    · rw [max_eq_right h', sq_abs] at this; linarith
    · rw [max_eq_left h', sq_abs] at this; linarith
  have ha2 := hin a' h1 (h2.trans h3)
  have hb2 := hin b' (h1.trans h2) h3
  rw [arctanCut_eq ha2] at ha
  rw [arctanCut_eq hb2] at hb
  have e1 := arctan_eq_value a' ha2
  have e2 := arctan_eq_value b' hb2
  have hA : (a : ℝ) ≤ Real.arctan a' := by
    rw [e1]; exact (realise_spec _ (arctanStep a' ha2).located).1 a ha
  have hB : Real.arctan b' ≤ (b : ℝ) := by
    rw [e2]; exact (realise_spec _ (arctanStep b' hb2).located).2 b hb
  have hm : Real.arctan a' ≤ Real.arctan b' := Real.arctan_strictMono.monotone (by exact_mod_cast h2)
  exact_mod_cast hA.trans (hm.trans hB)

end QOU.Transcendental.Bridges.Periods.ArctanModulus
