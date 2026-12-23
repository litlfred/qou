import QOU.Transcendental.MathlibExt.AsymptoticLinking.BiotSavartPotential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Gauss's integral over two straight lines is at most one half

For `p, q, u, v` in `ℝ³`, the integral of `|K(x - y) · (u × v)|` over the two whole lines
`x = p + s u`, `y = q + t v` is at most `1/2` (`lintegral_lines_le`). So Gauss's integral over any
two straight segments is at most `1/2` in absolute value, however close they come.

With `z = p - q + s u - t v`, the number `N = z · (u × v)` does not depend on `s, t`, and
`|z|²` is `|u|² (s + β)² + A(t)` with `A(t) = (|u × v|²/|u|²)(t - τ)² + N²/|u × v|²`. The integral
over `s` of `|z|⁻³` is `2 / (|u| A(t))`, and the integral of that over `t` is `2π / |N|`.

Archimedean step: T2 two explicit improper integrals on the line
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.AsymptoticLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma sqrt_one_add_sq_pos (x : ℝ) : 0 < √(1 + x ^ 2) := Real.sqrt_pos.2 (by positivity)

lemma integrable_inv_sqrt_cube : Integrable fun x : ℝ => (√(1 + x ^ 2))⁻¹ ^ 3 := by
  have hm : Measurable fun x : ℝ => (√(1 + x ^ 2))⁻¹ ^ 3 :=
    ((by fun_prop : Measurable fun x : ℝ => √(1 + x ^ 2)).inv).pow_const 3
  refine integrable_inv_one_add_sq.mono' hm.aestronglyMeasurable (Eventually.of_forall fun x => ?_)
  have h1 := sqrt_one_add_sq_pos x
  have h2 : 1 ≤ √(1 + x ^ 2) := Real.one_le_sqrt.2 (le_add_of_nonneg_right (sq_nonneg x))
  have h3 : (√(1 + x ^ 2)) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt (by positivity)
  rw [Real.norm_of_nonneg (by positivity), inv_pow]
  exact inv_anti₀ (by positivity) (h3.symm.le.trans (pow_le_pow_right₀ h2 (by norm_num)))

