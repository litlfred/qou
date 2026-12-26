import QOU.Transcendental.MathlibExt.SiegelBump.SiegelBumpEqOne

/-!
# A bump function on a Siegel set, step 3 of 12: `isSiegel_of_siegelBump_ne_zero`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.isSiegel_of_siegelBump_ne_zero`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Defs

variable {A : Type} [NormedRing A] (π : ∀ i, A →+* Op (𝕜 i) N)

variable {π}

theorem isSiegel_of_siegelBump_ne_zero [Fintype ι] {β : ContDiffBump (0 : ℝ)} {x : A}
    (h : siegelBump π β x ≠ 0) : IsSiegel π β.rOut x := fun j => by
  by_contra hj
  refine h (Finset.prod_eq_zero (Finset.mem_univ j) (β.zero_of_le_dist ?_))
  rw [dist_zero_right, Real.norm_eq_abs]
  exact (not_le.1 hj).le

end Defs

end MathlibExt.GramCoordinates
