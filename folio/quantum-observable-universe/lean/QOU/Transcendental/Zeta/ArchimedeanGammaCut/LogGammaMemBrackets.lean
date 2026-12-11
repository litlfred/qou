import QOU.Transcendental.Zeta.ArchimedeanGammaCut.LogGammaFeq

/-!
# `logGamma_mem_brackets`

One link of `QOU.Transcendental.Zeta.ArchimedeanGammaCut`:
The archimedean half of `ζ`, primitive T1: `log Γ` at a non-integer index as a located cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 logGamma_mem_brackets
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut

open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- **T1: `log Γ(x)` lies in every Gauss bracket** (`0 < x ≤ 1`). -/
theorem logGamma_mem_brackets {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) (n : ℕ) :
    gammaLo x n ≤ log (Gamma x) ∧ log (Gamma x) ≤ gammaHi x n := by
  have hf1 : (log ∘ Gamma) 1 = 0 := by simp
  have hlo := BohrMollerup.ge_logGammaSeq convexOn_log_Gamma (@logGamma_feq) hx
    (Nat.succ_ne_zero n)
  have hhi := BohrMollerup.le_logGammaSeq convexOn_log_Gamma (@logGamma_feq) hx hx1 (n + 1)
  rw [hf1] at hlo hhi
  simp only [Function.comp_apply] at hlo hhi
  refine ⟨by unfold gammaLo; linarith, ?_⟩
  unfold gammaHi
  push_cast at hhi ⊢
  linarith

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
