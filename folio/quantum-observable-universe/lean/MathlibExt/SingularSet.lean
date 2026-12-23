import Mathlib.Algebra.Group.Action.Defs
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic.Group

/-!
# The singular set of a group action

For a group `G` acting on `M`, the *singular set* is the set of points fixed by some `g ≠ 1`
(`singularSet`). It is invariant (`smul_mem_singularSet_iff`): if `g ≠ 1` fixes `h • x`, then
the conjugate `h⁻¹ g h ≠ 1` fixes `x`. So `G` acts on its complement, the *regular locus*
(`regularAction`), and there freely, by definition.
-/

set_option autoImplicit false

namespace MathlibExt.SingularSet

universe u v

variable (G : Type v) (M : Type u) [Group G] [MulAction G M]

/-- The singular set: the points fixed by some non-identity element. -/
def singularSet : Set M := {x | ∃ g : G, g ≠ 1 ∧ g • x = x}

/-- The regular locus is invariant. -/
theorem smul_mem_singularSet_iff (h : G) (x : M) :
    h • x ∈ singularSet G M ↔ x ∈ singularSet G M := by
  constructor
  · rintro ⟨g, hg, hgx⟩
    refine ⟨h⁻¹ * g * h, fun h1 => hg ?_, ?_⟩
    · have e : g = h * (h⁻¹ * g * h) * h⁻¹ := by group
      rw [e, h1]; group
    · rw [mul_smul, mul_smul, hgx, inv_smul_smul]
  · rintro ⟨g, hg, hgx⟩
    refine ⟨h * g * h⁻¹, fun h1 => hg ?_, ?_⟩
    · have e : g = h⁻¹ * (h * g * h⁻¹) * h := by group
      rw [e, h1]; group
    · rw [mul_smul, mul_smul, inv_smul_smul, hgx]

/-- The action of `G` on the regular locus `M \ S`. -/
def regularAction : MulAction G ↥(singularSet G M)ᶜ where
  smul g x := ⟨g • x.1, fun h => x.2 ((smul_mem_singularSet_iff G M g x.1).1 h)⟩
  one_smul x := Subtype.ext (one_smul G x.1)
  mul_smul g h x := Subtype.ext (mul_smul g h x.1)

end MathlibExt.SingularSet
