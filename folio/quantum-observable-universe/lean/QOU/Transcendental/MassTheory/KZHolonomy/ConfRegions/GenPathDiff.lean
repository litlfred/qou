import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.GenPathReLt
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 5 of 13: `genPath_diff`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 genPath_diff
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma genPath_diff (j : Fin m) (t : ℝ) :
    genPath j t j.castSucc - genPath j t j.succ = -eArc t := by
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  simp only [genPath, if_neg hne.symm, if_true]; ring


end KZHolonomy
