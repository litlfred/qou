import QOU.Transcendental.MathlibExt.RationalPlus.HurewiczPiNaturality

/-!
# RationalPlus: `bglCover`

* `bglCover`: the simply connected covering of `BGL(R)⁺`.
* `kerEquiv`: `E(R)` as the kernel in the construction of the covering.
* `toCover`: the map from the nerve of `E(R)` to the singular simplicial set of the covering.
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

/-- The simply connected covering of `BGL(R)⁺`. -/
noncomputable abbrev bglCover : TopCat.{u} := plusSpace.cover (stableGL R)

/-- `E(R)` as the kernel in the construction of the covering. -/
noncomputable def kerEquiv : elementaryGL R ≃*
    (QuotientGroup.mk' (AcyclicCover.proj (stableGL R)).range).ker :=
  MulEquiv.subgroupCongr ((range_proj_stableGL R).symm.trans (QuotientGroup.ker_mk' _).symm)

/-- The map from the nerve of `E(R)` to the singular simplicial set of the covering. -/
noncomputable def toCover : N (elementaryGL R) ⟶ toSSet.obj (bglCover R) :=
  nmap (kerEquiv R).toMonoidHom ≫
    coneCover.nerveTo (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)

end KTheory
