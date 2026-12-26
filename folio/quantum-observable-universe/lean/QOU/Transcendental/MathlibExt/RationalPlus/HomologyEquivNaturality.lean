import QOU.Transcendental.MathlibExt.RationalPlus.HomologyEquivNerveTo

/-!
# RationalPlus: `homologyEquiv_naturality`

* `homologyEquiv_naturality`

Archimedean step: T3 `homologyEquiv_naturality`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace plusSpace

open TopCat

variable (k : Type u) [CommRing k] (P : Type u) [Group P]

variable {P} in
theorem homologyEquiv_naturality {P' : Type u} [Group P'] (f : P →* P') (n : ℕ)
    (z : SSet.H k (toSSet.obj (plusSpace P)) n) :
    homologyEquiv k P' n (Hmap k (toSSet.map (map f)) n z) =
      KTheory.homologyMap k f n (homologyEquiv k P n z) := by
  obtain ⟨z, rfl⟩ := (Hmap_nerveTo_bijective k P n).2 z
  rw [← Hmap_comp, ← nerveTo_naturality, Hmap_comp, homologyEquiv_nerveTo, homologyEquiv_nerveTo,
    nerveEquiv_Hmap]

end plusSpace
