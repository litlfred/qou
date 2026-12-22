import QOU.Transcendental.MathlibExt.MahlerJensen.RootMultisetNormProd
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 5 of 12: `_root_.Multiset.norm_esymm_le`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 _root_.Multiset.norm_esymm_le
-/


open Real Finset

namespace Polynomial


/-- The `j`-th elementary symmetric function of a multiset of complex numbers is bounded by
`C(card, j)` times `∏ max(1, ‖a‖)`.

Two slacknesses, both deliberate.  A subset product `∏_{a ∈ t} ‖a‖` is bounded by
`∏_{a ∈ t} max(1,‖a‖)` termwise, and then that is extended from `t` to all of `s` — legal
precisely because every extra factor is `≥ 1`, so enlarging the index set only increases the
product.  With every summand bounded by the same `∏_{a ∈ s} max(1,‖a‖)`, the sum over
`powersetCard j s` costs a factor `card (powersetCard j s) = C(card s, j)`. -/
theorem _root_.Multiset.norm_esymm_le (s : Multiset ℂ) (j : ℕ) :
    ‖s.esymm j‖ ≤ ((Multiset.card s).choose j : ℝ)
      * (s.map (fun a => max 1 ‖a‖)).prod := by
  set f : ℂ → ℝ := fun a => max 1 ‖a‖ with hf
  set P := (s.map f).prod with hPdef
  have hf1 : ∀ a : ℂ, (1 : ℝ) ≤ f a := fun a => le_max_left _ _
  have hsub : ∀ t ∈ s.powersetCard j, ‖t.prod‖ ≤ P := by
    intro t ht
    obtain ⟨hts, -⟩ := Multiset.mem_powersetCard.mp ht
    obtain ⟨u, hsu⟩ := Multiset.le_iff_exists_add.mp hts
    have h1 : ‖t.prod‖ ≤ (t.map f).prod := by
      rw [Multiset.norm_prod]
      exact Multiset.prod_map_le_prod_map₀ _ _ (fun i _ => norm_nonneg i)
        (fun i _ => le_max_right _ _)
    have hnn : (0 : ℝ) ≤ (t.map f).prod :=
      Multiset.prod_nonneg (fun x hx => by
        obtain ⟨a, -, rfl⟩ := Multiset.mem_map.mp hx
        exact le_trans zero_le_one (hf1 a))
    have hone : (1 : ℝ) ≤ (u.map f).prod :=
      Multiset.one_le_prod (fun x hx => by
        obtain ⟨a, -, rfl⟩ := Multiset.mem_map.mp hx
        exact hf1 a)
    refine le_trans h1 ?_
    calc (t.map f).prod ≤ (t.map f).prod * (u.map f).prod :=
          le_mul_of_one_le_right hnn hone
      _ = ((t + u).map f).prod := by rw [Multiset.map_add, Multiset.prod_add]
      _ = P := by rw [← hsu]
  rw [Multiset.esymm]
  refine le_trans (norm_multiset_sum_le _) ?_
  rw [Multiset.map_map]
  refine le_trans (Multiset.sum_le_card_nsmul _ P ?_) ?_
  · intro x hx
    obtain ⟨t, ht, rfl⟩ := Multiset.mem_map.mp hx
    exact hsub t ht
  · rw [Multiset.card_map, Multiset.card_powersetCard, nsmul_eq_mul]


end Polynomial
