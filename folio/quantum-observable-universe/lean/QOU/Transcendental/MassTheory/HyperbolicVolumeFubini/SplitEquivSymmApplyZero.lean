import QOU.Transcendental.MassTheory.IdealTetrahedronRegion
import QOU.Transcendental.MassTheory.IdealTetrahedronRegion.ChimneyNonempty
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `HyperbolicVolumeFubini`, step 1 of 9: `splitEquiv_symm_apply_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T1 splitEquiv_symm_apply_zero
-/

namespace QOU.Archimedean.HyperbolicVolume

open MeasureTheory Set

/-! ### The Pi/Prod split

Tonelli is stated for a product measure; H1's carrier is `Fin 3 → ℝ`.  This is
the measure-preserving bridge, with the HEIGHT coordinate split off first so
that `lintegral_prod_symm` leaves the base integral outermost — the order
Milnor's computation uses. -/

/-- **`Fin 3 → ℝ ≃ᵐ ℝ × (ℝ × ℝ)`, height first.**  Splits coordinate `2` off
the Pi type, then pairs the remaining two. -/
noncomputable def splitEquiv : (Fin 3 → ℝ) ≃ᵐ ℝ × (ℝ × ℝ) :=
  (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) 2).trans
    (MeasurableEquiv.prodCongr (MeasurableEquiv.refl ℝ) MeasurableEquiv.finTwoArrow)

@[simp] theorem splitEquiv_symm_apply_zero (z : ℝ) (w : ℝ × ℝ) :
    splitEquiv.symm (z, w) 0 = w.1 := rfl

end QOU.Archimedean.HyperbolicVolume
