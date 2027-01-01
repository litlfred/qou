import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.StarConvexRegion
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 12 of 13: `mem_region_of_reSorted`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_region_of_reSorted
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

lemma mem_region_of_reSorted {z : Fin (m + 1) → ℂ} {σ : Equiv.Perm (Fin (m + 1))}
    (h : ReSorted z σ) (j : Fin m) :
    z ∈ region σ j ∧ z ∈ region (σ * Equiv.swap j.castSucc j.succ) j := by
  have hne : j.castSucc ≠ j.succ := (Fin.castSucc_lt_succ (i := j)).ne
  have hlt : (z (σ j.castSucc)).re < (z (σ j.succ)).re := h (Fin.castSucc_lt_succ (i := j))
  refine ⟨⟨fun k l hkl _ => h hkl, fun hs => ?_⟩, ⟨fun k l hkl hns => ?_, fun hs => ?_⟩⟩
  · have := hs.1; rw [sub_re] at this; linarith
  · simp only [Equiv.Perm.coe_mul, Function.comp_apply]
    exact h (swap_lt_swap j hkl hns)
  · have := hs.1
    simp only [Equiv.Perm.coe_mul, Function.comp_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right, sub_re] at this
    linarith


end KZHolonomy
