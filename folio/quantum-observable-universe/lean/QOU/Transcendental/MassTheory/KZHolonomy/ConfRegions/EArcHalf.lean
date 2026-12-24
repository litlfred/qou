import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.GenPathCompMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 8 of 13: `eArc_half`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eArc_half
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma eArc_half : eArc (1 / 2) = I := by
  rw [eArc, show Real.pi * (1 / 2) = Real.pi / 2 by ring, Real.cos_pi_div_two,
    Real.sin_pi_div_two]
  simp


end KZHolonomy
