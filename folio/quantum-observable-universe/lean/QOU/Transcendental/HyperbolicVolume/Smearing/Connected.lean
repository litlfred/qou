import QOU.Transcendental.HyperbolicVolume.Geometry

/-!
# `H³` is connected
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics

instance : Nonempty H3 := ⟨⟨0, 1, one_pos⟩⟩

instance : ConnectedSpace H3 where
  toNonempty := inferInstance
  isPreconnected_univ := (H3.isOpenEmbedding_coords.isInducing.isPreconnected_image).1 (by
    rw [image_univ, show range H3.coords = {x : ℂ × ℝ | 0 < x.2} from
      Subset.antisymm (range_subset_iff.2 H3.pos) fun x h => ⟨⟨x.1, x.2, h⟩, rfl⟩]
    exact ((convex_Ioi (0 : ℝ)).linear_preimage (LinearMap.snd ℝ ℂ ℝ)).isPreconnected)

end QOU.HyperbolicVolume
