import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# A diagonal sum is a mean over the unit circle

One step of the chain in `FigureEightResurgence.lean`.

`∑ uₖ vₖ` is the constant term of `(∑ uₖ xᵏ)(∑ vₘ x⁻ᵐ)`, so it is at most the maximum of the product on
the unit circle.

Archimedean step: T3 norm_diagonal_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- If `(∑ uₖ xᵏ)(∑ vₘ x⁻ᵐ)` is bounded by `M` on the unit circle, then `|∑ uₖ vₖ| ≤ M`. -/
theorem norm_diagonal_le {u v : ℕ → ℂ} (hu : Summable fun k => ‖u k‖) (hv : Summable fun k => ‖v k‖)
    {M : ℝ} (h : ∀ θ : ℝ, ‖(∑' k, u k * exp (θ * I) ^ k) * ∑' m, v m * exp (-(θ * I)) ^ m‖ ≤ M) :
    ‖∑' k, u k * v k‖ ≤ M := by
  have n1 : ∀ θ : ℝ, ‖exp (θ * I)‖ = 1 := norm_exp_ofReal_mul_I
  have n2 : ∀ θ : ℝ, ‖exp (-(θ * I))‖ = 1 := fun θ => by rw [exp_neg, norm_inv, n1, inv_one]
  let f : ℕ × ℕ → ℝ → ℂ := fun p θ => (u p.1 * exp (θ * I) ^ p.1) * (v p.2 * exp (-(θ * I)) ^ p.2)
  have nf : ∀ p θ, ‖f p θ‖ = ‖u p.1‖ * ‖v p.2‖ := fun p θ => by
    simp only [f]
    rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, n1, n2, one_pow, one_pow, mul_one, mul_one]
  have sp : Summable fun p : ℕ × ℕ => ‖u p.1‖ * ‖v p.2‖ :=
    hu.mul_of_nonneg hv (fun _ => norm_nonneg _) fun _ => norm_nonneg _
  have cf : ∀ p, Continuous (f p) := fun p => by fun_prop
  have hs : ∀ θ : ℝ, HasSum (fun p => f p θ)
      ((∑' k, u k * exp (θ * I) ^ k) * ∑' m, v m * exp (-(θ * I)) ^ m) := fun θ => by
    have a : Summable fun k => ‖u k * exp (θ * I) ^ k‖ := hu.congr fun k => by
      rw [norm_mul, norm_pow, n1, one_pow, mul_one]
    have b : Summable fun k => ‖v k * exp (-(θ * I)) ^ k‖ := hv.congr fun k => by
      rw [norm_mul, norm_pow, n2, one_pow, mul_one]
    have c := (summable_mul_of_summable_norm a b).hasSum
    rw [← tsum_mul_tsum_of_summable_norm a b] at c
    exact c
  have two : (0 : ℝ) < 2 * Real.pi := by positivity
  -- the integral of each term
  have it : ∀ p : ℕ × ℕ, ∫ θ in Ioc 0 (2 * Real.pi), f p θ =
      if p.1 = p.2 then 2 * Real.pi * (u p.1 * v p.2) else 0 := by
    intro p
    have e : ∀ θ : ℝ, f p θ = u p.1 * v p.2 * exp ((((p.1 : ℤ) - p.2 : ℤ) * I) * θ) := fun θ => by
      simp only [f]
      rw [← exp_nat_mul, ← exp_nat_mul, show u p.1 * exp (p.1 * (θ * I)) * (v p.2 * exp (p.2 * -(θ * I))) =
        u p.1 * v p.2 * (exp (p.1 * (θ * I)) * exp (p.2 * -(θ * I))) by ring, ← exp_add]
      congr 2; push_cast; ring
    rw [← intervalIntegral.integral_of_le two.le]
    simp only [e]
    rw [intervalIntegral.integral_const_mul]
    split_ifs with hp
    · rw [hp]; simp; ring
    · have hn : (((p.1 : ℤ) - p.2 : ℤ) : ℂ) ≠ 0 := by
        rw [Int.cast_ne_zero, sub_ne_zero]; exact_mod_cast hp
      rw [integral_exp_mul_complex (mul_ne_zero hn I_ne_zero)]
      have : exp ((((p.1 : ℤ) - p.2 : ℤ) : ℂ) * I * ((2 * Real.pi : ℝ) : ℂ)) = 1 := by
        rw [show (((p.1 : ℤ) - p.2 : ℤ) : ℂ) * I * ((2 * Real.pi : ℝ) : ℂ) =
          (((p.1 : ℤ) - p.2 : ℤ) : ℂ) * (2 * Real.pi * I) by push_cast; ring]
        exact exp_int_mul_two_pi_mul_I _
      rw [this]; simp
  have fin : IsFiniteMeasure (volume.restrict (Ioc 0 (2 * Real.pi))) := ⟨by
    rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  have key := hasSum_integral_of_summable_integral_norm (μ := volume.restrict (Ioc 0 (2 * Real.pi)))
    (F := f) (fun p => ((integrable_const (‖u p.1‖ * ‖v p.2‖)).mono' (cf p).aestronglyMeasurable
      (Eventually.of_forall fun θ => (nf p θ).le))) (by
      simp only [nf, integral_const, smul_eq_mul]; exact sp.mul_left _)
  have e1 : ∫ θ in Ioc 0 (2 * Real.pi), ∑' p, f p θ = ∫ θ in Ioc 0 (2 * Real.pi),
      (∑' k, u k * exp (θ * I) ^ k) * ∑' m, v m * exp (-(θ * I)) ^ m :=
    integral_congr_ae (Eventually.of_forall fun θ => (hs θ).tsum_eq)
  rw [e1] at key
  have dg : HasSum (fun p : ℕ × ℕ => if p.1 = p.2 then 2 * Real.pi * (u p.1 * v p.2) else (0 : ℂ))
      (∑' k, 2 * Real.pi * (u k * v k)) := by
    have inj : Function.Injective fun k : ℕ => (k, k) := fun a b h => (Prod.ext_iff.1 h).1
    refine (inj.hasSum_iff (fun p hp => ?_)).1 ?_
    · rw [if_neg]; rintro h; exact hp ⟨p.1, Prod.ext rfl h⟩
    · simp only [Function.comp_def, if_true]
      refine (Summable.mul_left _ ?_).hasSum
      refine Summable.of_norm ((sp.comp_injective inj).congr fun k => ?_)
      simp
  have e := dg.unique (key.congr_fun fun p => (it p).symm)
  rw [tsum_mul_left] at e
  have b := norm_integral_le_of_norm_le_const (μ := volume.restrict (Ioc 0 (2 * Real.pi)))
    (Eventually.of_forall h)
  rw [← e, norm_mul] at b
  simp only [measureReal_restrict_apply_univ, Real.volume_real_Ioc, sub_zero, max_eq_left two.le] at b
  have nn : ‖(2 * Real.pi : ℂ)‖ = 2 * Real.pi := by
    rw [show (2 * Real.pi : ℂ) = ((2 * Real.pi : ℝ) : ℂ) by push_cast; rfl, norm_real, Real.norm_of_nonneg two.le]
  rw [nn, mul_comm M] at b
  exact le_of_mul_le_mul_left b two

end QOU.QCalculus.FigureEightResurgence
