import QOU.Transcendental.MathlibExt.RationalPlus.BglCover

/-!
# RationalPlus: `Hmap_toCover_bijective`

* `Hmap_toCover_bijective`

Archimedean step: T3 `Hmap_toCover_bijective`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

theorem Hmap_toCover_bijective (n : ℕ) : Function.Bijective (Hmap k (toCover R) n) := by
  refine (congrArg Function.Bijective (funext fun z => ?_)).mp
    ((coneCover.Hmap_nerveTo_bijective k (AcyclicCover.proj (stableGL R)) (AcyclicCover.mk_proj _)
      (QuotientGroup.mk'_surjective _) AcyclicCover.isAcyclic n).comp
      (Hmap_nmap_bijective k (kerEquiv R) n))
  exact (Hmap_comp _ _ _ _).symm

end KTheory
