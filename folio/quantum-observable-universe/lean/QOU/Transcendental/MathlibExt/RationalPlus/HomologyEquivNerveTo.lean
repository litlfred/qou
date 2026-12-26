import QOU.Transcendental.MathlibExt.RationalPlus.NerveToNaturality

/-!
# RationalPlus: `homologyEquiv_nerveTo`

* `homologyEquiv`: the homology of `BP⁺` is the homology of the group `P`.
* `homologyEquiv_nerveTo`

Archimedean step: T3 `homologyEquiv_nerveTo`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace plusSpace

open TopCat

variable (k : Type u) [CommRing k] (P : Type u) [Group P]

/-- The homology of `BP⁺` is the homology of the group `P`. -/
noncomputable def homologyEquiv (n : ℕ) :
    SSet.H k (toSSet.obj (plusSpace P)) n ≃ₗ[k] groupHomology (Rep.trivial k P k) n :=
  (LinearEquiv.ofBijective (Hmap k (nerveTo P) n) (Hmap_nerveTo_bijective k P n)).symm.trans
    (nerveEquiv P k n)

theorem homologyEquiv_nerveTo (n : ℕ) (z : SSet.H k (N P) n) :
    homologyEquiv k P n (Hmap k (nerveTo P) n z) = nerveEquiv P k n z :=
  congrArg (nerveEquiv P k n) ((LinearEquiv.symm_apply_eq _).2 rfl)

end plusSpace
