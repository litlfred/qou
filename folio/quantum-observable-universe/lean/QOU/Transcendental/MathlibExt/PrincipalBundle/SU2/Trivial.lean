import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.FinrankC2
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.HomeoZero
import QOU.Transcendental.MathlibExt.PrincipalBundle.SphereGroup

/-!
# Continuous principal `SU(2)`-bundles over the sphere are trivial

Archimedean step: T3 SU2Sphere.trivial
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace SU2Sphere

open QOU.SU2

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **Every continuous principal `SU(2)`-bundle over `ℙ¹(ℂ)` is trivial.** -/
theorem trivial {P : Type*} [TopologicalSpace P] [MulAction SU₂ P] [ContinuousSMul SU₂ P]
    {π : P → OnePoint ℂ} (hπ : PrincipalBundle.IsPrincipalBundle SU₂ π) :
    ∃ s : OnePoint ℂ → P, Continuous s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : OnePoint ℂ × SU₂ ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  exact PrincipalBundle.trivial_of_group_sphere (by rw [finrank_c2]; norm_num) homeo hπ

end SU2Sphere
