import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Topology.Homotopy.Product

/-!
# The fundamental group of a product

* `fundamentalGroupProd`: `π₁(X × Y, (x, y)) ≃* π₁(X, x) × π₁(Y, y)`, given by the two projections.
* `fundamentalGroup_prod`: for path-connected `X` and `Y` this holds at any choice of base points.

*Why it holds.* A loop in `X × Y` is a pair of loops, a homotopy is a pair of homotopies, and loops
in a product are composed in each factor.

-- Ref: [hatcher2002] Proposition 1.12
-/

set_option autoImplicit false

open CategoryTheory

namespace MathlibExt

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- **The fundamental group of a product**, at the base point `(x, y)`. A class goes to the pair of
its projections. -/
noncomputable def fundamentalGroupProd (x : X) (y : Y) :
    FundamentalGroup (X × Y) (x, y) ≃* FundamentalGroup X x × FundamentalGroup Y y :=
  MulEquiv.symm
  { toFun := fun p => (Groupoid.isoEquivHom _ _).symm (Path.Homotopic.prod p.1.hom p.2.hom)
    invFun := fun p => ((Groupoid.isoEquivHom _ _).symm (Path.Homotopic.projLeft p.hom),
      (Groupoid.isoEquivHom _ _).symm (Path.Homotopic.projRight p.hom))
    left_inv := fun _ => Prod.ext (Iso.ext (Path.Homotopic.projLeft_prod _ _))
      (Iso.ext (Path.Homotopic.projRight_prod _ _))
    right_inv := fun p => Iso.ext (Path.Homotopic.prod_projLeft_projRight p.hom)
    map_mul' := fun p q => Iso.ext
      (Path.Homotopic.comp_prod_eq_prod_comp q.1.hom q.2.hom p.1.hom p.2.hom).symm }

/-- **The fundamental group of a product.** If `X` and `Y` are path-connected, then `π₁(X × Y)` is
isomorphic to `π₁(X) × π₁(Y)`, for every choice of base points.

Cited result: hatcher2002-algebraic-topology#proposition:1.12 -/
theorem fundamentalGroup_prod [PathConnectedSpace X] [PathConnectedSpace Y] (z : X × Y) (x : X)
    (y : Y) :
    Nonempty (FundamentalGroup (X × Y) z ≃* FundamentalGroup X x × FundamentalGroup Y y) :=
  ⟨(fundamentalGroupProd z.1 z.2).trans
    ((FundamentalGroup.fundamentalGroupMulEquivOfPathConnected z.1 x).prodCongr
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected z.2 y))⟩

end MathlibExt
