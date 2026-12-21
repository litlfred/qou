import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.RegularStrictMaxIdealSimplexVolume
import QOU.Transcendental.BraidKnotOctonion.KummerUnitCircle.BlochWignerLobExp

/-!
# The regular ideal tetrahedron has the largest volume

Content sibling of `prop:thurston-volume-additivity`, step 4 of its proof. On the upper half
plane the Bloch–Wigner function `D` has the strict maximum `D(e^{iπ/3}) = Cl₂(π/3)`, reached
only at the regular shape.

Archimedean step: T3 `blochWigner_lob_lt_regular`
Ref: [milnor1982] [thurston1978] Ch. 7
-/

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open Complex _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

/-- The shape `e^{iπ/3}` of the regular ideal tetrahedron. -/
noncomputable def regularShape : ℂ := exp (((Real.pi / 3 : ℝ) : ℂ) * I)

/-- A shape in the upper half plane with `arg z = π/3` and `arg 1/(1−z) = π/3` is regular. -/
lemma eq_regularShape_of_angles {z : ℂ} (hz : 0 < z.im) (h1 : tetAngle₁ z = Real.pi / 3)
    (h2 : tetAngle₂ z = Real.pi / 3) : z = regularShape := by
  have hsub : (1 - z).im < 0 := by simpa using hz
  have harg : arg (1 - z) = -(Real.pi / 3) := by
    have hne : arg (1 - z) ≠ Real.pi := fun h => by
      have := (arg_eq_pi_iff.1 h).2; linarith
    have := h2
    rw [tetAngle₂, one_div, arg_inv, if_neg hne] at this
    linarith
  have hz' : z = ‖z‖ * exp (((Real.pi / 3 : ℝ) : ℂ) * I) := by
    have h := (norm_mul_exp_arg_mul_I z).symm
    rwa [show arg z = Real.pi / 3 from h1] at h
  have hw : 1 - z = ‖1 - z‖ * exp (((-(Real.pi / 3) : ℝ) : ℂ) * I) := by
    have h := (norm_mul_exp_arg_mul_I (1 - z)).symm
    rwa [harg] at h
  have zre : z.re = ‖z‖ * (1 / 2) := by
    have := congrArg re hz'
    rwa [re_ofReal_mul, exp_ofReal_mul_I_re, Real.cos_pi_div_three] at this
  have zim : z.im = ‖z‖ * (√3 / 2) := by
    have := congrArg im hz'
    rwa [im_ofReal_mul, exp_ofReal_mul_I_im, Real.sin_pi_div_three] at this
  have wre : 1 - z.re = ‖1 - z‖ * (1 / 2) := by
    have := congrArg re hw
    rwa [re_ofReal_mul, exp_ofReal_mul_I_re, Real.cos_neg, Real.cos_pi_div_three, sub_re,
      one_re] at this
  have wim : z.im = ‖1 - z‖ * (√3 / 2) := by
    have := congrArg im hw
    rw [im_ofReal_mul, exp_ofReal_mul_I_im, Real.sin_neg, Real.sin_pi_div_three, sub_im,
      one_im] at this
    linarith
  have h3 : (0 : ℝ) < √3 := Real.sqrt_pos.2 (by norm_num)
  have hnorm : ‖z‖ = 1 := by
    have : ‖z‖ = ‖1 - z‖ := by
      have := zim.symm.trans wim
      nlinarith
    linarith
  rw [hz', hnorm, ofReal_one, one_mul, regularShape]

/-- The three dihedral angles of the ideal tetrahedron of shape `z`. -/
noncomputable def shapeAngles (z : ℂ) : Fin 3 → ℝ := ![tetAngle₁ z, tetAngle₂ z, tetAngle₃ z]

/-- `D(z)` is Milnor's volume function at the dihedral angles of `z`. -/
lemma blochWigner_lob_eq_idealSimplexVolume (z : ℂ) :
    BlochWigner_lob z = idealSimplexVolume (shapeAngles z) := by
  simp only [BlochWigner_lob, idealSimplexVolume, shapeAngles, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]

/-- The regular shape has all three dihedral angles equal to `π/3`. -/
lemma shapeAngles_regularShape : shapeAngles regularShape = regTetAngles := by
  have hp := Real.pi_pos
  have h0 : 0 < Real.pi / 3 := by positivity
  have h1 : Real.pi / 3 < Real.pi := by linarith
  have h2 : (Real.pi - Real.pi / 3) / 2 = Real.pi / 3 := by ring
  have e1 := QOU.Knot.Kummer.tetAngle₁_exp h0 h1
  have e2 := QOU.Knot.Kummer.tetAngle₂_exp h0 h1
  have e3 := QOU.Knot.Kummer.tetAngle₃_exp h0 h1
  rw [h2] at e2 e3
  funext j
  fin_cases j
  · exact e1
  · exact e2
  · exact e3

/-- The dihedral angles of a shape in the upper half plane are positive with sum `π`. -/
lemma shapeAngles_mem {z : ℂ} (hz : 0 < z.im) :
    shapeAngles z ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)) := by
  refine ⟨fun j => ?_, ?_⟩
  · fin_cases j
    · exact (arg_mem_Ioo_of_im_pos z hz).1
    · exact (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).1).1
    · exact (arg_mem_Ioo_of_im_pos _ (tet_im_pos z hz).2).1
  · exact (mem_tetAngleAffineSlice_iff _).2 (tetAngles_sum_eq_pi z hz)

/-- **The regular shape is the strict maximum of `D`** on the upper half plane. -/
theorem blochWigner_lob_lt_regular {z : ℂ} (hz : 0 < z.im) (hne : z ≠ regularShape) :
    BlochWigner_lob z < BlochWigner_lob regularShape := by
  rw [blochWigner_lob_eq_idealSimplexVolume, blochWigner_lob_eq_idealSimplexVolume,
    shapeAngles_regularShape]
  exact regular_strict_max_idealSimplexVolume (shapeAngles_mem hz) fun h => hne
    (eq_regularShape_of_angles hz (congrFun h 0) (congrFun h 1))

end QOU.Archimedean.ThurstonVolumeAdditivity
