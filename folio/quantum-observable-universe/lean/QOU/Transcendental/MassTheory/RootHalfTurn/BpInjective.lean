import QOU.Transcendental.MassTheory.RootHalfTurn.BpVal

/-!
# `bp_injective`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage`,
where the overview is.

Archimedean step: T1 bp_injective
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

lemma bp_injective : Function.Injective bp := fun π τ h =>
  basePt_injective (by rw [← bp_val, ← bp_val, h])

end QOU.Mass.RootHalfTurn
