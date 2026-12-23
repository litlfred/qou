import QOU.Transcendental.Observations.CoulombSpectrum.HasSumLevel

/-!
# The Coulomb spectrum, and completeness as a sum over states

`ν = ℓ + 1`, `b = ν β > 0`. For `x` in the form space let `μ` be its resolution over the energies
(`FormResolution.exists_resolution`). Then

* `ae_level`: `μ` is carried by the levels `−(b/(n + ν))²` and by `[0, ∞)`;
* `atom_level`: the weight of a level is `|⟨S_n, x⟩|² / ‖S_n‖²`, with the explicit state `S_n`;
* `atom_nonneg`: no single energy `E ≥ 0` has weight, so that part is a continuum;
* `integral_eq`: `∫ g dμ = ∑ₙ g(E_n) |⟨S_n, x⟩|²/‖S_n‖² + ∫_{[0,∞)} g dμ`.

With `g = 1`, `g = E + c` and `g = (E + k)⁻¹` the left side is the norm, the energy form and the
resolvent of `x`: completeness of the bound states together with the continuum.

Archimedean step: T3 integral_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

theorem integral_eq (hκ : κ ≠ 0) (hβ : 0 < β)
    (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) {g : ℝ → ℝ} (hg : Integrable g μ) :
    ∫ E, g E ∂μ = ∑' n, weight ℓ hβ (toL2 ℓ β κ x) n * g (level ℓ β n)
      + ∫ E in Ici 0, g E ∂μ := by
  rw [(hasSum_level hκ hβ h hg).tsum_eq, sub_add_cancel]

end QOU.Transcendental.Observations.CoulombSpectrum
