import QOU.Transcendental.HyperbolicVolume.Shape.NegRealMulExpDiv
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The shape of an ideal tetrahedron: `vol_idealTetrahedron_eq_blochD`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Shape`.

Archimedean step: T3 `vol_idealTetrahedron_eq_blochD`
-/

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

/-- **The volume of an ideal tetrahedron is the Bloch–Wigner function of its shape.**  For the
ideal tetrahedron with vertices `∞, v₁, v₂, v₃` (on the circle of radius `R` about `o`, in
counter-clockwise order), `vol = D(z)` with `z = (v₃ − v₁)/(v₂ − v₁)`. -/
theorem vol_idealTetrahedron_eq_blochD (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3)
    (h31 : ψ3 < ψ1 + 2 * π) :
    QOU.FluidDynamics.H3.vol (idealTetrahedron o R ψ1 ψ2 ψ3)
      = ENNReal.ofReal (blochD (shape (o + R * exp ((ψ1 : ℂ) * I))
          (o + R * exp ((ψ2 : ℂ) * I)) (o + R * exp ((ψ3 : ℂ) * I)))) := by
  have s21 : 0 < Real.sin ((ψ2 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s31 : 0 < Real.sin ((ψ3 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have s32 : 0 < Real.sin ((ψ3 - ψ2) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hz := shape_eq (o := o) hR h12 h23 h31
  have h1z := one_sub_shape_eq (o := o) hR h12 h23 h31
  set z := shape (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
    (o + R * exp ((ψ3 : ℂ) * I))
  have him : 0 < z.im := by
    rw [hz, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.add_im,
      Complex.add_re, Complex.mul_re, Complex.I_re, Complex.I_im]
    simp
    exact mul_pos (div_pos s31 s21) (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith))
  have hz0 : z ≠ 0 := fun h => by rw [h] at him; simp at him
  have hα : BlochWignerLobachevsky.tetAngle₁ z = (ψ3 - ψ2) / 2 := by
    show arg z = _
    rw [hz]; exact arg_real_mul_exp (div_pos s31 s21) (by linarith) (by linarith)
  have hβ : BlochWignerLobachevsky.tetAngle₂ z = π - (ψ3 - ψ1) / 2 := by
    show arg (1 / (1 - z)) = _
    rw [one_div, h1z, inv_real_mul_exp]
    rw [show -((ψ3 - ψ1) / 2 - π) = π - (ψ3 - ψ1) / 2 by ring]
    exact arg_real_mul_exp (inv_pos.2 (div_pos s32 s21)) (by linarith) (by linarith)
  have hγ : BlochWignerLobachevsky.tetAngle₃ z = (ψ2 - ψ1) / 2 := by
    show arg (1 - 1 / z) = _
    have e : 1 - 1 / z = -(1 - z) / z := by field_simp; ring
    rw [e, h1z, hz, neg_real_mul_exp_div,
      show (ψ3 - ψ1) / 2 - π - (ψ3 - ψ2) / 2 + π = (ψ2 - ψ1) / 2 by ring]
    exact arg_real_mul_exp (div_pos (div_pos s32 s21) (div_pos s31 s21)) (by linarith)
      (by linarith)
  rw [vol_idealTetrahedron hR h12 h23 h31, blochD_eq_lob him, BlochWignerLobachevsky.BlochWigner_lob,
    hα, hβ, hγ]
  simp only [BlochWignerLobachevsky.Lob]
  congr 1
  rw [show 2 * ((ψ3 - ψ2) / 2) = ψ3 - ψ2 by ring,
    show 2 * (π - (ψ3 - ψ1) / 2) = ψ1 + 2 * π - ψ3 by ring,
    show 2 * ((ψ2 - ψ1) / 2) = ψ2 - ψ1 by ring]
  ring

end
end QOU.HyperbolicVolume
