import QOU.Transcendental.MathlibExt.HaarUnits.IsOpenPosMeasureHaar

/-!
# Haar measure on the units of a finite-dimensional algebra, step 5 of 6: `isMulRightInvariant_haar`

The overview is in `QOU.Transcendental.MathlibExt.HaarUnits`.

Archimedean step: T3 `HaarUnits.isMulRightInvariant_haar`
-/

namespace MathlibExt.HaarUnits

open MeasureTheory Measure SmoothVectors UnitModulus
open scoped ENNReal

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [MeasurableSpace A] [BorelSpace A]

variable [FiniteDimensional ℝ A] [CompleteSpace A] {μ : Measure A} [μ.IsAddHaarMeasure]

instance : IsMulLeftInvariant (haar μ) := ⟨fun h =>
  map_haar (e := MeasurableEquiv.mulLeft h) (f := LinearMap.mulLeft ℝ (h : A)) (fun _ => rfl)
    (fun x hx => (Units.isUnit_units_mul h x).1 hx) rfl fun g => modulus_mul h g⟩

theorem isMulRightInvariant_haar (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
    |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|) : IsMulRightInvariant (haar μ) := ⟨fun h =>
  map_haar (e := MeasurableEquiv.mulRight h) (f := LinearMap.mulRight ℝ (h : A)) (fun _ => rfl)
    (fun x hx => (Units.isUnit_mul_units x h).1 hx) (hd h)
    fun g => (modulus_mul g h).trans (mul_comm _ _)⟩

end MathlibExt.HaarUnits
