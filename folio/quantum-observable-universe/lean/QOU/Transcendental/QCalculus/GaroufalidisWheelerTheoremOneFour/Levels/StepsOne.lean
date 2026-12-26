/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.StepsTau

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `steps_one`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `steps_one`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- moving up by integers -/
theorem steps_one {z τ c : ℂ} {A B : ι → ℂ} (h : GenericLine A B τ c) : ∃ K, 0 ≤ K ∧ ∀ (s : ℝ), s ≤ 1 → ∀ n : ℕ,
    ‖integrand z A B τ (c + s * (τ - 1) + n)‖ ≤ K * ‖e ((z + ∑ i, (A i - B i)) / τ)‖ ^ n * ‖integrand z A B τ (c + s * (τ - 1))‖ := by
  have hi := h.im_pos.ne'
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at hi
  have hω : (-(1 - 1 / τ)).im = -(-1 / τ).im := by rw [neg_div, neg_sub, sub_im, one_im, sub_zero, neg_im, neg_neg]
  have hd := dual_im h.im_pos
  have hgap : ∀ i, ∃ ε > 0, ∀ b : ℝ, ε ≤ ‖1 - e ((-latLevel τ (c + B i) : ℝ) + b * (-(1 - 1 / τ)))‖ := fun i =>
    gap (fun n hn => h.off i (-n) (by push_cast; linarith)) (by rw [hω]; linarith)
  choose ε hε hε' using hgap
  obtain ⟨ε₀, h0, h0'⟩ := exists_lb hε
  set f : ℂ → ℝ := fun x => ‖e (-((c + (τ - 1) + x) / τ))‖ with hf
  have hWA : ∀ i, f (A i) + f (B i) ≤ ∑ i, (f (A i) + f (B i)) := fun i =>
    Finset.single_le_sum (f := fun i => f (A i) + f (B i)) (fun i _ => by positivity) (Finset.mem_univ i)
  have hW0 : 0 ≤ ∑ i, (f (A i) + f (B i)) := Finset.sum_nonneg fun i _ => by positivity
  refine ⟨Real.exp (Fintype.card ι * (2 * (∑ i, (f (A i) + f (B i))) / ε₀) * (1 - ‖e (-1 / τ)‖)⁻¹), (Real.exp_pos _).le,
    fun s hs n => ?_⟩
  have him : ∀ x : ℂ, (-((c + (τ - 1) + x) / τ)).im ≤ (-((c + s * (τ - 1) + x) / τ)).im := fun x => by
    have e1 : -((c + s * (τ - 1) + x) / τ) = -((c + (τ - 1) + x) / τ) + ((1 - s : ℝ) : ℂ) * (1 + -1 / τ) := by
      push_cast; field_simp; ring
    rw [e1, add_im (-((c + (τ - 1) + x) / τ)), im_ofReal_mul, add_im, one_im, zero_add]
    have := mul_nonneg (sub_nonneg.2 hs) hd.le; linarith
  have hrep : ∀ i (n : ℕ), e (-((c + s * (τ - 1) + n + B i) / τ)) =
      e ((-latLevel τ (c + B i) : ℝ) + ((c + B i).im / τ.im + s - n - latLevel τ (c + B i) : ℝ) * (-(1 - 1 / τ))) := fun i n => by
    rw [show c + s * (τ - 1) + n + B i = (c + B i) + s * (τ - 1) + n by ring]
    rw [← e_add_nat _ n]
    conv_lhs => rw [latLevel_eq hi (c + B i)]
    congr 1; push_cast; field_simp; ring
  have := iter_bound (ι := ι) (q := e (-1 / τ)) (t := e ((z + ∑ i, (A i - B i)) / τ)) (norm_e_lt hd) hW0 h0
    (a := fun i => e (-((c + s * (τ - 1) + A i) / τ)))
    (b := fun i => e (-((c + s * (τ - 1) + B i) / τ))) (g := fun n => integrand z A B τ (c + s * (τ - 1) + n))
    (fun i => ?_) (fun i => ?_) (fun i n => ?_) (fun n => ?_) n
  · simpa using this
  · exact (norm_e_mono (him _)).trans ((le_add_of_nonneg_right (norm_nonneg _)).trans (hWA i))
  · exact (norm_e_mono (him _)).trans ((le_add_of_nonneg_left (norm_nonneg _)).trans (hWA i))
  · rw [← e_nat_mul, ← e_add, show -((c + s * (τ - 1) + B i) / τ) + n * (-1 / τ) = -((c + s * (τ - 1) + n + B i) / τ) by ring, hrep]
    exact (h0' i).trans (hε' i _)
  · have hl : ∀ x, latLevel τ (c + s * (τ - 1) + n + x) = latLevel τ (c + x) + n := fun x => by
      rw [show c + s * (τ - 1) + n + x = (c + x) + s * (τ - 1) + n by ring, latLevel_add, latLevel_line hi, latLevel_nat]
    simp only
    rw [show c + s * (τ - 1) + ((n + 1 : ℕ) : ℂ) = c + s * (τ - 1) + n + 1 by push_cast; ring,
      integrand_add_one' hi (fun i => by rw [hl]; have := h.left i; positivity)
        (fun i hc => by
          obtain ⟨k, hk⟩ := latLevel_cone_int hi hc
          rw [latLevel_sub, latLevel_tau hi, hl] at hk
          exact h.off i (k + 1 - n) (by push_cast; linarith))
        (fun i hc => by
          refine e_div_ne_one_of_latLevel (τ := τ) hi (fun k hk => ?_) hc
          rw [hl] at hk
          exact h.off i (k - n) (by push_cast; linarith))]
    simp only [← e_nat_mul, ← e_add]
    congr 3; ext i; rw [show -((c + s * (τ - 1) + n + A i) / τ) = -((c + s * (τ - 1) + A i) / τ) + n * (-1 / τ) by ring,
      show -((c + s * (τ - 1) + n + B i) / τ) = -((c + s * (τ - 1) + B i) / τ) + n * (-1 / τ) by ring]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
