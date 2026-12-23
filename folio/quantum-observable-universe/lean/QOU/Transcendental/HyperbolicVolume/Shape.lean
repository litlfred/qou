import QOU.Transcendental.HyperbolicVolume.Milnor
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance

set_option autoImplicit false

open Complex QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

/-- The shape parameter of the ideal tetrahedron with vertices `∞, v₁, v₂, v₃`. -/
noncomputable def shape (v1 v2 v3 : ℂ) : ℂ := (v3 - v1) / (v2 - v1)

theorem exp_sub_exp (a b : ℝ) :
    exp ((a : ℂ) * I) - exp ((b : ℂ) * I) =
      ((2 * Real.sin ((a - b) / 2) : ℝ) : ℂ) * exp ((((a + b) / 2 + π / 2 : ℝ) : ℂ) * I) := by
  have h : ((2 * Real.sin ((a - b) / 2) : ℝ) : ℂ) =
      (exp (-(((a - b) / 2 : ℝ) : ℂ) * I) - exp ((((a - b) / 2 : ℝ) : ℂ) * I)) * I := by
    push_cast [Complex.ofReal_sin]; rw [Complex.sin]; ring
  have hm : exp ((((a + b) / 2 + π / 2 : ℝ) : ℂ) * I) = exp ((((a + b) / 2 : ℝ) : ℂ) * I) * I := by
    rw [show (((a + b) / 2 + π / 2 : ℝ) : ℂ) * I = (((a + b) / 2 : ℝ) : ℂ) * I + π / 2 * I by
      push_cast; ring, Complex.exp_add, exp_pi_div_two_mul_I]
  have ea : exp ((a : ℂ) * I) =
      exp ((((a - b) / 2 : ℝ) : ℂ) * I) * exp ((((a + b) / 2 : ℝ) : ℂ) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  have eb : exp ((b : ℂ) * I) =
      exp (-(((a - b) / 2 : ℝ) : ℂ) * I) * exp ((((a + b) / 2 : ℝ) : ℂ) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  rw [h, hm, ea, eb]
  linear_combination (exp ((((a - b) / 2 : ℝ) : ℂ) * I) - exp (-(((a - b) / 2 : ℝ) : ℂ) * I)) *
    exp ((((a + b) / 2 : ℝ) : ℂ) * I) * Complex.I_mul_I

theorem exp_div_exp (x y : ℝ) : exp ((x : ℂ) * I) / exp ((y : ℂ) * I) = exp (((x - y : ℝ) : ℂ) * I) := by
  rw [← Complex.exp_sub]; congr 1; push_cast; ring

theorem arg_real_mul_exp {r θ : ℝ} (hr : 0 < r) (h1 : -π < θ) (h2 : θ ≤ π) :
    arg ((r : ℂ) * exp ((θ : ℂ) * I)) = θ := by
  rw [arg_real_mul _ hr, Complex.exp_mul_I]
  exact arg_cos_add_sin_mul_I ⟨h1, h2⟩

section
variable {o : ℂ} {R ψ1 ψ2 ψ3 : ℝ}

theorem shape_eq (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    shape (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I)) (o + R * exp ((ψ3 : ℂ) * I))
      = ((Real.sin ((ψ3 - ψ1) / 2) / Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ)
          * exp ((((ψ3 - ψ2) / 2 : ℝ) : ℂ) * I) := by
  have s21 : 0 < Real.sin ((ψ2 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  unfold shape
  rw [show o + R * exp ((ψ3 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    show o + R * exp ((ψ2 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    mul_div_mul_left _ _ hR', exp_sub_exp, exp_sub_exp]
  have hs : ((2 * Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ) ≠ 0 := by
    exact_mod_cast (by positivity : (2 * Real.sin ((ψ2 - ψ1) / 2)) ≠ 0)
  rw [mul_div_mul_comm, exp_div_exp]
  congr 1
  · push_cast; field_simp
  · congr 3; ring

theorem one_sub_shape_eq (hR : 0 < R) (h12 : ψ1 < ψ2) (h23 : ψ2 < ψ3) (h31 : ψ3 < ψ1 + 2 * π) :
    1 - shape (o + R * exp ((ψ1 : ℂ) * I)) (o + R * exp ((ψ2 : ℂ) * I))
        (o + R * exp ((ψ3 : ℂ) * I))
      = ((Real.sin ((ψ3 - ψ2) / 2) / Real.sin ((ψ2 - ψ1) / 2) : ℝ) : ℂ)
          * exp ((((ψ3 - ψ1) / 2 - π : ℝ) : ℂ) * I) := by
  have s21 : 0 < Real.sin ((ψ2 - ψ1) / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hR' : (R : ℂ) ≠ 0 := by exact_mod_cast hR.ne'
  have hd : exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I) ≠ 0 := by
    rw [exp_sub_exp]
    exact mul_ne_zero (by exact_mod_cast (by positivity : (2 * Real.sin ((ψ2 - ψ1) / 2)) ≠ 0))
      (Complex.exp_ne_zero _)
  unfold shape
  rw [show o + R * exp ((ψ3 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    show o + R * exp ((ψ2 : ℂ) * I) - (o + R * exp ((ψ1 : ℂ) * I)) =
      R * (exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) by ring,
    mul_div_mul_left _ _ hR', one_sub_div hd,
    show exp ((ψ2 : ℂ) * I) - exp ((ψ1 : ℂ) * I) - (exp ((ψ3 : ℂ) * I) - exp ((ψ1 : ℂ) * I)) =
      -(exp ((ψ3 : ℂ) * I) - exp ((ψ2 : ℂ) * I)) by ring,
    exp_sub_exp, exp_sub_exp, ← mul_neg, mul_div_mul_comm]
  have hneg : -exp (((((ψ3 + ψ2) / 2 + π / 2) : ℝ) : ℂ) * I) =
      exp (((((ψ3 + ψ2) / 2 + π / 2 - π) : ℝ) : ℂ) * I) := by
    rw [show ((((ψ3 + ψ2) / 2 + π / 2 - π) : ℝ) : ℂ) * I =
        ((((ψ3 + ψ2) / 2 + π / 2) : ℝ) : ℂ) * I - π * I by push_cast; ring,
      Complex.exp_sub, exp_pi_mul_I]
    ring
  rw [hneg, exp_div_exp]
  congr 1
  · push_cast; field_simp
  · congr 3; ring

theorem inv_real_mul_exp (r θ : ℝ) :
    ((r : ℂ) * exp ((θ : ℂ) * I))⁻¹ = ((r⁻¹ : ℝ) : ℂ) * exp (((-θ : ℝ) : ℂ) * I) := by
  rw [mul_inv, ← Complex.exp_neg]; push_cast; ring_nf

theorem neg_real_mul_exp_div (a b θ φ : ℝ) :
    -((a : ℂ) * exp ((θ : ℂ) * I)) / ((b : ℂ) * exp ((φ : ℂ) * I)) =
      ((a / b : ℝ) : ℂ) * exp (((θ - φ + π : ℝ) : ℂ) * I) := by
  rw [neg_div, mul_div_mul_comm, exp_div_exp]
  have e : exp (((θ - φ + π : ℝ) : ℂ) * I) = -exp (((θ - φ : ℝ) : ℂ) * I) := by
    rw [show ((θ - φ + π : ℝ) : ℂ) * I = ((θ - φ : ℝ) : ℂ) * I + π * I by push_cast; ring,
      Complex.exp_add, exp_pi_mul_I]; ring
  rw [e]; push_cast; ring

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