lemma integral_inv_sqrt_cube : ∫ x : ℝ, (√(1 + x ^ 2))⁻¹ ^ 3 = 2 := by
  have hd : ∀ x : ℝ, HasDerivAt (fun x => x * (√(1 + x ^ 2))⁻¹) ((√(1 + x ^ 2))⁻¹ ^ 3) x := by
    intro x
    have h1 := sqrt_one_add_sq_pos x
    have h3 : (√(1 + x ^ 2)) ^ 2 = 1 + x ^ 2 := Real.sq_sqrt (by positivity)
    have hs : HasDerivAt (fun x : ℝ => √(1 + x ^ 2)) (2 * x / (2 * √(1 + x ^ 2))) x := by
      refine HasDerivAt.sqrt ?_ (by positivity)
      simpa using ((hasDerivAt_id x).pow 2).const_add 1
    refine ((hasDerivAt_id x).mul (hs.inv h1.ne')).congr_deriv ?_
    change 1 * (√(1 + x ^ 2))⁻¹ + x * (-(2 * x / (2 * √(1 + x ^ 2))) / √(1 + x ^ 2) ^ 2) = _
    field_simp
    rw [h3]; ring
  have hsq : ∀ x : ℝ, 0 < x → x * (√(1 + x ^ 2))⁻¹ = (√(1 + (x⁻¹) ^ 2))⁻¹ := by
    intro x hx
    have : √(1 + x ^ 2) = x * √(1 + (x⁻¹) ^ 2) := by
      rw [show 1 + x ^ 2 = x ^ 2 * (1 + (x⁻¹) ^ 2) by field_simp; ring,
        Real.sqrt_mul (sq_nonneg x), Real.sqrt_sq hx.le]
    rw [this]
    have h1 := sqrt_one_add_sq_pos x⁻¹
    field_simp
  have hlim : Tendsto (fun x : ℝ => (√(1 + (x⁻¹) ^ 2))⁻¹) atTop (𝓝 1) := by
    have h0 : Continuous fun y : ℝ => (√(1 + y ^ 2))⁻¹ :=
      (by fun_prop : Continuous fun y : ℝ => √(1 + y ^ 2)).inv₀
        fun y => (sqrt_one_add_sq_pos y).ne'
    have := (h0.tendsto 0).comp tendsto_inv_atTop_zero
    rw [show (√(1 + (0 : ℝ) ^ 2))⁻¹ = 1 by simp] at this
    exact this
  have htop : Tendsto (fun x : ℝ => x * (√(1 + x ^ 2))⁻¹) atTop (𝓝 1) :=
    hlim.congr' ((eventually_gt_atTop 0).mono fun x hx => (hsq x hx).symm)
  have hbot : Tendsto (fun x : ℝ => x * (√(1 + x ^ 2))⁻¹) atBot (𝓝 (-1)) := by
    have := (htop.comp tendsto_neg_atBot_atTop).neg
    refine this.congr fun x => ?_
    simp
  rw [integral_of_hasDerivAt_of_tendsto hd integrable_inv_sqrt_cube hbot htop]
  norm_num

/-- `∫ (A + a²(s + β)²)^(-3/2) ds = 2 / (a A)`. -/
lemma lintegral_inv_cube {A a : ℝ} (hA : 0 < A) (ha : 0 < a) (β : ℝ) :
    ∫⁻ s : ℝ, ENNReal.ofReal ((√(A + a ^ 2 * (s + β) ^ 2))⁻¹ ^ 3) = ENNReal.ofReal (2 / (a * A)) := by
  have hsA : 0 < √A := Real.sqrt_pos.2 hA
  have hsA2 : √A ^ 2 = A := Real.sq_sqrt hA.le
  have hc : a / √A ≠ 0 := (div_pos ha hsA).ne'
  have e : ∀ s : ℝ, (√(A + a ^ 2 * (s + β) ^ 2))⁻¹ ^ 3 =
      (√A)⁻¹ ^ 3 * (√(1 + (a / √A * (s + β)) ^ 2))⁻¹ ^ 3 := by
    intro s
    rw [← mul_pow (√A)⁻¹, ← mul_inv, ← Real.sqrt_mul hA.le]
    congr 4
    rw [mul_pow, div_pow, hsA2]
    field_simp
  have hi : Integrable fun s : ℝ => (√A)⁻¹ ^ 3 * (√(1 + (a / √A * (s + β)) ^ 2))⁻¹ ^ 3 :=
    ((integrable_inv_sqrt_cube.comp_mul_left' hc).comp_add_right β).const_mul _
  simp only [e]
  rw [← ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall fun s => by positivity),
    integral_const_mul,
    integral_add_right_eq_self (fun s : ℝ => (√(1 + (a / √A * s) ^ 2))⁻¹ ^ 3) β,
    Measure.integral_comp_mul_left (fun s : ℝ => (√(1 + s ^ 2))⁻¹ ^ 3), integral_inv_sqrt_cube,
    abs_of_pos (inv_pos.2 (div_pos ha hsA)), smul_eq_mul]
  congr 1
  rw [← hsA2, Real.sqrt_sq hsA.le]
  field_simp

/-- `∫ dt / (b (t - τ)² + c) = π / √(b c)`. -/
lemma lintegral_inv_quad {b c : ℝ} (hb : 0 < b) (hc : 0 < c) (τ : ℝ) :
    ∫⁻ t : ℝ, ENNReal.ofReal ((b * (t - τ) ^ 2 + c)⁻¹) = ENNReal.ofReal (π / (√b * √c)) := by
  have hsb : 0 < √b := Real.sqrt_pos.2 hb
  have hsc : 0 < √c := Real.sqrt_pos.2 hc
  have hb2 : √b ^ 2 = b := Real.sq_sqrt hb.le
  have hc2 : √c ^ 2 = c := Real.sq_sqrt hc.le
  have hk : √b / √c ≠ 0 := (div_pos hsb hsc).ne'
  have e : ∀ t : ℝ, (b * (t - τ) ^ 2 + c)⁻¹ = c⁻¹ * (1 + (√b / √c * (t - τ)) ^ 2)⁻¹ := by
    intro t
    rw [← mul_inv, mul_pow, div_pow, hb2, hc2]
    congr 1
    field_simp
    ring
  have hi : Integrable fun t : ℝ => c⁻¹ * (1 + (√b / √c * (t - τ)) ^ 2)⁻¹ :=
    ((integrable_inv_one_add_sq.comp_mul_left' hk).comp_sub_right τ).const_mul _
  simp only [e]
  rw [← ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall fun s => by positivity),
    integral_const_mul, integral_sub_right_eq_self (fun s : ℝ => (1 + (√b / √c * s) ^ 2)⁻¹) τ,
    Measure.integral_comp_mul_left (fun s : ℝ => (1 + s ^ 2)⁻¹), integral_univ_inv_one_add_sq,
    abs_of_pos (inv_pos.2 (div_pos hsb hsc)), smul_eq_mul]
  congr 1
  conv_lhs => rw [← hc2]
  rw [Real.sqrt_sq hsc.le]
  field_simp

lemma nrm_eq_sqrt (z : E3) : nrm z = √(z ⬝ᵥ z) := by
  rw [← nrm_sq, Real.sqrt_sq (nrm_nonneg z)]

lemma measurable_gauss : Measurable fun p : (E3 × E3) × E3 × E3 =>
    gauss p.1.1 p.1.2 p.2.1 p.2.2 := by
  have h : ∀ i, Measurable fun p : (E3 × E3) × E3 × E3 => bsK (p.1.1 - p.1.2) i := fun i =>
    (measurable_pi_apply i).comp (measurable_bsK.comp (by fun_prop))
  simp only [gauss, dotProduct, Fin.sum_univ_three, cross_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]
  exact (((h 0).mul (by fun_prop)).add ((h 1).mul (by fun_prop))).add ((h 2).mul (by fun_prop))

/-- **Two straight lines.** The integral of `|K(x - y) · (u × v)|` over two lines with velocities
`u` and `v` is at most `1/2`. -/
theorem lintegral_lines_le (p q u v : E3) :
    ∫⁻ t : ℝ, ∫⁻ s : ℝ, ENNReal.ofReal |gauss (p + s • u) (q + t • v) u v| ≤
      ENNReal.ofReal (1 / 2) := by
  set w := p - q with hw
  set N := w ⬝ᵥ (u ⨯₃ v) with hN
  set a2 := u ⬝ᵥ u with ha2
  set n2 := (u ⨯₃ v) ⬝ᵥ (u ⨯₃ v) with hn2
  have hz : ∀ s t : ℝ, p + s • u - (q + t • v) = w + s • u - t • v := fun s t => by
    rw [hw]; module
  have hgN : ∀ s t : ℝ, gauss (p + s • u) (q + t • v) u v =
      (4 * π)⁻¹ * (nrm (w + s • u - t • v))⁻¹ ^ 3 * N := by
    intro s t
    rw [gauss, hz, bsK, smul_dotProduct, smul_eq_mul, hN]
    congr 1
    simp [dotProduct, Fin.sum_univ_three, cross_apply]
    ring
  rcases eq_or_ne N 0 with h0 | h0
  · simp [hgN, h0]
  have hu : u ≠ 0 := by rintro rfl; exact h0 (by simp [hN])
  have hn : u ⨯₃ v ≠ 0 := by intro h; exact h0 (by rw [hN, h, dotProduct_zero])
  have pos : ∀ z : E3, z ≠ 0 → 0 < z ⬝ᵥ z := fun z hz => by
    rw [← nrm_sq]
    have : nrm z ≠ 0 := by
      rw [nrm, norm_ne_zero_iff]
      exact fun h => hz (by simpa using h)
    positivity
  have ha : 0 < a2 := pos u hu
  have hn0 : 0 < n2 := pos _ hn
  -- Gram identities
  have g1 : n2 = a2 * (v ⬝ᵥ v) - (u ⬝ᵥ v) ^ 2 := by
    simp [hn2, ha2, dotProduct, Fin.sum_univ_three, cross_apply]; ring
  have g2 : N ^ 2 = (w ⬝ᵥ w) * n2 - (w ⬝ᵥ u) ^ 2 * (v ⬝ᵥ v) - (w ⬝ᵥ v) ^ 2 * a2
      + 2 * (w ⬝ᵥ u) * (w ⬝ᵥ v) * (u ⬝ᵥ v) := by
    simp [hN, hn2, ha2, dotProduct, Fin.sum_univ_three, cross_apply]; ring
  set c1 := w ⬝ᵥ v - (w ⬝ᵥ u) * (u ⬝ᵥ v) / a2 with hc1
  set τ := c1 * a2 / n2 with hτ
  let A : ℝ → ℝ := fun t => n2 / a2 * (t - τ) ^ 2 + N ^ 2 / n2
  have hcpos : 0 < N ^ 2 / n2 := by positivity
  have hA : ∀ t, 0 < A t := fun t => by
    have : 0 ≤ n2 / a2 * (t - τ) ^ 2 := by positivity
    exact add_pos_of_nonneg_of_pos this hcpos
  have hq : ∀ s t : ℝ, nrm (w + s • u - t • v) =
      √(A t + (√a2) ^ 2 * (s + (w ⬝ᵥ u - t * (u ⬝ᵥ v)) / a2) ^ 2) := by
    intro s t
    rw [nrm_eq_sqrt]
    congr 1
    have e1 : (w + s • u - t • v) ⬝ᵥ (w + s • u - t • v) = w ⬝ᵥ w + s ^ 2 * a2 + t ^ 2 * (v ⬝ᵥ v)
        + 2 * s * (w ⬝ᵥ u) - 2 * t * (w ⬝ᵥ v) - 2 * s * t * (u ⬝ᵥ v) := by
      simp [ha2, dotProduct, Fin.sum_univ_three]; ring
    have e2 : A t = (w ⬝ᵥ w) - (w ⬝ᵥ u) ^ 2 / a2 - 2 * t * c1 + n2 / a2 * t ^ 2 := by
      simp only [A, hτ]
      rw [g2]
      have : n2 / a2 * (t - c1 * a2 / n2) ^ 2 = n2 / a2 * t ^ 2 - 2 * t * c1 + c1 ^ 2 * a2 / n2 := by
        field_simp
        ring
      rw [this, hc1]
      field_simp
      rw [g1]
      ring
    rw [e1, e2, Real.sq_sqrt ha.le, hc1, g1]
    field_simp
    ring
  have hsa : 0 < √a2 := Real.sqrt_pos.2 ha
  have hin : ∀ t : ℝ, ∫⁻ s : ℝ, ENNReal.ofReal |gauss (p + s • u) (q + t • v) u v| =
      ENNReal.ofReal ((4 * π)⁻¹ * |N| * (2 / √a2)) * ENNReal.ofReal ((A t)⁻¹) := by
    intro t
    have : ∀ s : ℝ, ENNReal.ofReal |gauss (p + s • u) (q + t • v) u v| =
        ENNReal.ofReal ((4 * π)⁻¹ * |N|) * ENNReal.ofReal
          ((√(A t + (√a2) ^ 2 * (s + (w ⬝ᵥ u - t * (u ⬝ᵥ v)) / a2) ^ 2))⁻¹ ^ 3) := by
      intro s
      rw [← ENNReal.ofReal_mul (by positivity), hgN, hq, abs_mul, abs_mul,
        abs_of_pos (by positivity : 0 < (4 * π)⁻¹), abs_of_nonneg (by positivity)]
      congr 1; ring
    simp only [this]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_inv_cube (hA t) hsa,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    have := (hA t).ne'
    field_simp
  simp only [hin]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lintegral_inv_quad (div_pos hn0 ha) hcpos, ← ENNReal.ofReal_mul (by positivity)]
  refine ENNReal.ofReal_le_ofReal (le_of_eq ?_)
  have hsn : 0 < √n2 := Real.sqrt_pos.2 hn0
  have hN' : 0 < |N| := abs_pos.2 h0
  rw [Real.sqrt_div hn0.le, Real.sqrt_div (sq_nonneg N), Real.sqrt_sq_eq_abs]
  have := Real.pi_pos
  field_simp
  norm_num

end MathlibExt.AsymptoticLinking
