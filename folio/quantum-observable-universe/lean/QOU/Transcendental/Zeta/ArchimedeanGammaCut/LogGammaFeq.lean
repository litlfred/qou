import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup

/-!
# `logGamma_feq`

One link of `QOU.Transcendental.Zeta.ArchimedeanGammaCut`:
The archimedean half of `ζ`, primitive T1: `log Γ` at a non-integer index as a located cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 logGamma_feq
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut

open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- Lower bracket at level `n + 1`: Gauss's product in log form. -/
noncomputable def gammaLo (x : ℝ) (n : ℕ) : ℝ := BohrMollerup.logGammaSeq x (n + 1)

/-- Upper bracket at level `n + 1`. -/
noncomputable def gammaHi (x : ℝ) (n : ℕ) : ℝ :=
  BohrMollerup.logGammaSeq x (n + 1) + x * (log ((n + 1 : ℕ) + 1) - log ((n + 1 : ℕ) : ℝ))

/-- `log Γ` satisfies `f (y + 1) = f y + log y` on `y > 0`. -/
lemma logGamma_feq {y : ℝ} (hy : 0 < y) :
    (log ∘ Gamma) (y + 1) = (log ∘ Gamma) y + log y := by
  simp only [Function.comp_apply, Gamma_add_one hy.ne']
  rw [log_mul hy.ne' (Gamma_pos_of_pos hy).ne', add_comm]

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
