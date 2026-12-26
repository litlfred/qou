import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# The reflection of `H³` in a vertical plane

The map `(z, t) ↦ (z̄, t)`. It is used for the classification of the isometries
(`QOU.Transcendental.HyperbolicVolume.Isometry`) and for the congruence of a tetrahedron's faces
with their mirror images (`QOU.Transcendental.HyperbolicVolume.Smearing.Reflection`).
-/

set_option autoImplicit false

open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The reflection `(z, t) ↦ (z̄, t)`. -/
noncomputable def conjH (p : H3) : H3 := ⟨conj p.z, p.t, p.pos⟩

end QOU.HyperbolicVolume
