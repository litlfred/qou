import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeRotate

/-!
# Relabelling an ideal tetrahedron

The relabelling `z ↦ 1 / (1 − z)` of the shape: the edge parameters and the angles are cycled, the
volume is unchanged, and the law of sines holds.

Archimedean step: T3 `relabelling_every_item`.
-/

namespace QOU.MathlibExt

open _root_.BlochWignerLobachevsky

/-- **Every item of the page on relabelling.** Let `z` be a complex number with positive imaginary
part, `z' = 1 / (1 − z)`, and `θ₁ z = arg z`, `θ₂ z = arg (1 / (1 − z))`, `θ₃ z = arg (1 − 1 / z)`.
Then `z'` has positive imaginary part; `1 / (1 − z') = 1 − 1 / z` and `1 − 1 / z' = z`; the angles of
`z'` are `θ₂ z, θ₃ z, θ₁ z`; the volume, which is the sum of the three values of the Lobachevsky
function, is the same for `z` and `z'`; and `‖z‖ = sin (θ₂ z) / sin (θ₃ z)`. -/
theorem relabelling_every_item (z : ℂ) (hz : 0 < z.im) :
    let θ₁ : ℂ → ℝ := fun w => w.arg
    let θ₂ : ℂ → ℝ := fun w => (1 / (1 - w)).arg
    let θ₃ : ℂ → ℝ := fun w => (1 - 1 / w).arg
    let z' := 1 / (1 - z)
    ∃ hz' : 0 < z'.im,
      (1 / (1 - z') = 1 - 1 / z ∧ 1 - 1 / z' = z) ∧
      (θ₁ z' = θ₂ z ∧ θ₂ z' = θ₃ z ∧ θ₃ z' = θ₁ z) ∧
      (IdealTetrahedron.ofIm z hz).volume = Lob (θ₁ z) + Lob (θ₂ z) + Lob (θ₃ z) ∧
      (IdealTetrahedron.ofIm z' hz').volume = (IdealTetrahedron.ofIm z hz).volume ∧
      ‖z‖ = Real.sin (θ₂ z) / Real.sin (θ₃ z) := by
  intro θ₁ θ₂ θ₃ z'
  let T := IdealTetrahedron.ofIm z hz
  refine ⟨(mobius_im_pos z hz).1, ⟨T.shape_cycle₂ T.shape_ne_zero T.one_sub_shape_ne_zero,
    T.shape_cycle₃⟩, T.rotate_angles, T.volume_eq_lob_sum, T.volume_rotate,
    QOU.Knot.IdealTet.norm_eq_sin_div_sin hz⟩

end QOU.MathlibExt
