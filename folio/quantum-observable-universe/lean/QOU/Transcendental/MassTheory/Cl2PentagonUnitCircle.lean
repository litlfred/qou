import QOU.Transcendental.MassTheory.Cl2PentagonUnitCircle.ClosureIff

/-!
# The five-term relation on the unit circle is the duplication formula

For five angles that close a pentagon, with the first angle `θ`, the alternating sum of the values
of the Clausen function is `2 Cl₂(θ) - 2 Cl₂(π - θ) - Cl₂(2θ)`. So the five-term relation on the
unit circle and the duplication formula of the Clausen function are the same statement.

Archimedean step: T1 pentagonSum_eq

## References
- [zagier1986] the five-term relation of the dilogarithm
- [leitner2026] prop:cl2-pentagon-unit-circle
-/

set_option autoImplicit false

open Complex
open _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky
open QOU.Archimedean.Cl2PentagonFromBlochWigner

namespace QOU.Archimedean.Cl2PentagonUnitCircle

/-- **The pentagon sum is the defect of the duplication formula.** -/
-- Ref: [leitner2026] prop:cl2-pentagon-unit-circle
theorem pentagonSum_eq {c : Fin 5 → ℝ} (hc : SubstantiveFillers.cl2PentagonClosure c) :
    Cl_2 (c 0) - Cl_2 (c 1) + Cl_2 (c 2) - Cl_2 (c 3) + Cl_2 (c 4) =
      2 * Cl_2 (c 0) - 2 * Cl_2 (Real.pi - c 0) - Cl_2 (2 * c 0) := by
  obtain ⟨-, e1, e2, e3, e4⟩ := (closure_iff c).mp hc
  have hval : ∀ a b : ℝ, exp (a * I) = exp (b * I) → Cl_2 a = Cl_2 b := fun a b h => by
    rw [← blochD_exp, ← blochD_exp, h]
  have h1 : Cl_2 (c 1) = -Cl_2 (c 0) := by
    rw [← Cl_2_neg]
    refine hval _ _ (e1.trans ?_)
    rw [← exp_neg]
    push_cast
    ring_nf
  have h2 : Cl_2 (c 2) = -Cl_2 (2 * c 0) := by
    rw [← Cl_2_neg]
    refine hval _ _ (e2.trans ?_)
    rw [← exp_neg, ← exp_nat_mul]
    push_cast
    ring_nf
  have h3 : Cl_2 (c 3) = Cl_2 (Real.pi - c 0) := by
    refine hval _ _ (e3.trans ?_)
    push_cast
    rw [sub_mul, exp_sub, exp_pi_mul_I, div_eq_mul_inv, neg_one_mul]
  have h4 : Cl_2 (c 4) = -Cl_2 (Real.pi - c 0) := by
    rw [← Cl_2_neg]
    refine hval _ _ (e4.trans ?_)
    push_cast
    rw [neg_sub, sub_mul, exp_sub, exp_pi_mul_I, div_neg, div_one]
  rw [h1, h2, h3, h4]
  ring

end QOU.Archimedean.Cl2PentagonUnitCircle
