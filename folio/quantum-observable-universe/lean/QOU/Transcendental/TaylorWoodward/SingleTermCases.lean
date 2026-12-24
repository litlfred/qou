/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SixJSingleTerm
import QOU.Transcendental.TaylorWoodward.OneColourLimit

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6: the cases (d), (e), (f), (g)

In these cases the `6j` symbol is a single term, so the limits are those of `1 / √([x + 1] [y + 1])`.

The printed case (f) also covers two opposite edges of length zero, where the formula is false: the symbol is
of order `r⁻¹` there, not `r^(-1/2)`. That configuration is part of `CaseD`.

Archimedean step: T2 single_term_cases   asymptotics of single-term `6j` symbols

Cited result: arxiv-math-0305113v3#theorem:9.0.6 (part; missing: (b) flat tetrahedra; (a) is in `OscillatingCase`)
-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6
-/

namespace QOU.TaylorWoodward

open Filter Topology MathlibExt.QuantumSixJ

/-- (d): the edge `ab` has length zero, and `a` differs from `c` and `d` -/
def CaseD (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  ∀ a b c d : Fin 4, [a, b, c, d].Nodup → n a b = 0 → n a c ≠ 0 → n a d ≠ 0 →
    Tendsto (fun k => (-1) ^ (k * ((n b c + n c d + n b d) / 2)) * symbolAt r n k * level r k) atTop
      (𝓝 (Real.pi / √(Real.sinh (edge r n a c) * Real.sinh (edge r n b d))))

/-- (e): four different points `a, b, c, d` on a line, in this order -/
def CaseE (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  ∀ a b c d : Fin 4, [a, b, c, d].Nodup → n a b ≠ 0 → n b c ≠ 0 → n c d ≠ 0 →
    n a c = n a b + n b c → n b d = n b c + n c d → n a d = n a b + n b c + n c d →
    Tendsto (fun k => (-1) ^ (k * n a d) * symbolAt r n k * level r k) atTop
      (𝓝 (Real.pi / √(Real.sinh (edge r n a c) * Real.sinh (edge r n b d))))

/-- (f): `a` differs from the other three vertices, which coincide -/
def CaseF (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  ∀ a b c d : Fin 4, [a, b, c, d].Nodup → n b c = 0 → n c d = 0 → n a d ≠ 0 →
    Tendsto (fun k => (-1) ^ (k * n a d) * symbolAt r n k * √(level r k)) atTop
      (𝓝 (√Real.pi / √(Real.sinh (edge r n a d))))

/-- (g): all spins are zero -/
def CaseG (r : ℝ) (n : Fin 4 → Fin 4 → ℕ) : Prop :=
  (∀ a b, n a b = 0) → ∀ k, symbolAt r n k = 1

/-- **Taylor and Woodward, Theorem 9.0.6, (d), (e), (f), (g)**, with (f) corrected. -/
theorem single_term_cases {r : ℝ} (hr : 2 < r) {n : Fin 4 → Fin 4 → ℕ} (h : Labels n) :
    CaseD r n ∧ CaseE r n ∧ CaseF r n ∧ CaseG r n := by
  have pos : ∀ k, 0 < Real.pi / level r k := fun k => div_pos Real.pi_pos (MathlibExt.level_pos hr k)
  have sgn : ∀ (N : ℕ) (x : ℝ), (-1 : ℝ) ^ N * ((-1) ^ N / x) = 1 / x := fun N x => by
    rw [← mul_div_assoc, ← mul_pow]; norm_num
  refine ⟨fun a b c d hn h0 hc hd => ?_, fun a b c d hn h1 h2 h3 e1 e2 e3 => ?_,
    fun a b c d hn h1 h2 h3 => ?_, fun h0 k => ?_⟩
  · have e1 := h.eq_of_zero h0 c
    have e2 := h.eq_of_zero h0 d
    unfold edge
    rw [e1, e2]
    refine (tendsto_two hr hc hd).congr fun k => ?_
    have hz := sixJ_of_singleTerm (pos k) (singleTerm_of_zero _ (h.scale k) hn (by simp only [h0, mul_zero]))
    unfold symbolAt
    rw [hz, ← mul_add, ← mul_add, half_mul (h.even a c d), sgn, one_div_mul_eq_div]
  · refine (tendsto_two hr (x := n a c) (y := n b d) (by omega) (by omega)).congr fun k => ?_
    have hz := sixJ_of_singleTerm (pos k) (singleTerm_of_line _ (h.scale k).symm hn
      (by simp only [e1, mul_add]) (by simp only [e2, mul_add]) (by simp only [e3, mul_add]))
    unfold symbolAt
    rw [hz, sgn, one_div_mul_eq_div]
  · have e1 := h.eq_of_zero h1 d
    have e2 := h.eq_of_zero h2 a
    have e3 := h.symm a d
    have e4 := h.eq_of_zero h1 a
    have hn' : [b, c, a, d].Nodup := by
      simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, not_or, or_false] at hn ⊢
      tauto
    refine (tendsto_one hr h3).congr fun k => ?_
    have hz := sixJ_of_singleTerm (pos k) (singleTerm_of_zero _ (h.scale k) hn' (by simp only [h1, mul_zero]))
    unfold symbolAt
    rw [hz]
    simp only [show n b d = 0 by omega, show n b a = n a d by omega, mul_zero, zero_add, add_zero, qInt_one,
      mul_one]
    rw [show (k * n a d + k * n a d) / 2 = k * n a d by omega, sgn, one_div_mul_eq_div]
  · have hz := sixJ_of_singleTerm (pos k) (singleTerm_of_zero _ (h.scale k) (a := 0) (b := 1) (c := 2)
      (d := 3) (by decide) (by simp only [h0, mul_zero]))
    unfold symbolAt
    rw [hz]
    simp [h0]

end QOU.TaylorWoodward
