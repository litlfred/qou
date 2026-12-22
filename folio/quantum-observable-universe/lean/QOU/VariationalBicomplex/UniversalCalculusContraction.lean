/-
# The universal calculus of the aether is globally contractible, at finite order

Giachetta, Mangiarotti and Sardanashvily (arXiv math/0006074, Theorem 18) solve
the global inverse problem of the calculus of variations in the class of forms of
**finite jet order**. Their key step is *finite exactness*: on a contractible
chart, the homotopy operators of `d_H`, `d_V` and `δ` raise jet order by a
bounded amount, and the local solutions are glued by Mayer–Vietoris. The global
obstruction is the de Rham cohomology `H^*(Y)` of the fibre bundle.

This file records the braided-monoidal shadow of that argument for the aether
`A` of a quantum universe, with no ring, kernel or linearity imposed beyond a
preadditive monoidal structure (so it applies in the transcribed category
`𝒟_R`, and in `𝐂` itself whenever `𝐂` is preadditive). The braiding is never
used, so every statement holds in any braided monoidal category as well.

The universal (Connes / Cuntz–Quillen) differential calculus of a unital object
`A` has `Ωⁿ ≅ A ⊗ Āⁿ`, `Ā = coker η`, with differential
`a₀ ⊗ ā₁ ⊗ ⋯ ⊗ āₙ ↦ 1 ⊗ [a₀] ⊗ ā₁ ⊗ ⋯ ⊗ āₙ`, that is
`a₀ da₁ ⋯ daₙ ↦ da₀ da₁ ⋯ daₙ`. The differential does not use the
multiplication, so it is stated here for an arbitrary "tail" object `X`
(standing for `Āⁿ`).

The aether's counit `ε` with `ε ∘ η = id` splits `A ≅ 𝟙 ⊕ Ā`. That splitting
alone gives a **global** contracting homotopy `k` which lowers the tensor degree
by exactly one, so:

* `d ∘ d = 0` (`bar_d_comp_d`);
* in degree `0`, `d ≫ k = 𝟙 − ε ≫ η`, so the only degree-0 cohomology is the
  image of the unit (`bar_d_comp_k`);
* in degree `≥ 1`, `k ≫ d + d ≫ k = 𝟙`, so the cohomology vanishes
  (`bar_homotopy`).

There is no Mayer–Vietoris step and no topological obstruction: the counit is a
global datum. In the language of GMS, the universal calculus of the aether has
the finite-exactness property with homotopy order `−1`, and its obstruction
group is `End(𝟙)` in degree `0` and zero above. The obstruction that GMS find
(`H^*(Y)`) reappears only for a *quotient* calculus `Λ¹ = A⁺/I`
(Woronowicz), not for the aether's universal calculus.

Every proof is complete and uses no axiom beyond Mathlib's.
-/
import Mathlib.CategoryTheory.Monoidal.Preadditive

namespace QOU.VariationalBicomplex

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C]

/-- A **split unit** on an object `A`: the unit `η : 𝟙 ⟶ A` and counit
`ε : A ⟶ 𝟙` of the aether with `ε ∘ η = id`, together with a complement `Ā`
(`π : A ⟶ Ā`, `s : Ā ⟶ A`) making `A ≅ 𝟙 ⊕ Ā` a biproduct. For a Hopf aether,
`Ā` is the augmentation ideal `A⁺ = ker ε` and `π = id − η ∘ ε`. -/
structure SplitUnit (A Abar : C) where
  /-- The unit of the aether. -/
  η : 𝟙_ C ⟶ A
  /-- The counit of the aether. -/
  ε : A ⟶ 𝟙_ C
  /-- Projection onto the complement `Ā`. -/
  π : A ⟶ Abar
  /-- Section of the projection. -/
  s : Abar ⟶ A
  /-- Counit axiom on the unit: `ε ∘ η = id`. -/
  η_ε : η ≫ ε = 𝟙 _
  /-- The section splits the projection. -/
  s_π : s ≫ π = 𝟙 _
  /-- The two pieces add up to the identity. -/
  total : ε ≫ η + π ≫ s = 𝟙 A

