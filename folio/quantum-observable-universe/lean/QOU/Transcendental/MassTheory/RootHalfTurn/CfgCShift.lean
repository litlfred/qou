import QOU.Transcendental.MassTheory.RootHalfTurn.KzBraidRepEq

/-!
# `cfgC_shift`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.HeckeMonodromy`,
where the overview is.

Archimedean step: T1 cfgC_shift
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.BraidPullback QOU.SchurWeyl QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm)
open Complex _root_.KZHolonomy.LocalMonodromy
open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse _root_.KZHolonomy _root_.MathlibExt

/-- A step of `πi` in the parameters exchanges the first two points. -/
lemma cfgC_shift (p : Near) : cfgC (shift p) = permC (Equiv.swap 0 1) (cfgC p) :=
  Subtype.ext (cfg_add_pi _ _ _)

end QOU.Mass.RootHalfTurn
