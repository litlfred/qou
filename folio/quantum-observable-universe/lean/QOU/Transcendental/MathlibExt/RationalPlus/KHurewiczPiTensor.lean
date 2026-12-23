import QOU.Transcendental.MathlibExt.RationalPlus.PiTensorCoverProjBijective

/-!
# RationalPlus: `kHurewicz_piTensor`

* `kHurewicz_piTensor`: the Hurewicz map of the covering determines that of `BGL(R)⁺`.

Archimedean step: T3 `kHurewicz_piTensor`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

omit [Algebra ℚ k] [IsSemisimpleRing k] in
/-- The Hurewicz map of the covering determines that of `BGL(R)⁺`. -/
theorem kHurewicz_piTensor {e : bglCover R}
    (he : plusSpace.coverProj (stableGL R) e = plusSpace.pt (stableGL R)) (n : ℕ)
    (t : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) (bglCover R) e))
    (z : SSet.H k (N (elementaryGL R)) (n + 2))
    (hz : Hmap k (toCover R) (n + 2) z = hurewiczPi k (bglCover R) e n t) :
    kHurewicz R k n (piTensor k (plusSpace.coverProj (stableGL R)) he n t) =
      homologyMap k (elementaryGL R).subtype (n + 2) (nerveEquiv (elementaryGL R) k (n + 2) z) := by
  refine (congrArg (plusSpace.homologyEquiv k (stableGL R) (n + 2))
    ((hurewiczPi_naturality k _ he n t).trans (congrArg _ hz.symm))).trans ?_
  rw [← Hmap_comp, toCover_proj, Hmap_comp, plusSpace.homologyEquiv_nerveTo, nerveEquiv_Hmap]

end KTheory
