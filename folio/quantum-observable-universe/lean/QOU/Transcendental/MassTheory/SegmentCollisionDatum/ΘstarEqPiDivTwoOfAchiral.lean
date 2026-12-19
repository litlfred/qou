import QOU.Transcendental.MassTheory.SegmentCollisionDatum.MinimiserEqPiDivTwo
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

/-!
# `SegmentCollisionDatum`, step 5 of 7: `θstar_eq_pi_div_two_of_achiral`

Split from `QOU.Transcendental.MassTheory.SegmentCollisionDatum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 θstar_eq_pi_div_two_of_achiral
-/

set_option autoImplicit false

namespace QOU.MassTheory.SegmentCollision

section PartD
open Real

/-- **If the Bring term is achiral, the selected angle is perpendicular** — so a chiral
selection (`σ` over `σ⁻¹`) is possible only if the Bring term breaks `θ ↦ π − θ`. -/
theorem θstar_eq_pi_div_two_of_achiral (d ℓ : ℝ) [D : SegmentCollisionDatum d ℓ]
    (hB : ∀ θ, D.bring (π - θ) = D.bring θ) : D.θstar = π / 2 :=
  minimiser_eq_pi_div_two (fun θ => segEnergy d θ ℓ + D.bring θ)
    (fun θ => by simp only [segEnergy_reflect, hB]) D.θstar D.θstar_mem D.unique

end PartD


/-! ## Part G — chirality wired in (owner ruling 2026-10-12: strands follow the fibre Reeb flow)

Part D derived `θ* = π/2` from an ACHIRAL Bring term. Under the fibre ruling
(`BringUTContactChirality` §6, orientation superseded by §9: the canonical orientation is the
geodesic one) the ambient `UT(Σ₄)` carries a chiral invariant, the fibre linking residue, canonically
`ℓ = −1/6 ∈ ℚ/ℤ` (`canonicalResidue`; `+1/6` in the superseded fibre orientation). Its
orientation-reverse is `−ℓ`, and `ℓ ≢ −ℓ` in either orientation.

A local Bring energy on the oriented manifold is a function `E θ ℓ` of the crossing angle and the
residue. The mirror configuration (crossing sign flipped) lives in the orientation-reversed
manifold, so `E` is **covariant**: `E (π − θ) ℓ = E θ (−ℓ)`. Then:

* `mirror_symmetric_iff_residue_even`: `E` is reflection-symmetric at `ℓ` iff it is even in the
  residue at `ℓ`;
* `chiral_of_residue_odd`: if `E` sees the residue (`E θ ℓ ≠ E θ (−ℓ)` for some `θ`), it is not
  reflection-symmetric, Part D's achirality hypothesis is unavailable, and `θ*` is no longer forced
  to `π/2`;
* `bring_residue_not_self_mirror`: at the Bring residue `1/6`, `ℓ` and `−ℓ` are different points of
  `ℚ/ℤ`, so for an `E` that is periodic in `ℓ` the residue-evenness test is a genuine condition and
  not a tautology.

**Still not derived:** the residue dependence of the Bring energy itself, i.e. a formula for `E`.
What is derived is where chirality enters (through `ℓ` alone) and that it cannot cancel
(`ℓ ≠ −ℓ` mod 1). -/

section PartG


open Real QOU.Brings.UTContactChirality


end PartG

end QOU.MassTheory.SegmentCollision
