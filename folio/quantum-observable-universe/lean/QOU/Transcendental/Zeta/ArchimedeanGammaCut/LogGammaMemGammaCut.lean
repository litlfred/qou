import QOU.Transcendental.Zeta.ArchimedeanGammaCut
import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup

/-!
# `ArchimedeanGammaCut`, step 2 of 3: `logGamma_mem_gammaCut`

Split from `QOU.Transcendental.Zeta.ArchimedeanGammaCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ArchimedeanGammaCut.lean`, which holds step 1.

Archimedean step: T1 logGamma_mem_gammaCut
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut
open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- **T1, the archimedean step**: `log Γ(x)` is contained in the cut. -/
theorem logGamma_mem_gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    (gammaCut hx hx1).Contains (log (Gamma x)) :=
  (contains_bracketCut_iff _ _ _ _).2 (logGamma_mem_brackets hx hx1)

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
