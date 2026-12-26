import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieMatrixEq

/-!
# The weight split keeps the class of a form

Archimedean step: T3 SU2Sphere.isCkForm_split
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The three parts of the weight split of a `C^m` form are `C^m`. -/
theorem isCkForm_split {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
    [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
    [IsManifold IM 1 M] {m : ℕ∞} {A : ∀ x : M, TangentSpace IM x →L[ℝ] 𝔤}
    (hA : IsCkForm IM m (E := EuclideanSpace ℝ (Fin 3)) A)
    {B0 B1 B2 : ∀ x : M, TangentSpace IM x →L[ℝ] ℂ}
    (h : ∀ x v, lieMatrix (A x v) = UqSl2Mod.slMk (B0 x v) (B1 x v) (B2 x v)) :
    IsCkForm IM m B0 ∧ IsCkForm IM m B1 ∧ IsCkForm IM m B2 := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  have key : ∀ L : 𝔤 →L[ℝ] ℂ, ContMDiff IM.tangent 𝓘(ℝ, ℂ) m
      fun v : TangentBundle IM M => L (A v.1 v.2) := fun L =>
    ContMDiff.comp (E' := EuclideanSpace ℝ (Fin 3)) (H' := EuclideanSpace ℝ (Fin 3))
      (M' := EuclideanSpace ℝ (Fin 3)) (I' := 𝓡 3) (g := L)
      (ContinuousLinearMap.contMDiff (E := EuclideanSpace ℝ (Fin 3)) L) hA
  have h' : ∀ x v, B0 x v = lieRow (A x v) 0 ∧ B1 x v = lieRow (A x v) 1 ∧
      B2 x v = -star (lieRow (A x v) 1) :=
    fun x v => UqSl2Mod.slMk_inj ((h x v).symm.trans (lieMatrix_eq (A x v)))
  exact ⟨(key ((p 0).comp lieRow)).congr fun v => (h' v.1 v.2).1,
    (key ((p 1).comp lieRow)).congr fun v => (h' v.1 v.2).2.1,
    (key (-(c.comp ((p 1).comp lieRow)))).congr fun v => (h' v.1 v.2).2.2⟩

end SU2Sphere
