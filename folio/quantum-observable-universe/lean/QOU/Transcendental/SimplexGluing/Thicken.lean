import QOU.Core.FoldedProduct
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.FieldSimp

/-!
# SimplexGluing: a folded product of positive height has the height one

* `exists_thicken`: if the height `h` is positive everywhere, the product of height `h` with both ends folded is
  homeomorphic to the one of height `1` with the same foldings.

Archimedean step: T3 `exists_thicken`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

/-- **A folded product of positive height has the height one.** -/
theorem exists_thicken {Z : Type*} [TopologicalSpace Z] {h : Z → ℝ} (ch : Continuous h)
    (h0 : ∀ z, 0 < h z) (r₀ r₁ : Z → Z → Prop) :
    ∃ e : Folded h r₀ r₁ ≃ Folded (fun _ => (1 : ℝ)) r₀ r₁, Continuous e ∧ Continuous e.symm := by
  let f : Under h → Under fun _ : Z => (1 : ℝ) := fun x =>
    ⟨(x.1.1, x.1.2 / h x.1.1), div_nonneg x.2.1 (h0 _).le, (div_le_one (h0 _)).2 x.2.2⟩
  let g : (Under fun _ : Z => (1 : ℝ)) → Under h := fun x =>
    ⟨(x.1.1, x.1.2 * h x.1.1), mul_nonneg x.2.1 (h0 _).le, mul_le_of_le_one_left (h0 _).le x.2.2⟩
  have cz : ∀ m : Z → ℝ, Continuous fun x : Under m => x.1.1 := fun m =>
    continuous_fst.comp continuous_subtype_val
  have ct : ∀ m : Z → ℝ, Continuous fun x : Under m => x.1.2 := fun m =>
    continuous_snd.comp continuous_subtype_val
  have cf : Continuous f := ((cz h).prodMk ((ct h).div (ch.comp (cz h)) fun x => (h0 _).ne')).subtype_mk _
  have cg : Continuous g := ((cz _).prodMk ((ct _).mul (ch.comp (cz _)))).subtype_mk _
  have fg : ∀ x, f (g x) = x := fun x => Subtype.ext (Prod.ext rfl (mul_div_cancel_right₀ _ (h0 _).ne'))
  have gf : ∀ x, g (f x) = x := fun x => Subtype.ext (Prod.ext rfl (div_mul_cancel₀ _ (h0 _).ne'))
  have hf : ∀ x y, FoldRel h r₀ r₁ x y → FoldRel (fun _ => 1) r₀ r₁ (f x) (f y) := by
    rintro x y (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · exact .inl ⟨e, by change x.1.2 / _ = 0; rw [e1, zero_div], by change y.1.2 / _ = 0; rw [e2, zero_div]⟩
    · exact .inr ⟨e, by change x.1.2 / _ = 1; rw [e1]; exact div_self (h0 _).ne',
        by change y.1.2 / _ = 1; rw [e2]; exact div_self (h0 _).ne'⟩
  have hg : ∀ x y, FoldRel (fun _ => 1) r₀ r₁ x y → FoldRel h r₀ r₁ (g x) (g y) := by
    rintro x y (⟨e, e1, e2⟩ | ⟨e, e1, e2⟩)
    · exact .inl ⟨e, by change x.1.2 * _ = 0; rw [e1, zero_mul], by change y.1.2 * _ = 0; rw [e2, zero_mul]⟩
    · exact .inr ⟨e, by change x.1.2 * _ = h x.1.1; rw [e1, one_mul],
        by change y.1.2 * _ = h y.1.1; rw [e2, one_mul]⟩
  refine ⟨⟨Quot.map f hf, Quot.map g hg, ?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨x⟩; exact congrArg _ (gf x)
  · rintro ⟨x⟩; exact congrArg _ (fg x)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cf)
  · exact continuous_quot_lift _ (continuous_quot_mk.comp cg)

end QOU.Core.SimplexGluing
