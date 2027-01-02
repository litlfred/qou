import QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.ArtinGeneration
import QOU.MassTheory.BraidPullbackHecke
import Mathlib.GroupTheory.Perm.Sign

/-!
# `bp_val`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage`,
where the overview is.

Archimedean step: T1 bp_val
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- The base configuration in the order `π`. -/
def bp (π : Equiv.Perm (Fin 3)) : confSet 3 := permC π (basePt₁ 2)

lemma bp_val (π : Equiv.Perm (Fin 3)) : (bp π : Fin 3 → ℂ) = basePt π := by
  funext i; simp [bp, permC, basePt₁, basePt]

end QOU.Mass.RootHalfTurn
