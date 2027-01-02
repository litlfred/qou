import Mathlib.CategoryTheory.SingleObj
import Mathlib.Data.ZMod.Defs
import Mathlib.Logic.Function.Basic
import Mathlib.Algebra.Group.TypeTags.Basic

/-!
# Not every groupoid is realised in a given Hecke algebra

`conj:groupoid-hecke-realization` asks that every automorphism monoid of a groupoid of states embeds
in the multiplicative monoid `H` of a Hecke algebra. For an arbitrary groupoid this is false, and the
reason is only size: for every monoid `H` there is a groupoid with one object whose automorphism
group has more elements than `H` (`exists_groupoid_not_embeds`). So the statement has content only
for the groupoid whose automorphism groups are the braid groups.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory

universe u

/-- The group of functions from `H` to a group of order two is larger than `H`. -/
theorem not_injective_signs (H : Type u) (f : (H → Multiplicative (ZMod 2)) → H) :
    ¬ Function.Injective f := by
  classical
  intro hf
  refine Function.cantor_injective
    (fun s : Set H => f fun h => if h ∈ s then Multiplicative.ofAdd 1 else 1) ?_
  intro s t hst
  have h := hf hst
  ext x
  have hx := congrFun h x
  have h10 : (Multiplicative.ofAdd (1 : ZMod 2)) ≠ 1 := by decide
  by_cases h1 : x ∈ s <;> by_cases h2 : x ∈ t <;> simp_all

/-- **For every monoid `H` there is a groupoid with one object whose automorphisms do not embed in
`H`.** -/
theorem exists_groupoid_not_embeds (H : Type u) [Monoid H] :
    ∃ (S : Type) (_ : Groupoid.{u} S), ∃ X : S, ¬ ∃ Φ : End X →* H, Function.Injective Φ := by
  refine ⟨SingleObj (H → Multiplicative (ZMod 2)), inferInstance, SingleObj.star _, ?_⟩
  rintro ⟨Φ, hΦ⟩
  exact not_injective_signs H
    (fun g => Φ (SingleObj.toEnd (H → Multiplicative (ZMod 2)) g))
    (hΦ.comp (SingleObj.toEnd (H → Multiplicative (ZMod 2))).injective)

end QOU.StandardModel
