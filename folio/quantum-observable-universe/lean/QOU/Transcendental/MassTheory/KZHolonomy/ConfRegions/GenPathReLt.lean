import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.RegionSubsetConf
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 4 of 13: `genPath_re_lt`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 genPath_re_lt
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma genPath_re_lt (j : Fin m) (t : ℝ) {k l : Fin (m + 1)} (hkl : k < l)
    (hns : ¬ (k = j.castSucc ∧ l = j.succ)) : (genPath j t k).re < (genPath j t l).re := by
  have hcs : ((j.castSucc : Fin (m + 1)) : ℕ) = j := rfl
  have hsu : ((j.succ : Fin (m + 1)) : ℕ) = j + 1 := rfl
  have hkl' : (k : ℕ) < l := hkl
  by_cases hkm : k = j.castSucc ∨ k = j.succ <;> by_cases hlm : l = j.castSucc ∨ l = j.succ
  · exfalso
    rcases hkm with rfl | rfl <;> rcases hlm with rfl | rfl
    · exact lt_irrefl _ hkl
    · exact hns ⟨rfl, rfl⟩
    · rw [hcs, hsu] at hkl'; omega
    · exact lt_irrefl _ hkl
  · push_neg at hlm
    rw [genPath_re_fixed j t l hlm.1 hlm.2]
    obtain ⟨-, hu⟩ := genPath_re_mem j t k hkm
    have hl1 : (l : ℕ) ≠ j := fun h => hlm.1 (Fin.ext (h.trans hcs.symm))
    have hl2 : (l : ℕ) ≠ j + 1 := fun h => hlm.2 (Fin.ext (h.trans hsu.symm))
    have hk : (k : ℕ) = j ∨ (k : ℕ) = j + 1 := by
      rcases hkm with rfl | rfl
      · left; rfl
      · right; rfl
    have : (j : ℕ) + 2 ≤ (l : ℕ) := by omega
    have : ((j : ℕ) : ℝ) + 2 ≤ ((l : ℕ) : ℝ) := by exact_mod_cast this
    linarith
  · push_neg at hkm
    rw [genPath_re_fixed j t k hkm.1 hkm.2]
    obtain ⟨hl, -⟩ := genPath_re_mem j t l hlm
    have hk1 : (k : ℕ) ≠ j := fun h => hkm.1 (Fin.ext (h.trans hcs.symm))
    have hk2 : (k : ℕ) ≠ j + 1 := fun h => hkm.2 (Fin.ext (h.trans hsu.symm))
    have hl' : (l : ℕ) = j ∨ (l : ℕ) = j + 1 := by
      rcases hlm with rfl | rfl
      · left; rfl
      · right; rfl
    have : (k : ℕ) + 1 ≤ (j : ℕ) := by omega
    have : ((k : ℕ) : ℝ) + 1 ≤ ((j : ℕ) : ℝ) := by exact_mod_cast this
    linarith
  · push_neg at hkm hlm
    rw [genPath_re_fixed j t k hkm.1 hkm.2, genPath_re_fixed j t l hlm.1 hlm.2]
    exact_mod_cast hkl'


end KZHolonomy
