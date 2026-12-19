import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.HyperbolicPerNucleonLe
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 13 of 14: `hasDerivAt_hypVol`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_hypVol
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **`V'(R) = S(R)`**: the area follows from Bolyai's volume (held, `horvath2010` §3.1) by
differentiation, so it rests on the held source too. -/
theorem hasDerivAt_hypVol (R : ℝ) : HasDerivAt hypVol (hypArea R) R := by
  unfold hypVol
  have h2 : HasDerivAt (fun R : ℝ => 2 * R) 2 R := by
    simpa using (hasDerivAt_id R).const_mul (2 : ℝ)
  have h1 : HasDerivAt (fun R : ℝ => sinh (2 * R)) (cosh (2 * R) * 2) R := h2.sinh
  have h := (h1.sub h2).const_mul π
  rw [hypArea_eq]
  convert h using 1
  ring

/-! ## The non-abelian Stokes split, as a `HasBulk` question -/


/-- Yekutieli's estimate splits into a bulk term counted by the `4^k` kites (an area count) and
a boundary term counted by the singular locus (one dimension down). Read as functions of the mass
number, the singular count is a **genuine surface term** iff it grows without bound while vanishing
as a fraction of the kite count — the same conjunction as `HasBulk`. -/
noncomputable def StokesSurfaceTerm (cells sing : ℝ → ℝ) : Prop :=
  Tendsto sing atTop atTop ∧ Tendsto (fun A => sing A / cells A) atTop (nhds 0)


end QOU.Mass.HyperbolicSurfaceLaw
