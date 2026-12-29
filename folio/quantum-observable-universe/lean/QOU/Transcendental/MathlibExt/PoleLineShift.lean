import QOU.Transcendental.MathlibExt.VerticalLineShift
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.JapaneseBracket

/-!
# Moving a vertical line past a pole of any order

Let `g` be holomorphic on the strip `a ≤ Re s ≤ b`, `a < 0 < b`, and let
`f(s) = c₀ s^{−n−1} + ⋯ + cₙ s^{−1} + g(s)`. If `f` is integrable on both edges and tends to `0` at both ends,
then the two line integrals of `f` differ by `2π cₙ`.

*Why.* A power `s^{−j}` with `j ≥ 2` has the antiderivative `s^{1−j}/(1 − j)`, which tends to `0`, so its
integral over a vertical line is `0`. The rest is the case of a simple pole.

Archimedean step: T3 integral_vertical_sub_eq_coeff
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set

namespace Complex

/-- **A vertical line moved past a pole of order `n + 1` at `0`** picks up `2π` times the residue. -/
theorem integral_vertical_sub_eq_coeff {f g : ℂ → ℂ} {n : ℕ} {c : ℕ → ℂ} {a b : ℝ} {U : Set ℂ} {B : ℝ → ℝ}
    (ha0 : a < 0) (hb0 : 0 < b) (hU : IsOpen U) (hsub : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → s ∈ U)
    (hg : DifferentiableOn ℂ g U)
    (hf : ∀ s ∈ U, s ≠ 0 → f s = (∑ j ∈ Finset.range n, c j * (s ^ (n - j + 1))⁻¹) + c n / s + g s)
    (hB : Tendsto B atTop (𝓝 0))
    (hbd : ∀ s : ℂ, a ≤ s.re → s.re ≤ b → 1 ≤ |s.im| → ‖f s‖ ≤ B |s.im|)
    (ha : Integrable fun y : ℝ => f (a + y * I)) (hb : Integrable fun y : ℝ => f (b + y * I)) :
    (∫ y : ℝ, f (b + y * I)) - ∫ y : ℝ, f (a + y * I) = 2 * Real.pi * c n := by
  have hne : ∀ c : ℝ, c ≠ 0 → ∀ y : ℝ, (c + y * I : ℂ) ≠ 0 := fun c hc y h => hc (by
    have := congrArg re h; simpa using this)
  have hint : ∀ c : ℝ, c ≠ 0 → ∀ k : ℕ, Integrable fun y : ℝ => ((c + y * I : ℂ) ^ (k + 2))⁻¹ := by
    intro c hc k
    have h1 : Integrable fun y : ℝ => (1 + (c⁻¹ * y) ^ 2)⁻¹ :=
      integrable_inv_one_add_sq.comp_mul_left' (inv_ne_zero hc)
    refine (h1.const_mul ((c ^ 2)⁻¹ * (|c| ^ k)⁻¹)).mono'
      (Continuous.aestronglyMeasurable (Continuous.inv₀ (by fun_prop)
        fun y => pow_ne_zero _ (hne c hc y))) (Eventually.of_forall fun y => ?_)
    have h2 : |c| ≤ ‖(c + y * I : ℂ)‖ := by simpa using abs_re_le_norm (c + y * I : ℂ)
    have h3 : 0 < |c| := abs_pos.2 hc
    have h4 : (c ^ 2)⁻¹ * (1 + (c⁻¹ * y) ^ 2)⁻¹ = (‖(c + y * I : ℂ)‖ ^ 2)⁻¹ := by
      rw [← normSq_eq_norm_sq, normSq_add_mul_I]; field_simp
    rw [norm_inv, norm_pow, pow_add, mul_inv, mul_right_comm, h4, mul_comm]
    refine mul_le_mul_of_nonneg_left (inv_anti₀ (pow_pos h3 k) (pow_le_pow_left₀ h3.le h2 k)) (by positivity)
  have hzero : ∀ c : ℝ, c ≠ 0 → ∀ k : ℕ, ∫ y : ℝ, ((c + y * I : ℂ) ^ (k + 2))⁻¹ = 0 := by
    intro c hc k
    have k0 : (k + 1 : ℂ) ≠ 0 := by exact_mod_cast k.succ_ne_zero
    have hd : ∀ y : ℝ, HasDerivAt (fun y : ℝ => I / (k + 1) * ((c + y * I : ℂ) ^ (k + 1))⁻¹)
        ((c + y * I : ℂ) ^ (k + 2))⁻¹ y := by
      intro y
      have h1 : HasDerivAt (fun s : ℂ => (c + s * I : ℂ)) I (y : ℂ) := by
        simpa using ((hasDerivAt_id (y : ℂ)).mul_const I).const_add (c : ℂ)
      refine (((h1.fun_pow (k + 1)).fun_inv (pow_ne_zero _ (hne c hc y))).const_mul
        (I / (k + 1))).comp_ofReal.congr_deriv ?_
      have := hne c hc y
      push_cast
      generalize (c + y * I : ℂ) = z at this ⊢
      field_simp
      linear_combination (-(z ^ (2 * k + 2))) * I_sq
    have hl : ∀ l : Filter ℝ, Tendsto (fun y : ℝ => |y|) l atTop →
        Tendsto (fun y : ℝ => I / (k + 1) * ((c + y * I : ℂ) ^ (k + 1))⁻¹) l (𝓝 0) := by
      intro l hl
      have h2 : Tendsto (fun y : ℝ => ‖(c + y * I : ℂ)‖) l atTop :=
        tendsto_atTop_mono (fun y => by simpa using abs_im_le_norm (c + y * I : ℂ)) hl
      have h3 := ((tendsto_inv₀_cobounded.comp (tendsto_norm_atTop_iff_cobounded.1 h2)).pow (k + 1)).const_mul
        (I / (k + 1) : ℂ)
      simpa [Function.comp_def] using h3
    simpa using integral_of_hasDerivAt_of_tendsto hd (hint c hc k)
      (hl _ tendsto_abs_atBot_atTop) (hl _ tendsto_abs_atTop_atTop)
  let P : ℂ → ℂ := fun s => ∑ j ∈ Finset.range n, c j * (s ^ (n - j + 1))⁻¹
  have ex : ∀ j ∈ Finset.range n, n - j + 1 = (n - j - 1) + 2 := fun j hj => by
    have := Finset.mem_range.1 hj; omega
  have Pi : ∀ x : ℝ, x ≠ 0 → Integrable fun y : ℝ => P (x + y * I) := fun x hx =>
    integrable_finset_sum _ fun j hj => by rw [ex j hj]; exact (hint x hx _).const_mul _
  have Pz : ∀ x : ℝ, x ≠ 0 → ∫ y : ℝ, P (x + y * I) = 0 := fun x hx => by
    simp only [P]
    rw [integral_finset_sum _ fun j hj => by rw [ex j hj]; exact (hint x hx _).const_mul _]
    refine Finset.sum_eq_zero fun j hj => ?_
    rw [ex j hj, integral_const_mul, hzero x hx, mul_zero]
  have split : ∀ s ∈ U, s ≠ 0 → (c n + s * g s) / (s - (0 : ℝ)) = f s - P s := by
    intro s hs h0
    rw [hf s hs h0, ofReal_zero, sub_zero]; simp only [P]; field_simp; ring
  have mem : ∀ x : ℝ, a ≤ x → x ≤ b → ∀ y : ℝ, (x + y * I : ℂ) ∈ U := fun x h1 h2 y =>
    hsub _ (by simpa using h1) (by simpa using h2)
  have hab : a ≤ b := by linarith
  have key := integral_vertical_sub_eq_residue (h := fun s => c n + s * g s) (p := 0)
    (B := fun y => B y + ∑ j ∈ Finset.range n, ‖c j‖ * (y ^ (n - j + 1))⁻¹) ha0 hb0 hU hsub
    ((differentiableOn_id.mul hg).const_add _)
    (by
      have : Tendsto (fun y : ℝ => ∑ j ∈ Finset.range n, ‖c j‖ * (y ^ (n - j + 1))⁻¹) atTop
          (𝓝 (∑ j ∈ Finset.range n, ‖c j‖ * 0)) := tendsto_finset_sum _ fun j _ =>
        (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (Nat.succ_ne_zero _))).const_mul _
      simpa using hB.add this)
    (fun s h1 h2 h3 => by
      have hs : s ≠ 0 := by rintro rfl; simp at h3; linarith
      rw [split s (hsub s h1 h2) hs]
      refine (norm_sub_le _ _).trans (add_le_add (hbd s h1 h2 h3) ((norm_sum_le _ _).trans
        (Finset.sum_le_sum fun j _ => ?_)))
      rw [norm_mul, norm_inv, norm_pow]
      have : |s.im| ≤ ‖s‖ := abs_im_le_norm s
      gcongr)
    ((ha.sub (Pi a ha0.ne)).congr
      (Eventually.of_forall fun y => (split _ (mem a le_rfl hab y) (hne a ha0.ne y)).symm))
    ((hb.sub (Pi b hb0.ne')).congr
      (Eventually.of_forall fun y => (split _ (mem b hab le_rfl y) (hne b hb0.ne' y)).symm))
  simp only [split _ (mem a le_rfl hab _) (hne a ha0.ne _), split _ (mem b hab le_rfl _) (hne b hb0.ne' _)] at key
  rw [integral_sub hb (Pi b hb0.ne'), integral_sub ha (Pi a ha0.ne), Pz _ ha0.ne, Pz _ hb0.ne', sub_zero,
    sub_zero] at key
  simpa using key

end Complex
