import Mathlib.Topology.Instances.RealVectorSpace
import QOU.Transcendental.MathlibExt.FormsFromFunctions.SandwichInvSandwich
import QOU.Transcendental.MathlibExt.PlaceCoordinatesGrowth

/-!
# A bump function on a Siegel set, step 1 of 12: `siegelBump_nonneg`

The overview is in `QOU.Transcendental.MathlibExt.SiegelBump`.

Archimedean step: T3 `GramCoordinates.siegelBump_nonneg`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

/-- The indices of the coordinates that define a Siegel set. -/
abbrev SiegelIndex (ι : Type) (N : ℕ) : Type :=
  (ι × Fin N × Fin N × Bool) ⊕ (ι × ι × {p : Fin N × Fin N // p.1 ≤ p.2})

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Defs

variable {A : Type} [NormedRing A] (π : ∀ i, A →+* Op (𝕜 i) N)

/-- The real and imaginary parts of the Gram–Schmidt coefficients of `x⁻¹` at each place, and the
quotients of the squared length of an earlier vector at one place by that of a later vector at the
same or another place. -/
noncomputable def siegelCoord : SiegelIndex ι N → A → ℝ
  | .inl (i, k, l, true), x => RCLike.re (coordAt (π i) k l x)
  | .inl (i, k, l, false), x => RCLike.im (coordAt (π i) k l x)
  | .inr (i, i', p), x => lenAt (π i) p.1.1 x / lenAt (π i') p.1.2 x

/-- The Siegel set: all coordinates are at most `c`. -/
def IsSiegel (c : ℝ) (x : A) : Prop := ∀ j, |siegelCoord π j x| ≤ c

/-- The product of the bump functions of the coordinates. -/
noncomputable def siegelBump [Fintype ι] (β : ContDiffBump (0 : ℝ)) (x : A) : ℝ :=
  ∏ j, β (siegelCoord π j x)

variable {π}

theorem siegelBump_nonneg [Fintype ι] (β : ContDiffBump (0 : ℝ)) (x : A) : 0 ≤ siegelBump π β x :=
  Finset.prod_nonneg fun _ _ => β.nonneg

end Defs

end MathlibExt.GramCoordinates
