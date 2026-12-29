import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.NegEArcNotMemSlit
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge.KzGaugeOfBraidConj
import QOU.Transcendental.MathlibExt.PathLebesgue
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Prod.Lex
import QOU.Core.KZConfRegionsOrder

/-!
# `ConfRegions`, step 7 of 13: `genPath_comp_mem_region`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 genPath_comp_mem_region
-/

set_option autoImplicit false

namespace KZHolonomy

open Set Complex
variable {m : ℕ}

/-- The half-turn `γ_j ∘ τ⁻¹` stays in `region τ j`. -/
theorem genPath_comp_mem_region (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : genPath j t ∘ ⇑τ⁻¹ ∈ region τ j := by
  refine ⟨fun k l hkl hns => ?_, ?_⟩
  · simp only [Function.comp_apply, Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
    exact genPath_re_lt j t hkl hns
  · simp only [Function.comp_apply, Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
    rw [genPath_diff]; exact neg_eArc_not_mem_slit ht

/-- The centre of `region τ j`: the midpoint of the half-turn. -/
noncomputable def regionCentre (τ : Equiv.Perm (Fin (m + 1))) (j : Fin m) :
    Fin (m + 1) → ℂ := genPath j (1 / 2) ∘ ⇑τ⁻¹


end KZHolonomy
