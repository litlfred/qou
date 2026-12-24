import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.RegularShape

/-!
# The regular shape lies in the upper half plane

Content sibling of `prop:thurston-volume-additivity`, step 5 of its proof.

Archimedean step: T3 `regularShape_im_pos`
Ref: [thurston1978] Ch. 4
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

/-- The regular shape lies in the upper half plane. -/
lemma regularShape_im_pos : 0 < regularShape.im := by
  rw [regularShape, Complex.exp_ofReal_mul_I_im]
  exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith [Real.pi_pos])

end QOU.Archimedean.ThurstonVolumeAdditivity
