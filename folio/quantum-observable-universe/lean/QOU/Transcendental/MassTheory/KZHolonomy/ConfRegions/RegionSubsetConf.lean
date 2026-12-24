import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.IsOpenRegion
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 3 of 13: `region_subset_conf`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 region_subset_conf
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma region_subset_conf (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    region τ j ⊆ confSet (m + 1) := by
  rintro z ⟨hlt, hsl⟩ a b hab
  by_contra hne
  have key : ∀ k l : Fin (m + 1), k < l → z (τ k) = z (τ l) → False := by
    intro k l hkl he
    by_cases hs : k = j.castSucc ∧ l = j.succ
    · obtain ⟨rfl, rfl⟩ := hs
      exact hsl (by rw [he, sub_self]; exact zero_mem_slit)
    · exact (hlt k l hkl hs).ne (by rw [he])
  have ha : a = τ (τ⁻¹ a) := by simp
  have hb : b = τ (τ⁻¹ b) := by simp
  rcases lt_trichotomy (τ⁻¹ a) (τ⁻¹ b) with h | h | h
  · exact key _ _ h (by rw [← ha, ← hb]; exact hab)
  · exact hne (by rw [ha, hb, h])
  · exact key _ _ h (by rw [← ha, ← hb]; exact hab.symm)

/-! ### The half-turn lies in its region -/



end KZHolonomy
