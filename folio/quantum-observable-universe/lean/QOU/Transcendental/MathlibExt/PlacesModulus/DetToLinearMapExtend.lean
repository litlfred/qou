import QOU.Transcendental.MathlibExt.PlacesModulus.ModulusEq

/-!
# The determinant of an element of `GL_n` at the archimedean places, step 3 of 6: `det_toLinearMap_extend`

The overview is in `QOU.Transcendental.MathlibExt.PlacesModulus`.

Archimedean step: T3 `GeneralLinear.det_toLinearMap_extend`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable {R : Type} [CommRing R] [DecidableEq κ] (φ : ∀ i, R →+* 𝕜 i)

omit [Fintype ι] in
theorem det_toLinearMap_extend (i : ι) (g : (κ → R) →ₗ[R] κ → R) :
    LinearMap.det (extend φ i g).toLinearMap = φ i (LinearMap.det g) := by
  have h₁ := (EuclideanSpace.basisFun κ (𝕜 i)).toBasis.det_comp (extend φ i g).toLinearMap
    (EuclideanSpace.basisFun κ (𝕜 i)).toBasis
  have h₂ := (Pi.basisFun R κ).det_comp g (Pi.basisFun R κ)
  rw [Module.Basis.det_self, mul_one] at h₁ h₂
  rw [← h₁, ← h₂, Module.Basis.det_apply, Module.Basis.det_apply, RingHom.map_det]
  refine congrArg _ (funext fun k => funext fun l => ?_)
  have h₃ : extend φ i g ((EuclideanSpace.basisFun κ (𝕜 i)).toBasis l) =
      vec φ i (g (Pi.basisFun R κ l)) := by
    rw [← vec_single φ i l, extend_vec, Pi.basisFun_apply]
  exact congrArg (fun v : EuclideanSpace (𝕜 i) κ => v k) h₃

end MathlibExt.GeneralLinear
