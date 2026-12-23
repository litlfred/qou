import QOU.Transcendental.MathlibExt.WeilForm.NormMulReflectLe

/-!
# Weil's form converges

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 summable_term
-/

set_option autoImplicit false

namespace WeilForm

open LaplaceTest Complex ComplexConjugate

/-- The sum over the zeros converges absolutely for every test function, so the form is defined on
all of them. -/
theorem summable_term {m : ℂ → ℕ} {B : ℝ} (hB : ∀ ρ, m ρ ≠ 0 → |ρ.re - 1 / 2| ≤ B) {k : ℕ}
    (hm : Summable fun ρ => (m ρ : ℝ) * (1 + ‖ρ - 1 / 2‖ ^ k)⁻¹) {F : ℂ → ℂ} (hF : IsLaplace F) :
    Summable (term m F) := by
  obtain ⟨C, -, hC⟩ := norm_mul_reflect_le hF B k
  refine Summable.of_norm_bounded (hm.mul_right C) fun ρ => ?_
  by_cases h : m ρ = 0
  · simp [term, h]
  · rw [term, norm_mul, norm_mul, norm_conj, Complex.norm_natCast, mul_assoc]
    exact mul_le_mul_of_nonneg_left (hC ρ (hB ρ h)) (Nat.cast_nonneg _)

end WeilForm
