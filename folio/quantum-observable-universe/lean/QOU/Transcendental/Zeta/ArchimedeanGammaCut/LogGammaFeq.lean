import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup

/-!
# `ArchimedeanGammaCut`, step 1 of 2: `logGamma_feq`

Split from `QOU.Transcendental.Zeta.ArchimedeanGammaCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ArchimedeanGammaCut.lean`.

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
