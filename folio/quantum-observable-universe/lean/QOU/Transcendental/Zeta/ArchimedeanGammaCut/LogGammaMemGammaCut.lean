import QOU.Transcendental.Zeta.ArchimedeanGammaCut.LogGammaMemBrackets

/-!
# `logGamma_mem_gammaCut`

One link of `QOU.Transcendental.Zeta.ArchimedeanGammaCut`:
The archimedean half of `ζ`, primitive T1: `log Γ` at a non-integer index as a located cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T1 logGamma_mem_gammaCut
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut

open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- The Gauss/Bohr–Mollerup cut of `log Γ(x)`. -/
noncomputable def gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) : Cut ℝ :=
  bracketCut (gammaLo x) (gammaHi x) (bracket_ev_of_mem (logGamma_mem_brackets hx hx1))

/-- **T1, the archimedean step**: `log Γ(x)` is contained in the cut. -/
theorem logGamma_mem_gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    (gammaCut hx hx1).Contains (log (Gamma x)) :=
  (contains_bracketCut_iff _ _ _ _).2 (logGamma_mem_brackets hx hx1)

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