namespace SplitUnit

set_option linter.unusedSectionVars false

variable {A Abar : C} (S : SplitUnit A Abar)

/-- The unit lands in the `𝟙`-summand: `π ∘ η = 0`. -/
@[reassoc (attr := simp)]
theorem η_π : S.η ≫ S.π = 0 := by
  have h := congrArg (fun f => S.η ≫ f ≫ S.π) S.total
  simp only [Preadditive.add_comp, Preadditive.comp_add, Category.id_comp, Category.assoc,
    S.s_π, Category.comp_id] at h
  rw [← Category.assoc S.η S.ε, S.η_ε, Category.id_comp] at h
  have h' : S.η ≫ S.π + S.η ≫ S.π - S.η ≫ S.π = S.η ≫ S.π - S.η ≫ S.π := by rw [h]
  rwa [add_sub_cancel_right, sub_self] at h'

/-- The complement is killed by the counit: `ε ∘ s = 0`. -/
@[reassoc (attr := simp)]
theorem s_ε : S.s ≫ S.ε = 0 := by
  have h := congrArg (fun f => S.s ≫ f ≫ S.ε) S.total
  simp only [Preadditive.add_comp, Preadditive.comp_add, Category.id_comp, Category.assoc,
    S.η_ε, Category.comp_id] at h
  rw [← Category.assoc S.s S.π, S.s_π, Category.id_comp] at h
  have h' : S.s ≫ S.ε + S.s ≫ S.ε - S.s ≫ S.ε = S.s ≫ S.ε - S.s ≫ S.ε := by rw [h]
  rwa [add_sub_cancel_right, sub_self] at h'

/-- The degree-raising piece of the universal differential:
`u : A ⟶ A ⊗ Ā`, `a ↦ 1 ⊗ [a]`. -/
def u : A ⟶ A ⊗ Abar :=
  (λ_ A).inv ≫ (S.η ▷ A) ≫ (A ◁ S.π)

/-- The contracting piece: `v : A ⊗ Ā ⟶ A`, `a ⊗ ā ↦ ε(a) · s(ā)`. -/
def v : A ⊗ Abar ⟶ A :=
  (S.ε ▷ Abar) ≫ (λ_ Abar).hom ≫ S.s

/-- If `η ≫ g = 0`, then `u ≫ g ▷ Ā = 0`. -/
theorem u_comp_whiskerRight_eq_zero {Z : C} (g : A ⟶ Z) (hg : S.η ≫ g = 0) :
    S.u ≫ (g ▷ Abar) = 0 := by
  simp only [u, Category.assoc]
  rw [whisker_exchange, ← MonoidalCategory.comp_whiskerRight_assoc, hg,
    MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp, Limits.comp_zero]

/-- `η ≫ u = 0`: the universal differential kills the unit. -/
theorem η_u : S.η ≫ S.u = 0 := by
  simp only [u]
  rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc,
    ← MonoidalCategory.whiskerLeft_comp, S.η_π, MonoidalPreadditive.whiskerLeft_zero,
    Limits.comp_zero, Limits.comp_zero]

/-- `u ≫ u ▷ Ā = 0`: applying `a ↦ 1 ⊗ [a]` twice puts `[1] = 0` in a slot. -/
theorem u_comp_u : S.u ≫ (S.u ▷ Abar) = 0 :=
  S.u_comp_whiskerRight_eq_zero S.u S.η_u

/-- `u ≫ v = π ≫ s = 𝟙 − ε ≫ η`. -/
theorem u_comp_v : S.u ≫ S.v = S.π ≫ S.s := by
  simp only [u, v, Category.assoc]
  rw [whisker_exchange_assoc, ← MonoidalCategory.comp_whiskerRight_assoc, S.η_ε,
    MonoidalCategory.id_whiskerRight, Category.id_comp, leftUnitor_naturality_assoc,
    Iso.inv_hom_id_assoc]

