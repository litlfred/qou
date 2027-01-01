import QOU.Transcendental.MathlibExt.StraightVolumeForm.VolFormApply

/-!
# The standard three-form on the plane is the hyperbolic volume form

In the four coordinates of a hermitian `2 × 2` matrix the standard three-form, for the imaginary part of
the trace, is `6 det(x, v₀, v₁, v₂) / q(x)²`, with `q` the determinant. Its integral over a straight simplex is the volume
integral of the ten values of `q` and its polar form.

Archimedean step: T3 `MathlibExt.GeneralLinear.simplexIntegral_volForm`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex

/-- **The integral of the volume form over a straight simplex.** -/
theorem simplexIntegral_volForm (hU : Convex ℝ (squares Plane)) (p : Fin 4 → cone Plane) :
    simplexIntegral hU 3 p volForm = 6 * det4 (hermCoords (p 0)) (hermCoords (p 1)) (hermCoords (p 2)) (hermCoords (p 3)) * cubeVolume (vertexValues fun i => hermCoords (p i)) := by
  set c : ℝ := 6 * det4 (hermCoords (p 0)) (hermCoords (p 1)) (hermCoords (p 2)) (hermCoords (p 3)) with hc
  have hm : ∀ i, 0 < vertexValues (fun i => hermCoords (p i)) i := by
    have h (i : Fin 4) := hermCoords_pos (p i).2
    intro i
    fin_cases i
    · exact (h 0).2.2
    · exact (h 1).2.2
    · exact (h 2).2.2
    · exact (h 3).2.2
    · exact polarForm_pos (h 0) (h 1)
    · exact polarForm_pos (h 0) (h 2)
    · exact polarForm_pos (h 0) (h 3)
    · exact polarForm_pos (h 1) (h 2)
    · exact polarForm_pos (h 1) (h 3)
    · exact polarForm_pos (h 2) (h 3)
  have hs {a b : Herm Plane} (ha : a ∈ squares Plane) (hb : b ∈ squares Plane) {t : ℝ} (ht : t ∈ Set.uIcc (0 : ℝ) 1) :
      a + t • (b - a) ∈ squares Plane := by
    rw [Set.uIcc_of_le zero_le_one] at ht
    have := hU ha hb (sub_nonneg.2 ht.2) ht.1 (sub_add_cancel 1 t)
    convert this using 1
    module
  rw [cubeVolume_eq hm, ← intervalIntegral.integral_const_mul]
  change (coneOp hU (p 2) (coneOp hU (p 1) (coneOp hU (p 0) volForm))).1 (p 3) ![] = _
  rw [coneOp_apply_apply hU _ _ (p 3).2]
  refine intervalIntegral.integral_congr fun r hr => ?_
  have h₁ := hs (p 2).2 (p 3).2 hr
  rw [coneOp_apply_apply hU _ _ h₁, pow_zero, one_mul, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun s hs' => ?_
  have h₂ := hs (p 1).2 h₁ hs'
  rw [coneOp_apply_apply hU _ _ h₂, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun t ht => ?_
  have h₃ := hs (p 0).2 h₂ ht
  rw [volForm_apply h₃]
  have e₁ (a b : Herm Plane) (t : ℝ) : hermCoords (a + t • (b - a)) = hermCoords a + t • (hermCoords b - hermCoords a) := by
    rw [map_add, map_smul, map_sub]
  have q : detForm (hermCoords ((p 0 : Herm Plane) + t • ((p 1 : Herm Plane) + s • ((p 2 : Herm Plane) + r • ((p 3 : Herm Plane) - p 2) - p 1) - p 0))) =
      simplexQuad (vertexValues fun i => hermCoords (p i)) (r, s, t) := by
    rw [e₁, e₁, e₁]
    simp only [simplexQuad, vertexValues, Matrix.cons_val, detForm, polarForm, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring
  have v : det4 (hermCoords ((p 0 : Herm Plane) + t • ((p 1 : Herm Plane) + s • ((p 2 : Herm Plane) + r • ((p 3 : Herm Plane) - p 2) - p 1) - p 0)))
      (hermCoords ((p 1 : Herm Plane) + s • ((p 2 : Herm Plane) + r • ((p 3 : Herm Plane) - p 2) - p 1) - p 0))
      (hermCoords ((p 2 : Herm Plane) + r • ((p 3 : Herm Plane) - p 2) - p 1)) (hermCoords ((p 3 : Herm Plane) - p 2)) =
      det4 (hermCoords (p 0)) (hermCoords (p 1)) (hermCoords (p 2)) (hermCoords (p 3)) := by
    rw [e₁, map_sub hermCoords _ (p 0 : Herm Plane), e₁, map_sub hermCoords _ (p 1 : Herm Plane), e₁, map_sub hermCoords _ (p 2 : Herm Plane)]
    simp only [det4, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring
  rw [q, volKernel, hc, ← v]
  exact (by intro V Q; ring : ∀ V Q : ℝ, s ^ 1 * (t ^ 2 * (6 * V / Q)) = 6 * V * (s * t ^ 2 / Q)) _ _

end MathlibExt.GeneralLinear
