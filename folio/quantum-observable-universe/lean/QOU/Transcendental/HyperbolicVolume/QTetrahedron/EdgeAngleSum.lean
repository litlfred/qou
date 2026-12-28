import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

set_option autoImplicit false

/-!
# Angles around the two edges of the figure-eight gluing: `edge_angle_sums`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `edge_angle_sums`

-- Ref: [murakami-h2010] §5.2
-/

open Complex BlochWignerLobachevsky

namespace QOU.HyperbolicVolume.QTetrahedron

/-- If two shapes in the upper half plane satisfy the edge equation of the figure-eight
gluing, the dihedral angles around each of the two edges add up to exactly `2π`. -/
theorem edge_angle_sums {z w : ℂ} (hz : 0 < z.im) (hw : 0 < w.im)
    (e : z * w * (1 - z) * (1 - w) = 1) :
    2 * tetAngle₁ z + tetAngle₃ z + 2 * tetAngle₁ w + tetAngle₃ w = 2 * Real.pi ∧
    2 * tetAngle₂ z + tetAngle₃ z + 2 * tetAngle₂ w + tetAngle₃ w = 2 * Real.pi := by
  have nz : ∀ {u : ℂ}, 0 < u.im → u ≠ 0 := by rintro u h rfl; simp at h
  have ps : ∀ {u : ℂ}, 0 < u.im → 0 < arg u := fun {u} h =>
    lt_of_le_of_ne (arg_nonneg_iff.mpr h.le) fun h0 => h.ne (arg_eq_zero_iff.mp h0.symm).2.symm
  obtain ⟨z2, z3⟩ := tet_im_pos z hz
  obtain ⟨w2, w3⟩ := tet_im_pos w hw
  have sz := tetAngles_sum_eq_pi z hz
  have sw := tetAngles_sum_eq_pi w hw
  have z0 := nz hz
  have w0 := nz hw
  -- the first sum is a multiple of `2π`
  have a : ((2 * tetAngle₁ z + tetAngle₃ z + 2 * tetAngle₁ w + tetAngle₃ w : ℝ) : Real.Angle)
      = ((0 : ℝ) : Real.Angle) := by
    have p : (z * (z * (1 - 1 / z))) * (w * (w * (1 - 1 / w))) = 1 := by
      have hz' : z * (1 - 1 / z) = z - 1 := by field_simp
      have hw' : w * (1 - 1 / w) = w - 1 := by field_simp
      rw [hz', hw']; linear_combination e
    have m : ∀ {u : ℂ}, 0 < u.im → (1 - 1 / u) ≠ 0 →
        ((u * (u * (1 - 1 / u))).arg : Real.Angle)
          = ((2 * tetAngle₁ u + tetAngle₃ u : ℝ) : Real.Angle) := by
      intro u hu h3
      rw [arg_mul_coe_angle (nz hu) (mul_ne_zero (nz hu) h3), arg_mul_coe_angle (nz hu) h3,
        ← Real.Angle.coe_add, ← Real.Angle.coe_add]
      congr 1; simp only [tetAngle₁, tetAngle₃]; ring
    have := arg_mul_coe_angle (mul_ne_zero z0 (mul_ne_zero z0 (nz z3)))
      (mul_ne_zero w0 (mul_ne_zero w0 (nz w3)))
    rw [p, arg_one, m hz (nz z3), m hw (nz w3), ← Real.Angle.coe_add] at this
    rw [this]; congr 1; ring
  obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.mp a
  have hpi := Real.pi_pos
  have a1 : 0 < tetAngle₁ z := ps hz
  have a2 : 0 < tetAngle₂ z := ps z2
  have a3 : 0 < tetAngle₃ z := ps z3
  have b1 : 0 < tetAngle₁ w := ps hw
  have b2 : 0 < tetAngle₂ w := ps w2
  have b3 : 0 < tetAngle₃ w := ps w3
  -- both sums are positive and together make `4π`, so `k = 1`
  have k1 : k = 1 := by
    have lo : (0 : ℝ) < k := by
      by_contra h; push_neg at h; nlinarith
    have hi : (k : ℝ) < 2 := by
      by_contra h; push_neg at h; nlinarith
    have lo' : (0 : ℤ) < k := by exact_mod_cast lo
    have hi' : k < (2 : ℤ) := by exact_mod_cast hi
    omega
  rw [k1] at hk
  push_cast at hk
  exact ⟨by linarith, by linarith⟩

end QOU.HyperbolicVolume.QTetrahedron
