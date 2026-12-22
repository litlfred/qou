import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 2 of 13: `isOpen_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpen_region
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma isOpen_region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) : IsOpen (region τ j) := by
  refine IsOpen.inter ?_ ((isClosed_slit.preimage (by fun_prop)).isOpen_compl)
  have : {z : Fin (m + 1) → ℂ | ∀ k l : Fin (m + 1), k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
      (z (τ k)).re < (z (τ l)).re} =
      ⋂ k : Fin (m + 1), ⋂ l : Fin (m + 1), {z | k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
        (z (τ k)).re < (z (τ l)).re} := by ext; simp
  rw [show (fun z : Fin (m + 1) → ℂ => ∀ k l : Fin (m + 1), k < l →
      ¬ (k = j.castSucc ∧ l = j.succ) → (z (τ k)).re < (z (τ l)).re) =
      {z : Fin (m + 1) → ℂ | ∀ k l : Fin (m + 1), k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
      (z (τ k)).re < (z (τ l)).re} from rfl, this]
  refine isOpen_iInter_of_finite fun k => isOpen_iInter_of_finite fun l => ?_
  by_cases h : k < l ∧ ¬ (k = j.castSucc ∧ l = j.succ)
  · have e : {z : Fin (m + 1) → ℂ | k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
        (z (τ k)).re < (z (τ l)).re} = {z | (z (τ k)).re < (z (τ l)).re} := by
      ext z; simp only [mem_setOf_eq]; exact ⟨fun hz => hz h.1 h.2, fun hz _ _ => hz⟩
    rw [e]; exact isOpen_lt (by fun_prop) (by fun_prop)
  · have e : {z : Fin (m + 1) → ℂ | k < l → ¬ (k = j.castSucc ∧ l = j.succ) →
        (z (τ k)).re < (z (τ l)).re} = univ := by
      ext z; simp only [mem_setOf_eq, mem_univ, iff_true]
      intro h1 h2; exact absurd ⟨h1, h2⟩ h
    rw [e]; exact isOpen_univ


end KZHolonomy
