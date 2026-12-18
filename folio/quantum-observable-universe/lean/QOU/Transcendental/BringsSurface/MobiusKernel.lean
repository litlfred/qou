import Mathlib.Tactic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Haar.OfBasis
import QOU.Core.MobiusKernel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Geometry.MobiusKernel — the classical Möbius-energy integrand: the archimedean step

The algebraic part of this module lives in `QOU.Core.MobiusKernel` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: the Möbius energy is a double integral of the pointwise non-negative kernel, so it is non-negative. The kernel and its pointwise algebra live in Core.

Archimedean step: T3 mobiusEnergy_nonneg
-/

namespace QOU.Geometry

variable {E : Type*} [NormedAddCommGroup E]

open MeasureTheory in
/-- The **Möbius energy** of an arc-length parametrised curve: the double
    integral of the integrand.

    Two honest caveats, both about what this does *not* say.

    1. **It does not assert finiteness.** Mathlib defines `∫ f = 0` for a
       non-integrable `f`, so `mobiusEnergy` is junk-valued rather than
       meaningless when the integral diverges. `mobiusEnergy_nonneg` below is
       correspondingly weak on such curves — it says `0 ≤ 0`. Integrability
       (equivalently, finite Möbius energy) is a real hypothesis that has to
       be added before this carries analytic content.
    2. **It is the whole-line, arc-length-parametrised form**, not the `S¹`
       version of Freedman–He–Wang. Closing up the parameter domain is a
       separate step. -/
noncomputable def mobiusEnergy (γ : ℝ → E) : ℝ :=
  ∫ s, ∫ t, mobiusKernel γ s t

open MeasureTheory in
/-- **The Möbius energy of an embedded arc-length curve is non-negative** —
    derived, by integrating the pointwise bound.

    This is what `energy_classical_nonneg` should have been: a consequence of
    the definition rather than a field of the structure carrying it. Note
    `integral_nonneg` needs only the pointwise bound, not integrability — see
    caveat 1 on `mobiusEnergy`. -/
-- Ref: [freedman1994] https://doi.org/10.2307/2118583
theorem mobiusEnergy_nonneg {γ : ℝ → E} (hγ : LipschitzWith 1 γ)
    (hinj : Function.Injective γ) : 0 ≤ mobiusEnergy γ :=
  integral_nonneg fun s => integral_nonneg fun t =>
    mobiusKernel_nonneg_all hγ hinj s t

end QOU.Geometry
