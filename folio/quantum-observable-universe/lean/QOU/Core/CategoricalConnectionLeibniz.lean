import QOU.Core.GaugeTheory
import MathlibExt.CategoryTheory.ModuleConnection

/-!
# The Leibniz rule of a categorical connection, as a sum

`QOU.CategoricalConnection` takes the right side `leibniz_rhs` of its Leibniz rule
`μ ≫ ∇ = leibniz_rhs` as a free field: in a monoidal category with no addition on hom-sets
the sum `∇(a)·b + a·∇(b)` cannot be written down, so the field constrains nothing.

Once hom-sets are abelian groups (`[Preadditive C]`), the sum exists. Additivity of `⊗` in
each variable (`[MonoidalPreadditive C]`) is not needed to state the rule, so it is not
assumed: the structure below covers the prose's biadditive setting and more. This file names
the sum and states the real Leibniz rule.

* `CategoricalConnection.leibnizSum`: the morphism `A ⊗ A ⟶ A ⊗ Ω¹` sending `a ⊗ b` to
  `∇(a)·b + a·∇(b)`, where `∇(a)·b` moves `b` past `Ω¹` with the braiding.
* `CategoricalConnection.IsLeibniz`: `leibniz_rhs = leibnizSum`.
* `isLeibniz_iff_isDerivation`: this is exactly the two-sided Leibniz rule
  `MathlibExt.ModuleConnection.IsDerivation` of `∇` on the regular module of `A`.
* `QOU.LeibnizConnection`: a categorical connection together with `IsLeibniz`, the Lean
  counterpart of `def:categorical-connection` (stated without the biadditivity of `⊗` that
  the prose assumes, which the rule does not use).
* `leibnizSum_mk_unit`: when `Ω¹ = 𝟙` and `∇ = f ≫ ρ⁻¹`, the sum is
  `(f ▷ A ≫ μ + A ◁ f ≫ μ) ≫ ρ⁻¹`, the familiar `f(a)b + a f(b)`.

Bean qou-dmte, owner card 2026-12-25.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

universe u v

namespace QOU.CategoricalConnection

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [BraidedCategory C]

/-- The unital algebra object underlying a Frobenius–Hopf object. -/
def toUnitalAlgebra (fh : FrobeniusHopfData C) : MathlibExt.ModuleConnection.UnitalAlgebra C :=
  ⟨fh.obj, fh.mul, fh.unit, fh.one_mul, fh.mul_one⟩

variable {fh : FrobeniusHopfData C}

/-- The **Leibniz sum** `a ⊗ b ↦ ∇(a)·b + a·∇(b)`, the right side that the Leibniz rule
should have. -/
def leibnizSum (D : CategoricalConnection C fh) : fh.obj ⊗ fh.obj ⟶ fh.obj ⊗ D.Omega1 :=
  MathlibExt.ModuleConnection.leibnizD (A := toUnitalAlgebra fh) D.nabla
      (toUnitalAlgebra fh).regular +
    MathlibExt.ModuleConnection.leibnizN (A := toUnitalAlgebra fh)
      (toUnitalAlgebra fh).regular D.nabla

/-- The Leibniz sum written out: the first term moves `b` past `Ω¹` with the braiding. -/
theorem leibnizSum_eq (D : CategoricalConnection C fh) :
    D.leibnizSum =
      D.nabla ▷ fh.obj ≫ (α_ _ _ _).hom ≫ fh.obj ◁ (β_ D.Omega1 fh.obj).hom ≫
          (α_ _ _ _).inv ≫ fh.mul ▷ D.Omega1 +
        fh.obj ◁ D.nabla ≫ (α_ _ _ _).inv ≫ fh.mul ▷ D.Omega1 :=
  rfl

/-- **The Leibniz rule holds**: the free right side of the Leibniz field is the sum
`∇(a)·b + a·∇(b)`. -/
def IsLeibniz (D : CategoricalConnection C fh) : Prop :=
  D.leibniz_rhs = D.leibnizSum

/-- `IsLeibniz` says the same as `μ ≫ ∇ = ∇(a)·b + a·∇(b)`. -/
theorem isLeibniz_iff (D : CategoricalConnection C fh) :
    D.IsLeibniz ↔ fh.mul ≫ D.nabla = D.leibnizSum := by
  rw [IsLeibniz, D.leibniz]

/-- **`IsLeibniz` is the two-sided Leibniz rule of `MathlibExt.ModuleConnection`**: the
connection morphism is a derivation of the regular module. -/
theorem isLeibniz_iff_isDerivation (D : CategoricalConnection C fh) :
    D.IsLeibniz ↔
      MathlibExt.ModuleConnection.IsDerivation (A := toUnitalAlgebra fh) D.nabla := by
  rw [isLeibniz_iff]
  rfl

/-- **The case `Ω¹ = 𝟙`.** For a connection with `Ω¹ = 𝟙` and `∇ = f ≫ ρ⁻¹` for an
endomorphism `f` of `A`, the Leibniz sum is `(f ▷ A ≫ μ + A ◁ f ≫ μ) ≫ ρ⁻¹`: the braiding
with the unit object is trivial, so `∇(a)·b + a·∇(b)` is `f(a)·b + a·f(b)`. -/
theorem leibnizSum_mk_unit (f : fh.obj ⟶ fh.obj) (rhs : fh.obj ⊗ fh.obj ⟶ fh.obj ⊗ 𝟙_ C)
    (h : fh.mul ≫ f ≫ (ρ_ fh.obj).inv = rhs) :
    (⟨𝟙_ C, f ≫ (ρ_ fh.obj).inv, rhs, h⟩ : CategoricalConnection C fh).leibnizSum =
      (f ▷ fh.obj ≫ fh.mul + fh.obj ◁ f ≫ fh.mul) ≫ (ρ_ fh.obj).inv := by
  rw [leibnizSum_eq]
  dsimp only
  rw [Preadditive.add_comp]
  congr 1
  · rw [comp_whiskerRight, braiding_tensorUnit_left]
    simp only [Category.assoc, whiskerLeft_comp]
    rw [triangle_assoc, inv_hom_whiskerRight_assoc,
      whiskerLeft_rightUnitor_inv_assoc, Iso.hom_inv_id_assoc, rightUnitor_inv_naturality]
  · simp only [Category.assoc, whiskerLeft_comp]
    rw [whiskerLeft_rightUnitor_inv_assoc, Iso.hom_inv_id_assoc, rightUnitor_inv_naturality]

end QOU.CategoricalConnection

namespace QOU

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [BraidedCategory C]

/-- **Categorical connection with its Leibniz rule.** A morphism `∇ : A ⟶ A ⊗ Ω¹` with
`∇(ab) = ∇(a)·b + a·∇(b)`, the sum being taken in the preadditive category.
The Lean reference of `def:categorical-connection`. -/
structure LeibnizConnection (fh : FrobeniusHopfData C) extends CategoricalConnection C fh where
  /-- The right side of the Leibniz field is the Leibniz sum. -/
  isLeibniz : toCategoricalConnection.IsLeibniz

/-- A Leibniz connection is a derivation of the regular module
(`MathlibExt.ModuleConnection.IsDerivation`). -/
theorem LeibnizConnection.isDerivation {fh : FrobeniusHopfData C} (D : LeibnizConnection fh) :
    MathlibExt.ModuleConnection.IsDerivation
      (A := CategoricalConnection.toUnitalAlgebra fh) D.nabla :=
  (D.toCategoricalConnection.isLeibniz_iff_isDerivation).1 D.isLeibniz

end QOU
