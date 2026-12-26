/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Defs
import QOU.Transcendental.TaylorWoodward.QuantumFactorialPos

set_option autoImplicit false

/-!
# The value of a `6j` symbol with a single term
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ

/-- `± 1 / √([x + 1] [y + 1])` -/
theorem sixJ_of_singleTerm {t : ℝ} (ht : 0 < t) {n : Fin 4 → Fin 4 → ℕ} {x y T : ℕ}
    (h : SingleTerm (Real.exp t + (Real.exp t)⁻¹) n x y T) :
    sixJ (Real.exp t) n = (-1) ^ T /
      √(qInt (Real.exp t + (Real.exp t)⁻¹) (x + 1) * qInt (Real.exp t + (Real.exp t)⁻¹) (y + 1)) := by
  unfold sixJ
  generalize hδ : Real.exp t + (Real.exp t)⁻¹ = δ at *
  have p : ∀ n, 0 < qFact δ n := fun n => hδ ▸ (qInt_qFact_pos ht n).2
  have i : ∀ n, 0 < qInt δ (n + 1) := fun n => hδ ▸ (qInt_qFact_pos ht n).1
  obtain ⟨D, h1, h2, a, b, c, h3⟩ := h.num
  have pD : 0 < D := h3 ▸ mul_pos (mul_pos (p _) (p _)) (p _)
  have h4 : qFact δ x * qFact δ y * D ^ 2 / (qFact δ (x + 1) * qFact δ (y + 1) * qFact δ (T + 1) ^ 2) =
      (qInt δ (x + 1) * qInt δ (y + 1))⁻¹ * (D / qFact δ (T + 1)) ^ 2 := by
    have := (p x).ne'; have := (p y).ne'; have := (p (T + 1)).ne'
    have := (i x).ne'; have := (i y).ne'
    rw [qFact_succ δ x, qFact_succ δ y]
    field_simp
  rw [h1, h.den, h4, Real.sqrt_mul (inv_nonneg.2 (mul_pos (i _) (i _)).le),
    Real.sqrt_sq (div_pos pD (p _)).le, Real.sqrt_inv, mul_assoc, div_mul_eq_mul_div, mul_comm D, h2,
    mul_div_assoc, div_self (p _).ne', mul_one, mul_comm, div_eq_mul_inv]

end QOU.TaylorWoodward
