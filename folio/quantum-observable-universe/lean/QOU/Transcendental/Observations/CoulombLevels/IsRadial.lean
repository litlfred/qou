import QOU.Transcendental.Observations.CoulombLevels.EqZeroOfLag

/-!
# CoulombLevels: `isRadial`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLevels`.

Archimedean step: T3 isRadial
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- `∫ S_n² / r`. -/
noncomputable def radWt (ℓ : ℕ) {q : ℝ} (hq : 0 < q) (n : ℕ) : ℝ :=
  expInt (add_pos hq hq) (X ^ (2 * ℓ + 1) * (lg ℓ q n * lg ℓ q n))

theorem isRadial (ℓ : ℕ) {q : ℝ} (hq : 0 < q) :
    IsRadialIntegral (2 * ((ℓ : ℝ) + 1) - 1) (2 * q)
      ((expInt (add_pos hq hq)).comp (AddMonoidHom.mulLeft (X ^ (2 * ℓ + 1)))) := by
  have h := (isRadialIntegral_real (a := 0) (by norm_num) (add_pos hq hq)).comp_X_pow (2 * ℓ + 1)
  have h' := h.congr (w' := 2 * ((ℓ : ℝ) + 1) - 1) (by push_cast; ring)
  exact (two_mul q).symm ▸ h'

end QOU.Transcendental.Observations.CoulombLevels
