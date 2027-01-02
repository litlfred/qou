import MathlibExt.FibredGerbe.Obstruction

/-!
# The lifting criterion for a sequence of central extensions of gerbes on a site

For every `n` let `E n` be a central extension of gerbes on a site with final object `X`, and `j n`
an object over `X` of its base. Suppose that the obstruction class of `j n` is defined: on some
cover, `j n` has local lifts, with isomorphisms on the overlaps. Then `j n` lifts if and only if its
class in the limit over all covers is trivial. No covering is fixed, and nothing is assumed about
the other lifts of `j n`: they are locally isomorphic by the definition of a weak epimorphism, and
objects glue because the total category is a stack.

`yekutieli_gerbe_tower_lift_iff` is the statement for one covering that is given at each level.

-- Ref: [yekutieli2010] Theorem 4.17
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

universe w₁ w₂ w₃ w₄ w v u

namespace QOU.LiftingDescent

open CategoryTheory Opposite Limits CentralExtension.CechGerbe MathlibExt.FibredGerbe

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C} {X : C}
  {𝒢 : ℕ → FibredGroupoid.{w₁, w₂} C} {ℋ : ℕ → FibredGroupoid.{w₃, w₄} C}
  {𝒩 : ℕ → Cᵒᵖ ⥤ GrpCat.{w}}

/-- **`prop:yekutieli-lifting`.** An object with an obstruction class lifts along a central extension
of gerbes if and only if the class is trivial. In a sequence of extensions, if the class at level `0`
is non-trivial and non-triviality passes from each level to the next, then no object lifts. -/
theorem gerbe_lifting_criterion (hX : IsTerminal X)
    (E : ∀ n, MathlibExt.FibredGerbe.CentralExtension.{max u v} J (𝒢 n) (ℋ n) (𝒩 n))
    (j : ∀ n, (ℋ n).Obj X)
    (κ : ∀ n, CechH2 (𝒩 n) (IsCovering J : Cover.{max u v} X → Prop))
    (hκ : ∀ n, (E n).IsObstructionClass (j n) (κ n)) :
    (∀ n, (∃ i : (𝒢 n).Obj X, Nonempty ((ℋ n).Hom (𝟙 X) ((E n).F.obj i) (j n))) ↔
      κ n = trivialClass J X (𝒩 n)) ∧
    (κ 0 ≠ trivialClass J X (𝒩 0) →
      (∀ n, κ n ≠ trivialClass J X (𝒩 n) → κ (n + 1) ≠ trivialClass J X (𝒩 (n + 1))) →
      ∀ n, ¬ ∃ i : (𝒢 n).Obj X, Nonempty ((ℋ n).Hom (𝟙 X) ((E n).F.obj i) (j n))) := by
  have key := fun n => (E n).yekutieli_theorem_4_17 hX (hκ n)
  exact ⟨key, fun h0 hstep n hlift => Nat.rec (motive := fun n => κ n ≠ trivialClass J X (𝒩 n))
    h0 hstep n ((key n).1 hlift)⟩

end QOU.LiftingDescent
