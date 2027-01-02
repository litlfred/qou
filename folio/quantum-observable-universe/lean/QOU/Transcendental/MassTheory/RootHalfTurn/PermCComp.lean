import QOU.Transcendental.MassTheory.RootHalfTurn.CfgCShift

/-!
# `permC_comp`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.HeckeMonodromy`,
where the overview is.

Archimedean step: T1 permC_comp
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- Relabelling twice. -/
lemma permC_comp (π τ : Equiv.Perm (Fin 3)) (x : confSet 3) :
    permC τ (permC π x) = permC (π * τ) x := rfl

end QOU.Mass.RootHalfTurn