/-- `v ≫ u = (ε ≫ η) ▷ Ā`. -/
theorem v_comp_u : S.v ≫ S.u = (S.ε ≫ S.η) ▷ Abar := by
  simp only [u, v, Category.assoc]
  rw [leftUnitor_inv_naturality_assoc, Iso.hom_inv_id_assoc, whisker_exchange_assoc,
    ← MonoidalCategory.whiskerLeft_comp, S.s_π, MonoidalCategory.whiskerLeft_id,
    Category.comp_id, ← MonoidalCategory.comp_whiskerRight]

end SplitUnit

variable {A Abar : C} (S : SplitUnit A Abar)

/-- The universal differential on `A ⊗ X` (`X` stands for `Āⁿ`):
`a₀ ⊗ x ↦ 1 ⊗ [a₀] ⊗ x`, i.e. `a₀ da₁⋯daₙ ↦ da₀ da₁⋯daₙ`. -/
def barD (X : C) : A ⊗ X ⟶ A ⊗ (Abar ⊗ X) :=
  (S.u ▷ X) ≫ (α_ A Abar X).hom

/-- The contracting homotopy `A ⊗ (Ā ⊗ X) ⟶ A ⊗ X`,
`a₀ ⊗ ā ⊗ x ↦ ε(a₀) · s(ā) ⊗ x`. It lowers the degree by exactly one. -/
def barK (X : C) : A ⊗ (Abar ⊗ X) ⟶ A ⊗ X :=
  (α_ A Abar X).inv ≫ (S.v ▷ X)

/-- **`d ∘ d = 0`** for the universal differential of the aether. -/
theorem bar_d_comp_d (X : C) : barD S X ≫ barD S (Abar ⊗ X) = 0 := by
  simp only [barD, Category.assoc]
  rw [MonoidalCategory.whiskerRight_tensor]
  simp only [Category.assoc, Iso.hom_inv_id_assoc]
  rw [← MonoidalCategory.comp_whiskerRight_assoc, S.u_comp_u,
    MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]

/-- **Degree 0.** `d ≫ k = (π ≫ s) ▷ X = 𝟙 − (ε ≫ η) ▷ X`: the only closed
elements in degree `0` are those in the image of the unit. -/
theorem bar_d_comp_k (X : C) : barD S X ≫ barK S X = (S.π ≫ S.s) ▷ X := by
  simp only [barD, barK, Category.assoc]
  rw [Iso.hom_inv_id_assoc, ← MonoidalCategory.comp_whiskerRight, S.u_comp_v]

/-- Degree-0 form of the contraction: `d ≫ k + (ε ≫ η) ▷ X = 𝟙`. -/
theorem bar_d_comp_k_add (X : C) :
    barD S X ≫ barK S X + (S.ε ≫ S.η) ▷ X = 𝟙 (A ⊗ X) := by
  rw [bar_d_comp_k, ← MonoidalPreadditive.add_whiskerRight, add_comm (S.π ≫ S.s), S.total,
    MonoidalCategory.id_whiskerRight]

/-- **Degree ≥ 1: global exactness.** `k ≫ d + d ≫ k = 𝟙` on `A ⊗ (Ā ⊗ X)`,
so the universal calculus of the aether has no cohomology above degree `0`,
globally, with a homotopy of order `−1`. -/
theorem bar_homotopy (X : C) :
    barK S X ≫ barD S X + barD S (Abar ⊗ X) ≫ barK S (Abar ⊗ X) =
      𝟙 (A ⊗ (Abar ⊗ X)) := by
  have h1 : barK S X ≫ barD S X = (S.ε ≫ S.η) ▷ (Abar ⊗ X) := by
    simp only [barK, barD, Category.assoc]
    rw [← MonoidalCategory.comp_whiskerRight_assoc, S.v_comp_u,
      MonoidalCategory.whiskerRight_tensor]
  rw [h1, bar_d_comp_k, ← MonoidalPreadditive.add_whiskerRight, S.total,
    MonoidalCategory.id_whiskerRight]

end QOU.VariationalBicomplex
