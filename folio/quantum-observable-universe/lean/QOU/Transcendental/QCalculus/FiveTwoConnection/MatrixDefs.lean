import QOU.Transcendental.QCalculus.FiveTwoConnection.WeightVal
import QOU.Transcendental.MathlibExt.PowerStateIntegral.BilinearDefs
import MathlibExt.ArrayThree
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Matrices of values, definitions

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex.Faddeev ArrayThree

/-- The nine entries of `S` are integer power series that converge at `κ`, with sums the entries of `s`. -/
def HasValue (κ : ℂ) (S : Mat3 (PowerSeries ℤ)) (s : Mat3 ℂ) : Prop :=
  let V := fun (p : PowerSeries ℤ) (v : ℂ) => HasSum (fun n => ((PowerSeries.coeff n p : ℤ) : ℂ) * κ ^ n) v
  (V S.a00 s.a00 ∧ V S.a01 s.a01 ∧ V S.a02 s.a02) ∧ (V S.a10 s.a10 ∧ V S.a11 s.a11 ∧ V S.a12 s.a12) ∧
    V S.a20 s.a20 ∧ V S.a21 s.a21 ∧ V S.a22 s.a22

/-- The matrix of the series `H⁺₀, H⁺₁, H⁺₂` in the rows `m = −1, 0, 1`. -/
noncomputable def serMatrix (κ : ℂ) : Mat3 ℂ :=
  ⟨jetZero 2 κ κ⁻¹, serOne 2 (-1) κ κ⁻¹, serTwo 2 (-1) κ κ⁻¹, jetZero 2 κ 1, serOne 2 0 κ 1, serTwo 2 0 κ 1,
    jetZero 2 κ κ, serOne 2 1 κ κ, serTwo 2 1 κ κ⟩

end QOU.QCalculus.FiveTwoConnection
