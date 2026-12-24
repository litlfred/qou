import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2Connection.LieDerivComp

/-!
# The entries of `SU(2)`, differentiated at the identity

Archimedean step: T3 SU2Sphere.lieDeriv_entries
-/

set_option autoImplicit false

open Set Topology Manifold Metric
open QOU.SU2 PrincipalBundle

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)
local notation "𝔤" => GroupLieAlgebra (𝓡 3) SU₂

/-- The entries of a matrix in `SU(2)`, differentiated at `1` along `ξ`. -/
theorem lieDeriv_entries (ξ : 𝔤) :
    lieDeriv (fun u => (toSL2 u).a) ξ = lieRow ξ 0 ∧
    lieDeriv (fun u => (toSL2 u).b) ξ = lieRow ξ 1 ∧
    lieDeriv (fun u => (toSL2 u).c) ξ = -star (lieRow ξ 1) ∧
    lieDeriv (fun u => (toSL2 u).d) ξ = star (lieRow ξ 0) := by
  let p : Fin 2 → ℂ² →L[ℝ] ℂ := fun i => (EuclideanSpace.proj (𝕜 := ℂ) i).restrictScalars ℝ
  let c : ℂ →L[ℝ] ℂ := Complex.conjCLE
  refine ⟨lieDeriv_comp (p 0) ξ, lieDeriv_comp (p 1) ξ, ?_, ?_⟩
  · have : (fun u => (toSL2 u).c) = fun u => (-(c.comp (p 1))) (homeo u : ℂ²) :=
      funext fun u => (isSU2.mem u).2
    rw [this]; exact lieDeriv_comp _ ξ
  · have : (fun u => (toSL2 u).d) = fun u => (c.comp (p 0)) (homeo u : ℂ²) :=
      funext fun u => (isSU2.mem u).1
    rw [this]; exact lieDeriv_comp _ ξ

end SU2Sphere
