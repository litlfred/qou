import QOU.Transcendental.InformationTheory.BraidDensity.Placement.EncodeApplyPrime

/-!
# sum restr add

The parts on the contexts and the part outside them add up to the whole vector.

One step of `Placement.lean`.

Archimedean step: T3 `sum_restr_add`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

/-- The parts on the contexts and the part outside them add up to the whole vector. -/
theorem sum_restr_add [DecidableEq ι] {Φ : Y → κ → ι} (hΦ : Function.Injective fun p : Y × κ => Φ p.1 p.2)
    (w : EuclideanSpace ℂ ι) : ∃ s : Finset ι, (∀ i, i ∈ s ↔ ∀ y u, Φ y u ≠ i) ∧
      ∑ y, ‖restr (Φ y) w‖ ^ 2 + ∑ i ∈ s, ‖w i‖ ^ 2 = ‖w‖ ^ 2 := by
  refine ⟨(univ.map ⟨fun p : Y × κ => Φ p.1 p.2, hΦ⟩)ᶜ, fun i => ?_, ?_⟩
  · simp only [mem_compl, mem_map, Function.Embedding.coeFn_mk, mem_univ, true_and, Prod.exists, not_exists]
  · rw [EuclideanSpace.norm_sq_eq w, ← sum_add_sum_compl (univ.map ⟨fun p : Y × κ => Φ p.1 p.2, hΦ⟩),
      sum_map, Fintype.sum_prod_type]
    congr 1
    exact sum_congr rfl fun y _ => EuclideanSpace.norm_sq_eq _

end QOU.InformationTheory
