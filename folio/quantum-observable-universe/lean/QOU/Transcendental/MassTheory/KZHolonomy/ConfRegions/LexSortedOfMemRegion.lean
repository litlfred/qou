import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.MemRegionOfReSorted
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 13 of 13: `lexSorted_of_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lexSorted_of_mem_region
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

/-- A configuration in `region τ j` is sorted lexicographically by `τ` or by `τ s_j`. -/
theorem lexSorted_of_mem_region {τ : Equiv.Perm (Fin (m + 1))} {j : Fin m}
    {z : Fin (m + 1) → ℂ} (hz : z ∈ region τ j) :
    ((z (τ j.castSucc)).re ≤ (z (τ j.succ)).re ∧ LexSorted z τ) ∨
      ((z (τ j.succ)).re < (z (τ j.castSucc)).re ∧
        LexSorted z (τ * Equiv.swap j.castSucc j.succ)) := by
  obtain ⟨hlt, hsl⟩ := hz
  rcases le_or_gt (z (τ j.castSucc)).re (z (τ j.succ)).re with hle | hgt
  · refine Or.inl ⟨hle, fun k l hkl => ?_⟩
    simp only [Function.comp_apply]
    rw [lexKey_lt_iff]
    by_cases hs : k = j.castSucc ∧ l = j.succ
    · obtain ⟨rfl, rfl⟩ := hs
      rcases lt_or_eq_of_le hle with h | h
      · exact Or.inl h
      · refine Or.inr ⟨h, ?_⟩
        by_contra hc; push_neg at hc
        exact hsl ⟨by rw [sub_re, h, sub_self], by rw [sub_im]; linarith⟩
    · exact Or.inl (hlt k l hkl hs)
  · refine Or.inr ⟨hgt, fun k l hkl => ?_⟩
    simp only [Function.comp_apply, Equiv.Perm.coe_mul]
    rw [lexKey_lt_iff]
    by_cases hs : k = j.castSucc ∧ l = j.succ
    · obtain ⟨rfl, rfl⟩ := hs
      simp only [Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact Or.inl hgt
    · exact Or.inl (hlt _ _ (swap_lt_swap j hkl hs) (by
        rintro ⟨h1, h2⟩
        have e1 : k = j.succ := by
          have := congrArg (Equiv.swap j.castSucc j.succ) h1
          simpa using this
        have e2 : l = j.castSucc := by
          have := congrArg (Equiv.swap j.castSucc j.succ) h2
          simpa using this
        rw [e1, e2] at hkl
        exact absurd hkl (not_lt.2 (Fin.castSucc_lt_succ (i := j)).le)))


end KZHolonomy
