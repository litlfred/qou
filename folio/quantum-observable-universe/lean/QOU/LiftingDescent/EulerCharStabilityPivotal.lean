/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Preadditive.Biproducts
import MathlibExt.NegligibleMorphisms

/-!
# Trace additivity along the jet tower, in a pivotal category

Item 1 of `prop:euler-char-stability`: the pivotal trace of the identity is additive along
splittings `A (n+1) ≅ A n ⊕ C n`. The proof uses only that the pivotal trace is additive
(`MathlibExt.qTrRight_add`) and cyclic (`MathlibExt.qTrRight_comp_comm`).

## References
- [egno2015] §4.7, traces and dimensions in pivotal categories
- [leitner2026] lifting-and-descent/euler-char-stability
-/

set_option autoImplicit false

universe v u

namespace QOU.LiftingDescent

open CategoryTheory MonoidalCategory MathlibExt

variable {𝒞 : Type u} [Category.{v} 𝒞] [MonoidalCategory 𝒞] [RightRigidCategory 𝒞]
  [MathlibExt.PivotalCategory 𝒞] [Preadditive 𝒞] [MonoidalPreadditive 𝒞]

/-- **`prop:euler-char-stability`, item 1.** In a pivotal category with additive tensor product, if
`A (n+1)` splits as `A n ⊕ C n` then `tr(id_{A (n+1)}) = tr(id_{A n}) + tr(id_{C n})`. If every
`tr(id_{C n})` vanishes, then `tr(id_{A n}) = tr(id_{A 0})` for all `n`. -/
-- Ref: [egno2015] §4.7
-- Ref: [leitner2026] lifting-and-descent/euler-char-stability
theorem trace_id_tower_pivotal (A C : ℕ → 𝒞) (b : ∀ n, Limits.BinaryBicone (A n) (C n))
    (hb : ∀ n, (b n).IsBilimit) (e : ∀ n, A (n + 1) ≅ (b n).pt) :
    (∀ n, qTrRight (𝟙 (A (n + 1))) = qTrRight (𝟙 (A n)) + qTrRight (𝟙 (C n))) ∧
    ((∀ n, qTrRight (𝟙 (C n)) = 0) → ∀ n, qTrRight (𝟙 (A n)) = qTrRight (𝟙 (A 0))) := by
  have step : ∀ n, qTrRight (𝟙 (A (n + 1))) = qTrRight (𝟙 (A n)) + qTrRight (𝟙 (C n)) := by
    intro n
    have htot : (b n).fst ≫ (b n).inl + (b n).snd ≫ (b n).inr = 𝟙 (b n).pt :=
      Limits.IsBilimit.binary_total (hb n)
    rw [← (e n).hom_inv_id, qTrRight_comp_comm, (e n).inv_hom_id, ← htot, qTrRight_add,
      qTrRight_comp_comm, qTrRight_comp_comm (b n).snd, (b n).inl_fst, (b n).inr_snd]
  refine ⟨step, fun h0 n => ?_⟩
  induction n with
  | zero => rfl
  | succ k ih => rw [step k, h0 k, add_zero, ih]

end QOU.LiftingDescent
