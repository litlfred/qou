import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ReLieRow

/-!
# The Lie algebra of `SU(2)` is `𝔰𝔲(2)`

Archimedean step: T3 SU2Sphere.mem_range_lieMatrix_iff
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

/-- **The Lie algebra of `SU(2)` is `𝔰𝔲(2)`.** -/
theorem mem_range_lieMatrix_iff (x : LieAlgebra.SpecialLinear.sl (Fin 2) ℂ) :
    x ∈ range lieMatrix ↔ ∃ a b : ℂ, a.re = 0 ∧ x = UqSl2Mod.slMk a b (-star b) := by
  constructor
  · rintro ⟨ξ, rfl⟩; exact ⟨_, _, re_lieRow ξ, lieMatrix_eq ξ⟩
  · rintro ⟨a, b, ha, rfl⟩
    obtain ⟨ξ, hξ⟩ := (range_lieRow !₂[a, b]).2 ha
    refine ⟨ξ, ?_⟩
    rw [lieMatrix_eq, hξ]; rfl

end SU2Sphere
