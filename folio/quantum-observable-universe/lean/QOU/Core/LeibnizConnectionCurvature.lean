import QOU.Core.CategoricalConnectionLeibniz
import MathlibExt.CategoryTheory.ModuleConnectionCurvature

/-!
# Curvature of a categorical connection (`def:categorical-connection`)

`def:categorical-connection` defines the curvature of `∇ : A ⟶ A ⊗ Ω¹` as the composite
`F_∇ = ∇²`, with the second `∇` extended to one-forms. This file states it on top of
`QOU.LeibnizConnection`, using the generic construction in
`MathlibExt.ModuleConnection` (`extendOne`, `curvature`, `curvature_linear`).

The data needed beyond `∇` are those of the two-forms: a wedge `w : Ω¹ ⊗ Ω¹ ⟶ Ω²` and the
differential `δ : Ω¹ ⟶ Ω²` of constant one-forms.

* `LeibnizConnection.curvature`: `F_∇ = ∇ ≫ ∇₁ : A ⟶ A ⊗ Ω²`.
* `LeibnizConnection.IsFlat`: `F_∇ = 0`. For the differential `d` of the calculus this is
  `d² = 0`.
* `LeibnizConnection.curvature_linear`: if `d` is a flat Leibniz connection (a differential
  with `d² = 0`), the wedge is antisymmetric for the braiding, and `∇` is a module connection
  on a left `A`-module `E` relative to `d`, then the curvature of `∇` is `A`-linear:
  `F(a·s) = a·F(s)`.

Forms are the free `A`-valued forms `A ⊗ Ω¹` of `CategoricalConnection`, with the right action
fixed by the braiding; `Ω²`, `w` and `δ` are free parameters. `A ⊗ Ω¹` is a bimodule, and when
the forms `a·∇b` span it, it is a first-order calculus
(`QOU.LeibnizConnection.toFirstOrderCalculus`, in the Lean of
`prop:categorical-connection-exists-braided`). Tying `Ω²` to its exterior algebra is not done. In a non-symmetric braided category the antisymmetry `β ≫ w = −w`
forces `β² ≫ w = w`, a real restriction.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

universe u v

namespace QOU.LeibnizConnection

open MathlibExt.ModuleConnection

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C] {fh : FrobeniusHopfData C} {Ω₂ : C}

/-- The **curvature** `F_∇ = ∇²` of a Leibniz connection, for a wedge
`w : Ω¹ ⊗ Ω¹ ⟶ Ω²` and differential `δ : Ω¹ ⟶ Ω²` of constant one-forms. -/
def curvature (D : LeibnizConnection fh) (w : D.Omega1 ⊗ D.Omega1 ⟶ Ω₂)
    (δ : D.Omega1 ⟶ Ω₂) : fh.obj ⟶ fh.obj ⊗ Ω₂ :=
  MathlibExt.ModuleConnection.curvature
    (CategoricalConnection.toUnitalAlgebra fh).regular D.nabla w δ

/-- A Leibniz connection is **flat** when its curvature vanishes. -/
def IsFlat (D : LeibnizConnection fh) (w : D.Omega1 ⊗ D.Omega1 ⟶ Ω₂)
    (δ : D.Omega1 ⟶ Ω₂) : Prop :=
  D.curvature w δ = 0

/-- **The curvature of a module connection is `A`-linear.** Let `d` be a flat Leibniz
connection on `A` (a differential with `d² = 0`) whose wedge is antisymmetric for the
braiding. Then the curvature of every module connection `∇` on a left `A`-module `E`
relative to `d` is `A`-linear. -/
theorem curvature_linear (d : LeibnizConnection fh) {w : d.Omega1 ⊗ d.Omega1 ⟶ Ω₂}
    {δ : d.Omega1 ⟶ Ω₂} (hflat : d.IsFlat w δ)
    (hw : (β_ d.Omega1 d.Omega1).hom ≫ w = -w)
    (E : LeftModule (CategoricalConnection.toUnitalAlgebra fh))
    (nabla : E.obj ⟶ E.obj ⊗ d.Omega1) (hN : IsModuleConnection d.nabla E nabla) :
    IsLinear E (MathlibExt.ModuleConnection.curvature E nabla w δ) :=
  MathlibExt.ModuleConnection.curvature_linear hN hw hflat

/-- A Leibniz connection is a module connection on the regular module relative to itself,
so its own curvature is `A`-linear when it is flat (it is then zero). -/
theorem curvature_self_linear (d : LeibnizConnection fh) {w : d.Omega1 ⊗ d.Omega1 ⟶ Ω₂}
    {δ : d.Omega1 ⟶ Ω₂} (hflat : d.IsFlat w δ)
    (hw : (β_ d.Omega1 d.Omega1).hom ≫ w = -w) :
    IsLinear (CategoricalConnection.toUnitalAlgebra fh).regular (d.curvature w δ) :=
  d.curvature_linear hflat hw (CategoricalConnection.toUnitalAlgebra fh).regular d.nabla
    d.isDerivation

end QOU.LeibnizConnection
