import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.MassTheory.TwoBodyInterfaceBond

/-!
# Logarithmic trace-factorisation corollary for two-body interface bonds

Archimedean (`ℝ`) companion to `QOU.MassTheory.TwoBodyInterfaceBond`: if both the
free trace and the composite trace factor as a left function times a right function,
then `E₀ · log(tr_free / tr_atom)` satisfies `AddSeparable`.
-/

namespace QOU.Mass.TwoBodyInterfaceBond

/-- **Factorised positive traces imply additively separable logarithmic binding.** -/
theorem addSeparable_of_traceFactorisation {N : Type*} (E₀ : ℝ) (tL0 tR0 tL tR : N → ℝ)
    (h0L : ∀ a, 0 < tL0 a) (h0R : ∀ b, 0 < tR0 b) (hL : ∀ a, 0 < tL a) (hR : ∀ b, 0 < tR b) :
    AddSeparable (fun a b => E₀ * Real.log ((tL0 a * tR0 b) / (tL a * tR b))) := by
  refine ⟨fun a => E₀ * Real.log (tL0 a / tL a), fun b => E₀ * Real.log (tR0 b / tR b), ?_⟩
  intro a b
  dsimp only
  have e : (tL0 a * tR0 b) / (tL a * tR b) = (tL0 a / tL a) * (tR0 b / tR b) := by
    field_simp [(hL a).ne', (hR b).ne']
  rw [e, Real.log_mul (div_pos (h0L a) (hL a)).ne' (div_pos (h0R b) (hR b)).ne', mul_add]

end QOU.Mass.TwoBodyInterfaceBond
