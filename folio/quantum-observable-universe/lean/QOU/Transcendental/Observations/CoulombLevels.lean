import QOU.Transcendental.Observations.CoulombLevels.StateEigen

/-!
# The Coulomb levels as eigenvectors of the form

`ν = ℓ + 1`, `b = ν β > 0`, `c = β² + κ²`; `green (toL2 ℓ β κ)` is the weak inverse of `H + c` on the
form space. An eigenvector of it for `(E + c)⁻¹` is a weak solution of `H u = E u` in the form space.

* `no_level`: there is none for `E ≥ 0`;
* `no_level_neg`: there is none for `E = −q²` unless `q (n + ν) = b` for some `n`;
* `state_eigen`, `eigen_eq_smul`: for `q (n + ν) = b` the eigenvectors are the multiples of the
  explicit state `r^ν e^{−qr} lag_n(r)`.

So the polynomials times `r^ν e^{−qr}` are all the square-integrable solutions.

Archimedean step: T3 eigen_eq_smul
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

/-- **They are the only ones.** -/
theorem eigen_eq_smul (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0) {n : ℕ}
    (hn : q * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • e) :
    ∃ a : ℂ, e = a • core ℓ β κ hq (lg ℓ q n) := by
  have hN : (radWt ℓ hq n : ℂ) ≠ 0 := by exact_mod_cast (radWt_pos hq n).ne'
  refine ⟨⟪expL2 hq (X ^ ℓ * lg ℓ q n), toL2 ℓ β κ e⟫ / radWt ℓ hq n, ?_⟩
  rw [← sub_eq_zero]
  refine toL2_injective hκ (eq_zero_of_lag (ℓ := ℓ) hq fun m => ?_)
  rw [map_sub, map_smul, toL2_core hκ, inner_sub_right, inner_smul_right, lag_inner]
  split_ifs with h
  · rw [h, div_mul_cancel₀ _ hN, sub_self]
  · have h1 := core_defect hκ hq m e
    rw [eigen_defect hs he, inner_zero_right, eq_comm, mul_eq_zero, Complex.ofReal_eq_zero] at h1
    have h2 : defect ℓ β q m ≠ 0 := by
      rw [defect, ← hn]
      have : (m : ℝ) - n ≠ 0 := sub_ne_zero.2 (by exact_mod_cast h)
      have e2 : 2 * (q * (m + ((ℓ : ℝ) + 1)) - q * (n + ((ℓ : ℝ) + 1))) = 2 * q * (m - n) := by ring
      rw [e2]; exact mul_ne_zero (by positivity) this
    rw [h1.resolve_left h2, mul_zero, sub_zero]

end QOU.Transcendental.Observations.CoulombLevels
