import Mathlib.Topology.Algebra.Group.Quotient
import QOU.Transcendental.MathlibExt.StokesLie.Germ
import MathlibExt.StokesLie.Bundle

/-!
# The sheaf of Lie algebras of the Stokes sheaf: `homConstL_eq`

A step of `Lie`.

Archimedean step: T2 homConstL_eq
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- `F ↦ A_i F A_j⁻¹`, as a continuous linear automorphism. -/
noncomputable def homConstL (i j : ι) : (V j →L[ℂ] V i) ≃L[ℂ] (V j →L[ℂ] V i) :=
  (M.op j).arrowCongr (M.op i)

theorem homConstL_eq (i j : ι) : (M.homConstL i j).toLinearEquiv = M.homConst i j := by
  ext; rfl

end Graded

end MathlibExt.StokesLie
