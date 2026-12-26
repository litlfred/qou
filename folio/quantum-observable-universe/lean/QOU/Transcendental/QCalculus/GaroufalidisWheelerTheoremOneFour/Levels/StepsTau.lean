/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.EAddNat

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `steps_tau`

The level of a point, the sum of its coordinates in the real basis `1`, `τ`.

Archimedean step: T3 `steps_tau`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- moving up by multiples of `τ` -/
theorem steps_tau {z τ c : ℂ} {A B : ι → ℂ} (h : GenericLine A B τ c) : ∃ K, 0 ≤ K ∧ ∀ (j : ℕ) (s : ℝ), 0 ≤ s → ∀ n : ℕ,
    ‖integrand z A B τ (c + j + s * (τ - 1) + n * τ)‖ ≤ K * ‖e z‖ ^ n * ‖integrand z A B τ (c + j + s * (τ - 1))‖ := by
  have hi := h.im_pos.ne'
  have hgap : ∀ i, ∃ ε > 0, ∀ b : ℝ, ε ≤ ‖1 - e (latLevel τ (c + B i) + b * (τ - 1))‖ := fun i => gap (h.off i) (by simpa using hi)
  choose ε hε hε' using hgap
  obtain ⟨ε₀, h0, h0'⟩ := exists_lb hε
  have hWA : ∀ i, ‖e (c + A i)‖ + ‖e (c + B i)‖ ≤ ∑ i, (‖e (c + A i)‖ + ‖e (c + B i)‖) := fun i =>
    Finset.single_le_sum (f := fun i => ‖e (c + A i)‖ + ‖e (c + B i)‖) (fun i _ => by positivity) (Finset.mem_univ i)
  have hW0 : 0 ≤ ∑ i, (‖e (c + A i)‖ + ‖e (c + B i)‖) := Finset.sum_nonneg fun i _ => by positivity
  refine ⟨Real.exp (Fintype.card ι * (2 * (∑ i, (‖e (c + A i)‖ + ‖e (c + B i)‖)) / ε₀) * (1 - ‖e τ‖)⁻¹), (Real.exp_pos _).le,
    fun j s hs n => ?_⟩
  have him : ∀ x : ℂ, x.im ≤ (x + s * (τ - 1)).im := fun x => by
    rw [add_im, im_ofReal_mul, sub_im, one_im, sub_zero]; have := mul_nonneg hs h.im_pos.le; linarith
  have hrep : ∀ i (n : ℕ), e (c + j + s * (τ - 1) + n * τ + B i) =
      e (latLevel τ (c + B i) + ((c + B i).im / τ.im + s + n : ℝ) * (τ - 1)) := fun i n => by
    rw [show c + j + s * (τ - 1) + n * τ + B i = (c + B i) + (s + n) * (τ - 1) + (j + n : ℕ) by push_cast; ring, e_add_nat]
    conv_lhs => rw [latLevel_eq hi (c + B i)]
    congr 1; push_cast; ring
  have := iter_bound (ι := ι) (q := e τ) (t := e z) (norm_e_lt h.im_pos) hW0 h0 (a := fun i => e (c + j + s * (τ - 1) + A i))
    (b := fun i => e (c + j + s * (τ - 1) + B i)) (g := fun n => integrand z A B τ (c + j + s * (τ - 1) + n * τ))
    (fun i => ?_) (fun i => ?_) (fun i n => ?_) (fun n => ?_) n
  · simpa using this
  · simp only
    rw [show c + j + s * (τ - 1) + A i = c + A i + s * (τ - 1) + j by ring, e_add_nat]
    exact (norm_e_mono (him _)).trans ((le_add_of_nonneg_right (norm_nonneg _)).trans (hWA i))
  · simp only
    rw [show c + j + s * (τ - 1) + B i = c + B i + s * (τ - 1) + j by ring, e_add_nat]
    exact (norm_e_mono (him _)).trans ((le_add_of_nonneg_left (norm_nonneg _)).trans (hWA i))
  · rw [← e_nat_mul, ← e_add, show c + j + s * (τ - 1) + B i + n * τ = c + j + s * (τ - 1) + n * τ + B i by ring, hrep]
    exact (h0' i).trans (hε' i _)
  · have hl : ∀ x, latLevel τ (c + j + s * (τ - 1) + n * τ + x) = latLevel τ (c + x) + j + n := fun x => by
      rw [show c + j + s * (τ - 1) + n * τ + x = (c + x) + s * (τ - 1) + j + n * τ by ring, latLevel_add, latLevel_nat_mul, latLevel_tau hi, latLevel_add,
        latLevel_line hi, latLevel_nat]; ring
    simp only
    rw [show c + j + s * (τ - 1) + ((n + 1 : ℕ) : ℂ) * τ = c + j + s * (τ - 1) + n * τ + τ by push_cast; ring,
      integrand_add_tau hi (fun i => by rw [hl]; have := h.left i; positivity)
        (fun i hc => by
          obtain ⟨k, hk⟩ := latLevel_cone_int hi hc
          rw [latLevel_sub, latLevel_one, hl] at hk
          exact h.off i (k + 1 - j - n) (by push_cast; linarith))
        (fun i hc => by
          refine e_ne_one_of_latLevel (τ := τ) (fun k hk => ?_) hc
          rw [hl] at hk
          exact h.off i (k - j - n) (by push_cast; linarith))]
    simp only [← e_nat_mul, ← e_add]
    congr 3; ext i; rw [show c + j + s * (τ - 1) + n * τ + A i = c + j + s * (τ - 1) + A i + n * τ by ring,
      show c + j + s * (τ - 1) + n * τ + B i = c + j + s * (τ - 1) + B i + n * τ by ring]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
