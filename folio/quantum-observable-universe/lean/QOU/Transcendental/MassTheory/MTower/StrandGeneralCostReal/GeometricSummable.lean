import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# Products of geometric sequences are summable

**Human statement.** A product of finitely many geometric sequences with ratios in `[0, 1)`, one for each number in a list,
has a finite sum over all lists.

Archimedean step: T2 summable_prod_geometric

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset

theorem summable_prod_geometric : ∀ (n : ℕ) (r : Fin n → ℝ), (∀ i, 0 ≤ r i) → (∀ i, r i < 1) →
    Summable fun l : Fin n → ℕ => ∏ i, r i ^ l i := by
  intro n
  induction n with
  | zero => intro r _ _; exact Summable.of_finite
  | succ n ih =>
    intro r h0 h1
    have a := summable_geometric_of_lt_one (h0 0) (h1 0)
    have b := ih (fun i => r i.succ) (fun i => h0 _) (fun i => h1 _)
    have c := a.mul_of_nonneg b (fun _ => pow_nonneg (h0 0) _)
      (fun _ => prod_nonneg fun i _ => pow_nonneg (h0 _) _)
    refine ((Fin.consEquiv fun _ : Fin (n + 1) => ℕ).summable_iff).1 (c.congr fun p => ?_)
    simp [Fin.consEquiv, Fin.prod_univ_succ]

end QOU.MTower.StrandBindingCost
