import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntAdd
import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntCongr
import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntEqZero
import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntInvSub
import QOU.Transcendental.MathlibExt.CyclicPoch.InterpDeriv
import QOU.Transcendental.MathlibExt.CyclicPoch.QEqOne
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# The single sum of `5₂` as a contour integral

Archimedean step: T3 poly_zero_eq_rectInt
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Set _root_.MathlibExt.CyclicPoch MathlibExt.FigureEightGrowth

/-- **The sum is a contour integral**: `poly 0 = ∮ integrand` around the rectangle `[-1/2, 1/2] × [-b, a]`. The only pole is at `0`. -/
theorem poly_zero_eq_rectInt {N : ℕ} (hN : N ≠ 0) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    rectInt (integrand N) (-(1 / 2)) (1 / 2) (-b) a = poly N 0 := by
  set S : Set ℂ := {z | -1 < z.re ∧ z.re < 1}
  have oS : IsOpen S := (isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const)
  have h0S : (0 : ℂ) ∈ S := by simp [S]
  have hsub : (Icc (-(1 / 2) : ℝ) (1 / 2) ×ℂ Icc (-b) a) ⊆ S := fun z hz => by
    have := hz.1; simp only [mem_preimage, mem_Icc] at this
    constructor <;> linarith [this.1, this.2]
  -- the numerator and the denominator divided by `z`
  let E : ℂ → ℂ := fun z => cexp (2 * Real.pi * I * z) - 1
  have dE : Differentiable ℂ E := by fun_prop
  have E0 : E 0 = 0 := by simp [E]
  have dD : DifferentiableOn ℂ (dslope E 0) S := (differentiableOn_dslope (oS.mem_nhds h0S)).2 dE.differentiableOn
  have hD : ∀ z ≠ 0, dslope E 0 z = E z / z := fun z hz => by rw [dslope_of_ne _ hz, slope_def_field, E0, sub_zero, sub_zero]
  have D0 : dslope E 0 0 = 2 * Real.pi * I := by
    rw [dslope_same]
    have : HasDerivAt E (2 * Real.pi * I) 0 := by
      simpa [E] using (((hasDerivAt_id (0 : ℂ)).const_mul (2 * Real.pi * I)).cexp).sub_const 1
    exact this.deriv
  have Dne : ∀ z ∈ S, dslope E 0 z ≠ 0 := fun z hz => by
    rcases eq_or_ne z 0 with rfl | h0
    · rw [D0]; exact two_pi_I_ne_zero
    · rw [hD z h0]
      refine div_ne_zero (fun h => ?_) h0
      obtain ⟨n, hn⟩ := (Q_eq_one_iff one_ne_zero z).1 (by simpa [E, sub_eq_zero] using h)
      rw [Nat.cast_one, mul_one] at hn
      have h1 := hz.1; have h2 := hz.2
      rw [hn, intCast_re] at h1 h2
      have h1 : -1 < n := by exact_mod_cast h1
      have h2 : n < 1 := by exact_mod_cast h2
      exact h0 (by rw [hn, show n = 0 by omega, Int.cast_zero])
  let G : ℂ → ℂ := fun z => edge N z * poly N z / dslope E 0 z
  have dG : DifferentiableOn ℂ G S := by
    refine DifferentiableOn.div (DifferentiableOn.mul (DifferentiableOn.mul ?_ ?_) ?_) dD Dne
    · unfold gauss; fun_prop
    · exact DifferentiableOn.pow (fun z hz => (hasDerivAt_interp hN hz).differentiableAt.differentiableWithinAt) 3
    · unfold poly step; fun_prop
  have G0 : G 0 = poly N 0 / (2 * Real.pi * I) := by
    change edge N 0 * poly N 0 / dslope E 0 0 = _
    rw [D0]; simp [edge, gauss, interp]
  have dH : DifferentiableOn ℂ (dslope G 0) S := (differentiableOn_dslope (oS.mem_nhds h0S)).2 dG
  have hG : ∀ z ≠ 0, integrand N z = G 0 * (z - 0)⁻¹ + dslope G 0 z := fun z hz => by
    rw [dslope_of_ne _ hz, slope_def_field, sub_zero]
    have : G z / z = integrand N z := by
      simp only [G, integrand]
      rw [hD z hz, div_div, div_mul_cancel₀ _ hz]
    rw [← this]; field_simp; ring
  have fr : rectFrame (-(1 / 2)) (1 / 2) (-b) a ⊆ S := fun z hz => hsub ⟨hz.1, hz.2.1⟩
  have fr0 : ∀ z ∈ rectFrame (-(1 / 2)) (1 / 2) (-b) a, z ≠ 0 := by
    rintro z ⟨-, -, h⟩ rfl
    simp only [zero_re, zero_im] at h
    rcases h with h | h | h | h <;> linarith
  rw [rectInt_congr (g := fun z => G 0 * (z - 0)⁻¹ + dslope G 0 z) (by norm_num) (by linarith) fun z hz => hG z (fr0 z hz),
    rectInt_add (by norm_num) (by linarith) ?_ (dH.continuousOn.mono fr), rectInt_const_mul, rectInt_inv_sub ?_,
    rectInt_eq_zero (by norm_num) (by linarith) (dH.mono hsub), G0, add_zero, div_mul_cancel₀ _ two_pi_I_ne_zero]
  · constructor <;> simp <;> [exact ⟨hb, ha⟩]
  · refine ContinuousOn.mul continuousOn_const (ContinuousOn.inv₀ (by fun_prop) fun z hz => ?_)
    rw [sub_zero]; exact fr0 z hz

end QOU.Mass.FiveTwoVolume
