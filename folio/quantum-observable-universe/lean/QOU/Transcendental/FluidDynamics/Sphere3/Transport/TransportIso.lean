import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerFrame
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.NormFrame
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.NormCompSq
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerAmbient
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.NormAmbient

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The transport in the frames. -/
noncomputable def transportIso {x y : S3} (h : y.v ≠ -x.v) : T3 →ₗᵢ[ℝ] T3 where
  toLinearMap := comp y.v ∘ₗ ambient x.v y.v ∘ₗ frame x.v
  norm_map' a := by
    refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
    change ‖comp y.v (ambient x.v y.v (frame x.v a))‖ ^ 2 = _
    rw [norm_comp_sq y.norm_v, inner_ambient h, norm_ambient h (inner_frame _ _), norm_frame x.norm_v]
    ring

/-- **Parallel transport** from `x` to `y` along the minimal geodesic, in the frame; the identity if
`y = -x`. -/
noncomputable def transport (y x : S3) : T3 ≃ₗᵢ[ℝ] T3 :=
  if h : ⟪x.v, y.v⟫ = -1 then LinearIsometryEquiv.refl ℝ T3
  else (transportIso fun h1 => h ((inner_eq_neg_one_iff _ _).2 h1)).toLinearIsometryEquiv rfl

end QOU.FluidDynamics.S3
