import QOU.Transcendental.MathlibExt.RationalPlus.HurewiczCover

/-!
# RationalPlus: `toCover_proj`

* `toCover_proj`: on the covering of `BGL(R)⁺`, the projection is given by the inclusion `E(R) →
  GL(R)`.

Archimedean step: T3 `toCover_proj`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

omit [Algebra ℚ k] [IsSemisimpleRing k] in
/-- On the covering of `BGL(R)⁺`, the projection is given by the inclusion `E(R) → GL(R)`. -/
theorem toCover_proj : toCover R ≫ toSSet.map (plusSpace.coverProj (stableGL R)) =
    nmap (elementaryGL R).subtype ≫ plusSpace.nerveTo (stableGL R) := by
  have e : nmap (elementaryGL R).subtype = nmap (kerEquiv R).toMonoidHom ≫
      nmap (QuotientGroup.mk' (AcyclicCover.proj (stableGL R)).range).ker.subtype :=
    (nmap_comp (kerEquiv R).toMonoidHom (Subgroup.subtype _))
  rw [e, toCover, Category.assoc, Category.assoc]
  exact congrArg (nmap (kerEquiv R).toMonoidHom ≫ ·) (coneCover.nerveTo_proj _ _)

end KTheory
