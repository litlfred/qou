import QOU.Transcendental.MathlibExt.SquareLog
import Mathlib.Tactic.LinearCombination

/-!
# A continuous logarithm up to sign along a path

Archimedean step: T3 exists_log_path
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex unitInterval

/-- **A continuous logarithm of `± f` with a given initial value.** -/
theorem exists_log_path {f : I → ℂ} (hf : Continuous f) (h0 : ∀ t, f t ≠ 0) {u₀ : ℂ} (hu : exp (2 * u₀) = f 0 ^ 2) :
    ∃ u : I → ℂ, Continuous u ∧ u 0 = u₀ ∧ ∀ t, exp (2 * u t) = f t ^ 2 := by
  obtain ⟨G, hG, h⟩ := MathlibExt.SquareLog.exists_exp_eq (F := fun p => f p.1) (hf.comp continuous_fst) fun p => h0 p.1
  have hg : ∀ t, exp (2 * G (t, 0)) = f t ^ 2 := fun t => by rw [two_mul, exp_add, h, sq]
  refine ⟨fun t => G (t, 0) + (u₀ - G (0, 0)), by fun_prop, by ring, fun t => ?_⟩
  rw [show 2 * (G (t, 0) + (u₀ - G (0, 0))) = 2 * G (t, 0) + (2 * u₀ - 2 * G (0, 0)) by ring, exp_add, exp_sub, hg, hu, hg,
    div_self (pow_ne_zero 2 (h0 0)), mul_one]

end ExtendedBloch
