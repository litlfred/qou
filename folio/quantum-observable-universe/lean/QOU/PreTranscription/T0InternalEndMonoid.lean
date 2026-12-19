import Mathlib.CategoryTheory.Monoidal.Action.Basic

/-!
# Stage `T0`: the internal endomorphism algebra of an object in a module category

Route B of the Podleś pull-back (owner card 2026-12-19, *"A then B (characters, then internal
end)"*; audit `docs/audits/2026-12-19-podles-pullback-before-tau.md`).

Let a monoidal category `C` act on a category `D` (Mathlib's `MonoidalLeftAction`), and let
`m : D`. An **internal end** of `m` is an object `E : C` with an action map `ev : E ⊙ₗ m ⟶ m`
through which every `g : c ⊙ₗ m ⟶ m` factors uniquely as `(h ⊵ₗ m) ≫ ev` (Ostrik 2003;
EGNO 2015, §7.9). This is how a quantum homogeneous space exists before the fibre functor `τ`:
for the Podleś parameter `c` the module category is that of the coideal (Kolb 2017), and `τ`
carries `E` to the q-sphere algebra `S²_{q,c}`.

* `mul`, `one`: the product `E ⊗ E ⟶ E` (act twice, then factor) and the unit `𝟙 ⟶ E`.
* `mul_assoc`, `one_mul`, `mul_one`: `E` is a monoid object of `C`.

All three laws are proved from the universal property and the action coherences only. There is no
ground ring, no braiding, no duals, no fibre functor and no `classical`. The comodule structure over
the coend `L` (the other half of route B) is not in this file.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0InternalEndMonoid

open CategoryTheory MonoidalCategory MonoidalLeftAction

universe v₁ v₂ u₁ u₂

variable {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C]
variable {D : Type u₂} [Category.{v₂} D] [MonoidalLeftAction C D]

/-- An internal endomorphism object of `m : D` for the action of `C`. -/
structure InternalEnd (m : D) where
  /-- The object of `C`. -/
  E : C
  /-- The action map. -/
  ev : E ⊙ₗ m ⟶ m
  /-- Factorisation of an action map through `ev`. -/
  lift : ∀ {c : C}, (c ⊙ₗ m ⟶ m) → (c ⟶ E)
  fac : ∀ {c : C} (g : c ⊙ₗ m ⟶ m), (lift g ⊵ₗ m) ≫ ev = g
  uniq : ∀ {c : C} (g : c ⊙ₗ m ⟶ m) (h : c ⟶ E), (h ⊵ₗ m) ≫ ev = g → h = lift g

namespace InternalEnd

variable {m : D} (I : InternalEnd (C := C) m)

theorem ext {c : C} {h₁ h₂ : c ⟶ I.E} (e : (h₁ ⊵ₗ m) ≫ I.ev = (h₂ ⊵ₗ m) ≫ I.ev) : h₁ = h₂ :=
  (I.uniq _ h₁ e).trans (I.uniq _ h₂ rfl).symm

/-- The product: act by both factors, then factor through `ev`. -/
noncomputable def mul : I.E ⊗ I.E ⟶ I.E :=
  I.lift ((αₗ I.E I.E m).hom ≫ (I.E ⊴ₗ I.ev) ≫ I.ev)

/-- The unit: the unit isomorphism of the action, factored through `ev`. -/
noncomputable def one : 𝟙_ C ⟶ I.E :=
  I.lift (λₗ m).hom

@[reassoc]
theorem mul_ev : (I.mul ⊵ₗ m) ≫ I.ev = (αₗ I.E I.E m).hom ≫ (I.E ⊴ₗ I.ev) ≫ I.ev :=
  I.fac _

@[reassoc]
theorem one_ev : (I.one ⊵ₗ m) ≫ I.ev = (λₗ m).hom :=
  I.fac _

theorem one_mul : (I.one ▷ I.E) ≫ I.mul = (λ_ I.E).hom := by
  apply I.ext
  rw [comp_actionHomLeft_assoc, mul_ev, whiskerRight_actionHomLeft]
  simp only [Category.assoc, Iso.inv_hom_id_assoc]
  rw [← action_exchange_assoc, one_ev, leftUnitor_actionHom_assoc,
    actionUnitIso_hom_naturality]

theorem mul_one : (I.E ◁ I.one) ≫ I.mul = (ρ_ I.E).hom := by
  apply I.ext
  rw [comp_actionHomLeft_assoc, mul_ev, whiskerLeft_actionHomLeft]
  simp only [Category.assoc, Iso.inv_hom_id_assoc]
  rw [← actionHomRight_comp_assoc, one_ev, rightUnitor_actionHom_assoc]

theorem mul_assoc :
    (I.mul ▷ I.E) ≫ I.mul = (α_ I.E I.E I.E).hom ≫ (I.E ◁ I.mul) ≫ I.mul := by
  apply I.ext
  rw [comp_actionHomLeft_assoc, mul_ev, whiskerRight_actionHomLeft]
  simp only [Category.assoc, Iso.inv_hom_id_assoc]
  rw [← action_exchange_assoc, mul_ev, comp_actionHomLeft_assoc, comp_actionHomLeft_assoc,
    mul_ev, whiskerLeft_actionHomLeft]
  simp only [Category.assoc, Iso.inv_hom_id_assoc]
  rw [← actionHomRight_comp_assoc, mul_ev]
  rw [tensor_actionHomRight]
  simp only [Category.assoc, Iso.inv_hom_id_assoc, actionHomRight_comp, associator_actionHom_assoc]

end InternalEnd

end QOU.PreTranscription.T0InternalEndMonoid
