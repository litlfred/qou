import QOU.Core.FoldedProduct
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: a folded product can be turned over

* `exists_turnOver`: exchanging the bottom and the top of a folded product gives a homeomorphic space.

Archimedean step: T3 `exists_turnOver`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

/-- **A folded product can be turned over.** -/
theorem exists_turnOver {Z : Type*} [TopologicalSpace Z] {h : Z → ℝ} (ch : Continuous h)
    (r₀ r₁ : Z → Z → Prop) :
    ∃ e : Folded h r₀ r₁ ≃ Folded h r₁ r₀, Continuous e ∧ Continuous e.symm := by
  let f : Under h → Under h := fun x =>
    ⟨(x.1.1, h x.1.1 - x.1.2), sub_nonneg.2 x.2.2, sub_le_self _ x.2.1⟩
  have cz : Continuous fun x : Under h => x.1.1 := continuous_fst.comp continuous_subtype_val
  have ct : Continuous fun x : Under h => x.1.2 := continuous_snd.comp continuous_subtype_val
  have cf : Continuous f := (cz.prodMk ((ch.comp cz).sub ct)).subtype_mk _
  have ff : ∀ x, f (f x) = x := fun x => Subtype.ext (Prod.ext rfl (sub_sub_cancel _ _))
  have hf : ∀ r₀ r₁ x y, FoldRel h r₀ r₁ x y → FoldRel h r₁ r₀ (f x) (f y) := by
    rintro r₀ r₁ x y (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · exact .inr ⟨e, by change h _ - x.1.2 = _; rw [e1, sub_zero], by
        change h _ - y.1.2 = _; rw [e2, sub_zero]⟩
    · exact .inl ⟨e, by change h _ - x.1.2 = _; rw [e1, sub_self], by
        change h _ - y.1.2 = _; rw [e2, sub_self]⟩
  refine ⟨⟨Quot.map f (hf r₀ r₁), Quot.map f (hf r₁ r₀), ?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨x⟩; exact congrArg _ (ff x)
  · rintro ⟨x⟩; exact congrArg _ (ff x)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cf)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cf)

end QOU.Core.SimplexGluing
