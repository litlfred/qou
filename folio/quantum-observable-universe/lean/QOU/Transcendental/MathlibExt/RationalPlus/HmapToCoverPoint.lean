import QOU.Transcendental.MathlibExt.RationalPlus.HmapToCoverBijective

/-!
# RationalPlus: `Hmap_toCover_point`

* `Hmap_toCover_point`

Archimedean step: T3 `Hmap_toCover_point`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace KTheory

open TopCat

variable (R : Type u) [Ring R]

variable (k : Type u) [CommRing k]

variable [Algebra ℚ k] [IsSemisimpleRing k] (hk : Function.Surjective (algebraMap ℚ k))

omit [Algebra ℚ k] [IsSemisimpleRing k] in
theorem Hmap_toCover_point (e : bglCover R) :
    Hmap k (toCover R) 0 (point k (vertex (elementaryGL R))) = point k (singVertex e) := by
  rw [Hmap_point]
  have h := H_zero_eq (k := k) (isConnectedAt_singVertex e)
    (point k ((toCover R).app _ (vertex (elementaryGL R))))
  rw [aug_point, one_smul] at h
  exact h

end KTheory
