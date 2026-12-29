import QOU.BraidsAndKnots.KashaevLinkTypes
import QOU.Transcendental.HyperbolicVolume.BraidClosure.AmbientIsotopyImageCarrier
import QOU.Transcendental.LayeredGluing.EightEleven
import QOU.Transcendental.LayeredGluing.FoldedVolume

/-!
# LayeredGluing: the statement of the volume conjecture for 2-bridge knots

`TwoBridgeVolumeConjecture w` says: if the complement of a polygonal knot `K ⊂ ℝ³ ⊂ S³` is homeomorphic to the folded layers of `w`, then
`(2π/N) log |J_N(K; e^{2πi/N})|` tends to the hyperbolic volume of `w`, the number `v` with `IsFoldedVolume w v`. Here `J_N` is the coloured Jones polynomial `colouredJonesR3`, equal to `1` on the
unknot, and at these points it is Kashaev's invariant (`murakami_murakami`).

**Status: open.** This file states the conjecture and proves no case of it. Both sides are defined: the volume by `folded_volume`, and the space of the layers is a
complement in the 3-sphere by `folded_complement`. `EightElevenVolumeConjecture` is the case of 8₁₁. Tracked by the bean qou-b5h9.

The condition is on the complement and not on a diagram, so no knot table is used. By the theorem of Gordon and Luecke (cited) it fixes the knot up to mirror image, and
neither side changes under the mirror image.

-- Ref: [kashaev1997] R. Kashaev, The hyperbolic volume of knots from the quantum dilogarithm.
-- Ref: [murakami-murakami2001] H. Murakami, J. Murakami, The colored Jones polynomials and the simplicial volume of a knot.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing QOU.LinkCarrier QOU.LinkCarrier.KashaevJones QOU.MathlibExt.PL.GeomBraid QOU.HyperbolicVolume

/-- `e^{πi/2N}`: a fourth root of `e^{2πi/N}`. -/
noncomputable def fourthRoot (N : ℕ) : ℂˣ := Units.mk0 (Complex.exp ((Real.pi / (2 * N) : ℝ) * Complex.I)) (Complex.exp_ne_zero _)

/-- **The volume conjecture for the 2-bridge knot of the word `w`** (open; bean qou-b5h9). -/
def TwoBridgeVolumeConjecture {m : ℕ} (w : Fin (m + 1) → Bool) : Prop :=
  ∀ (v : ℝ), IsFoldedVolume w v → ∀ (K : QOU.MathlibExt.PL.PolygonalLink ℝ (Fin 3 → ℝ)) (hK : LinkClass.card ⟦K⟧ = 1),
    Nonempty (((linkInSphere K)ᶜ : Set S3) ≃ₜ Glue.Space (Glue.ofGluing (folded w)) ℝ 2) →
      Filter.Tendsto (fun N : ℕ => (2 * Real.pi / ((N + 1 : ℕ) : ℝ)) *
        Real.log ‖colouredJonesR3 (N + 1) (fourthRoot (N + 1)) ⟨⟦K⟧, hK ▸ Nat.one_pos⟩‖)
        Filter.atTop (nhds v)

/-- **The volume conjecture for the knot 8₁₁** (open; bean qou-b5h9). -/
def EightElevenVolumeConjecture : Prop := TwoBridgeVolumeConjecture eightEleven

end QOU.Core.LayeredGluing
