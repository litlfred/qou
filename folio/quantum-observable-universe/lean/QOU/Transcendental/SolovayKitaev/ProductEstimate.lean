import Mathlib.Analysis.CStarAlgebra.Basic
import Mathlib.Algebra.Star.Unitary
import Mathlib.Algebra.Group.Commutator
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# The product of unitaries near the identity

Induction on the number of factors: `a b - 1 = (a - 1) + (b - 1) + (a - 1) (b - 1)`, and the last
term is of second order.

Archimedean step: T3 `norm_prod_unitary_sub_le`
-/

namespace QOU.InformationTheory

/-- A product of unitaries near the identity is `1` plus the sum of their first-order parts, up to an
explicit error of second order in their distances from the identity. -/
theorem norm_prod_unitary_sub_le {𝓡 : Type*} [NormedRing 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
    [Nontrivial 𝓡] {e g : ℝ} (hg0 : 0 ≤ g) (m : ℕ) (C : Fin m → unitary 𝓡) (y : Fin m → 𝓡)
    (hC : ∀ i, ‖(C i : 𝓡) - 1 - y i‖ ≤ e) (hC' : ∀ i, ‖(C i : 𝓡) - 1‖ ≤ g) :
    ‖((List.ofFn C).prod : 𝓡) - 1 - ∑ i, y i‖ ≤ m * e + m ^ 2 * g ^ 2 ∧
      ‖((List.ofFn C).prod : 𝓡) - 1‖ ≤ m * g := by
  induction m with
  | zero => simp
  | succ m ih =>
    obtain ⟨i1, i2⟩ := ih (fun i => C i.succ) (fun i => y i.succ) (fun i => hC _) (fun i => hC' _)
    rw [List.ofFn_succ, List.prod_cons, Fin.sum_univ_succ]
    set Pr : unitary 𝓡 := (List.ofFn fun i => C i.succ).prod
    push_cast
    constructor
    · have e1 : (C 0 : 𝓡) * (Pr : 𝓡) - 1 - (y 0 + ∑ i : Fin m, y i.succ) =
          ((C 0 : 𝓡) - 1 - y 0) + ((Pr : 𝓡) - 1 - ∑ i : Fin m, y i.succ) +
            ((C 0 : 𝓡) - 1) * ((Pr : 𝓡) - 1) := by noncomm_ring
      rw [e1]
      calc _ ≤ e + (m * e + m ^ 2 * g ^ 2) + g * (m * g) := by
            refine (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans
              (add_le_add (hC 0) i1)) ((norm_mul_le _ _).trans ?_))
            have := hC' 0; gcongr
        _ ≤ _ := by nlinarith [mul_nonneg (by positivity : (0 : ℝ) ≤ m + 1) (sq_nonneg g)]
    · have e1 : (C 0 : 𝓡) * (Pr : 𝓡) - 1 = (C 0 : 𝓡) * ((Pr : 𝓡) - 1) + ((C 0 : 𝓡) - 1) := by
        noncomm_ring
      rw [e1]
      calc _ ≤ 1 * (m * g) + g := by
            refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_) (hC' 0))
            rw [CStarRing.norm_coe_unitary]; gcongr
        _ = _ := by ring

end QOU.InformationTheory
