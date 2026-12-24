import QOU.Transcendental.MathlibExt.SiegelBump.SiegelBumpNonneg

/-!
# A bump function on a Siegel set, step 2 of 12: `siegelBump_eq_one`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.siegelBump_eq_one`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Defs

variable {A : Type} [NormedRing A] (π : ∀ i, A →+* Op (𝕜 i) N)

variable {π}

theorem siegelBump_eq_one [Fintype ι] {β : ContDiffBump (0 : ℝ)} {x : A} (h : IsSiegel π β.rIn x) :
    siegelBump π β x = 1 :=
  Finset.prod_eq_one fun j _ => β.one_of_mem_closedBall (by
    rw [mem_closedBall_zero_iff, Real.norm_eq_abs]
    exact h j)

end Defs

end MathlibExt.GramCoordinates
