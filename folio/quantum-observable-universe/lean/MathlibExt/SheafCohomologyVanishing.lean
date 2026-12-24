/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExactSequences

/-!
# Vanishing of the cohomology of a quotient sheaf

For a short exact sequence `0 → 𝒵 → 𝒪 → 𝒬 → 0` of sheaves of abelian groups on a site,
`Hⁿ(𝒪) = 0` and `Hⁿ⁺¹(𝒵) = 0` give `Hⁿ(𝒬) = 0`. Applied to the exponential sequence
`0 → ℤ → 𝒪_M → 𝒪_M^× → 1` on a closed surface with `n = 2` this is the vanishing
`H²(M, 𝒪_M^×) = 0` used in `prf:yekutieli-lifting`. The exactness of the exponential sequence and
the two vanishing inputs `H²(M, 𝒪_M) = 0` and `H³(M, ℤ) = 0` are hypotheses here.

TODO upstream: `Mathlib.CategoryTheory.Sites.SheafCohomology.Basic`.
-/

set_option autoImplicit false

universe w' w v u

namespace MathlibExt

open CategoryTheory Abelian

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C}
  [HasSheafify J AddCommGrpCat.{w}] [HasExt.{w'} (Sheaf J AddCommGrpCat.{w})]

/-- For a short exact sequence `S` of abelian sheaves, `Hⁿ(S.X₂) = 0` and `Hⁿ⁺¹(S.X₁) = 0`
imply `Hⁿ(S.X₃) = 0`. -/
theorem sheaf_H_subsingleton_of_shortExact {S : ShortComplex (Sheaf J AddCommGrpCat.{w})}
    (hS : S.ShortExact) (n : ℕ) [Subsingleton (S.X₂.H n)] [Subsingleton (S.X₁.H (n + 1))] :
    Subsingleton (S.X₃.H n) := by
  let Z : Sheaf J AddCommGrpCat.{w} :=
    (constantSheaf J AddCommGrpCat.{w}).obj (AddCommGrpCat.of (ULift ℤ))
  have h₂ : Subsingleton (Ext Z S.X₂ n) := inferInstanceAs (Subsingleton (S.X₂.H n))
  have h₁ : Subsingleton (Ext Z S.X₁ (n + 1)) := inferInstanceAs (Subsingleton (S.X₁.H (n + 1)))
  change Subsingleton (Ext Z S.X₃ n)
  refine subsingleton_of_forall_eq 0 fun x => ?_
  obtain ⟨y, hy⟩ := Ext.covariant_sequence_exact₃ Z hS x rfl (Subsingleton.elim _ _)
  rw [← hy, Subsingleton.elim y 0, Ext.zero_comp]

end MathlibExt
