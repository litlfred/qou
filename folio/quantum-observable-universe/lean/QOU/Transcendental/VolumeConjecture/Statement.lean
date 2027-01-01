import QOU.BraidsAndKnots.KashaevLinkTypes
import QOU.Transcendental.BraidKnotOctonion.BorromeanBraidVolume
import QOU.Transcendental.HyperbolicVolume.BraidClosure.AmbientIsotopyImageCarrier
import QOU.Transcendental.VolumeConjecture.HyperbolicVolume

/-!
# The volume conjecture

* `linkCompl L`: the complement in `S³` of a polygonal link `L ⊂ ℝ³ ⊂ S³`.
* `jonesGrowth c N`: the number `(2π/N) log |J_N(c; e^{2πi/N})|` for the link type `c` and the dimension `N + 1`, where `J_N` is the coloured Jones
  polynomial `colouredJonesR3`, equal to `1` on the unknot. At these points it is Kashaev's invariant (`murakami_murakami`).
* `VolumeConjectureFor L`: if the complement of `L` has the hyperbolic volume `v`, then `jonesGrowth` tends to `v`.
* `VolumeConjecture`: this holds for every knot.

**Status: open.** This file states the conjecture. Both sides are defined for every link, and no number is given by hand. A knot whose complement is not
hyperbolic satisfies `VolumeConjectureFor` because there is nothing to show, so the conjecture says nothing about it: the limit for the sum of two
figure-eight knots is not `0` (`volume_conjecture_connectedSums`).

Archimedean step: none.

-- Ref: [kashaev1997] R. Kashaev, The hyperbolic volume of knots from the quantum dilogarithm.
-- Ref: [murakami-murakami2001] H. Murakami, J. Murakami, The colored Jones polynomials and the simplicial volume of a knot.
-/

set_option autoImplicit false

namespace QOU.VolumeConjecture

open QOU.HyperbolicVolume QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid Filter
open QOU.Knot.FigureEightVolume (quarterRoot)

/-- The complement of a polygonal link in the 3-sphere. -/
abbrev linkCompl (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Type := ((linkInSphere L)ᶜ : Set S3)

/-- `(2π/n) log |J_n(c; e^{2πi/n})|` for `n = N + 1`. -/
noncomputable def jonesGrowth (c : linkTypes.carrier) (N : ℕ) : ℝ :=
  (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) * Real.log ‖colouredJonesR3 (N + 1) (quarterRoot (N + 1)) c‖

/-- **The volume conjecture for one link.** -/
def VolumeConjectureFor (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : 0 < L.k) : Prop :=
  ∀ v : ℝ, HasHyperbolicVolume (linkCompl L) v → Tendsto (jonesGrowth ⟨⟦L⟧, hL⟩) atTop (nhds v)

end QOU.VolumeConjecture

namespace QOU

open QOU.MathlibExt.PL

/-- **The volume conjecture of Kashaev and of H. Murakami and J. Murakami** (open): for every knot whose complement in `S³` has a complete hyperbolic
structure of finite volume, the growth rate of the coloured Jones polynomials at `e^{2πi/N}` is the volume. -/
def VolumeConjecture : Prop :=
  ∀ (K : PolygonalLink ℝ (Fin 3 → ℝ)) (hK : K.k = 1), VolumeConjecture.VolumeConjectureFor K (hK ▸ Nat.one_pos)

end QOU
