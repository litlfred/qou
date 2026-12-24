/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.Continuation
import QOU.Transcendental.MathlibExt.FaddeevContour.StateIntegralRelations

/-!
# The recursion holds where the state integral converges

Archimedean step: T3 `stateIntegral_rec`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

attribute [local irreducible] extension

open QCalculus.ContiguityDescent

variable {ι : Type*} [Fintype ι]

/-- The state integral at `(z, N, j)`; the phase plays no role. -/
noncomputable def start (b : ℂ) (A B : ι → ℂ) (x : ℂ × ℕ × ℕ) : ℂ := stateIntegral b x.1 (raise b A x.2.1) B

/-- The left poles avoid the right poles after `N` raisings. -/
def Apart (b : ℂ) (A B : ι → ℂ) (N : ℕ) : Prop := ∀ i j, ¬ Pole b (b + b⁻¹ - (raise b A N i - B j))

/-- The recursion is legitimate at `x`. -/
def Regular (b : ℂ) (A B : ι → ℂ) (x : ℂ × ℕ × ℕ) : Prop :=
  denominator b A B x ≠ 0 ∧ Apart b A B x.2.1 ∧ Apart b A B (x.2.1 + 1)

omit [Fintype ι] in
theorem Apart.disjoint {b : ℂ} {A B : ι → ℂ} {N : ℕ} (h : Apart b A B N) :
    ∀ w ∈ leftPoles b B, w ∉ rightPoles b (raise b A N) := by
  rintro w ⟨j, m, n, h1⟩ ⟨i, m', n', h2⟩
  exact h i j ⟨m + m', n + n', by push_cast; linear_combination h1 + h2⟩

theorem sum_raise (b : ℂ) (A : ι → ℂ) (N : ℕ) : ∑ i, raise b A N i = ∑ i, A i + Fintype.card ι * N * b⁻¹ := by
  simp only [raise, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring

theorem linProd_degree_lt (a : ι → ℂ) : (linProd a).degree < ((Fintype.card ι + 1 : ℕ) : WithBot ℕ) :=
  (linProd_degree_le a).trans_lt (by exact_mod_cast Nat.lt_succ_self _)

/-- **The recursion on the base.** -/
theorem stateIntegral_rec {b : ℂ} (hb : 0 < b.re) {A B : ι → ℂ} (x : ℂ × ℕ × ℕ) (hR : Regular b A B x)
    (hx : x ∈ base b (∑ j, B j - ∑ i, A i) (Fintype.card ι)) :
    start b A B x = ∑ l, numerator b A B l x / denominator b A B x * start b A B (next b (Fintype.card ι) l x) := by
  have hc := inv_re_pos hb
  obtain ⟨z, N, j⟩ := x
  obtain ⟨h1, h2⟩ := hx
  obtain ⟨hden, hN, hN'⟩ := hR
  have er : ((Fintype.card ι * N * b⁻¹ : ℂ)).re = Fintype.card ι * N * b⁻¹.re := by
    rw [show (Fintype.card ι * N * b⁻¹ : ℂ) = ((Fintype.card ι * N : ℝ) : ℂ) * b⁻¹ by push_cast; ring, re_ofReal_mul]
  simp only at h1 h2 hden hN hN'
  simp only [div_mul_eq_mul_div, ← Finset.sum_div]
  rw [eq_div_iff hden, mul_comm]
  rw [sub_re] at h2
  by_cases hj : j = 0
  · subst hj
    simp only [if_true] at h2
    have hA : (fun i => (raise b A N i - b⁻¹) + b⁻¹) = raise b A N := by funext i; ring
    have key := stateIntegral_relations hb h1 (A := fun i => raise b A N i - b⁻¹) (B := B) (by
      rw [Finset.sum_sub_distrib, sum_raise, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      have : ((Fintype.card ι : ℂ) * b⁻¹).re = Fintype.card ι * b⁻¹.re := by simp
      simp only [sub_re, add_re, er, this] at h2 ⊢
      linarith) (by rw [hA]; exact hN.disjoint)
    simp only [hA, mul_assoc, ← Finset.mul_sum] at key
    rw [← functional_eq_sum (fun l : ℕ => stateIntegral b (z - l * b⁻¹) (raise b A N) B) _ (linProd_degree_lt _),
      ← functional_eq_sum (fun l : ℕ => stateIntegral b (z - l * b⁻¹) (raise b A N) B) _ (linProd_degree_lt _)] at key
    have := shift_relation (linProd_degree_lt _) (linProd_degree_lt _) (linProd_coeff_zero _) (linProd_coeff_zero _)
      key.1.symm key.2.symm
    rw [Finset.sum_range] at this
    simpa only [denominator, numerator, next, start, cycle, if_true, Nat.cast_zero, zero_mul, sub_zero] using this
  · simp only [hj, if_false] at h2
    have hA : (fun i => raise b A N i + b⁻¹) = raise b A (N + 1) := by funext i; simp only [raise]; push_cast; ring
    have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hj
    have key := stateIntegral_relations hb h1 (A := raise b A N) (B := B) (by
      rw [sum_raise]
      simp only [sub_re, add_re, er] at h2 ⊢
      nlinarith) (by rw [hA]; exact hN'.disjoint)
    simp only [hA, mul_assoc, ← Finset.mul_sum] at key
    rw [← functional_eq_sum (fun l : ℕ => stateIntegral b (z - l * b⁻¹) (raise b A (N + 1)) B) _ (linProd_degree_lt _),
      ← functional_eq_sum (fun l : ℕ => stateIntegral b (z - l * b⁻¹) (raise b A (N + 1)) B) _ (linProd_degree_lt _)] at key
    have := raising_relation (linProd_degree_lt _) (linProd_degree_lt _) key.1.symm key.2.symm
    rw [Finset.sum_range] at this
    simpa only [denominator, numerator, next, start, cycle, hj, if_false] using this

end Complex.Faddeev
