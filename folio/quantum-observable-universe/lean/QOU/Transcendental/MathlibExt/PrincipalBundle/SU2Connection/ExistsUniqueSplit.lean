import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.ReLieRow

/-!
# The weight split of an `𝔰𝔲(2)`-valued form

Archimedean step: T3 SU2Sphere.existsUnique_split
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The weight split of an `𝔰𝔲(2)`-valued linear form. -/
theorem existsUnique_split {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (A : V →L[ℝ] 𝔤) :
    ∃! B : (V →L[ℝ] ℂ) × (V →L[ℝ] ℂ) × (V →L[ℝ] ℂ),
      (∀ v, lieMatrix (A v) = UqSl2Mod.slMk (B.1 v) (B.2.1 v) (B.2.2 v)) ∧
        ∀ v, (B.1 v).re = 0 ∧ B.2.2 v = -star (B.2.1 v) := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  refine ⟨((p 0).comp (lieRow.comp A), (p 1).comp (lieRow.comp A),
    -(c.comp ((p 1).comp (lieRow.comp A)))), ⟨fun v => lieMatrix_eq (A v),
      fun v => ⟨re_lieRow (A v), rfl⟩⟩, ?_⟩
  rintro ⟨B0, B1, B2⟩ ⟨h, -⟩
  have h' : ∀ v, B0 v = lieRow (A v) 0 ∧ B1 v = lieRow (A v) 1 ∧ B2 v = -star (lieRow (A v) 1) :=
    fun v => UqSl2Mod.slMk_inj ((h v).symm.trans (lieMatrix_eq (A v)))
  exact Prod.ext (ContinuousLinearMap.ext fun v => (h' v).1)
    (Prod.ext (ContinuousLinearMap.ext fun v => (h' v).2.1)
      (ContinuousLinearMap.ext fun v => (h' v).2.2))

end SU2Sphere
