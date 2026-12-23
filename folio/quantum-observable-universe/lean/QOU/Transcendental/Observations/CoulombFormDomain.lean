import QOU.Transcendental.Observations.CoulombFormDomain.ChangeChange

/-!
# The Coulomb form domain, and density of the Laguerre functions in it

`ℓ` is the orbital number and `ν = ℓ + 1`. On the half line put `D₀ u = u′ − (ν/r) u`, so that
`D₀* D₀ u = −u″ + ν(ν − 1) u/r²`, and with `b = ν β`

  `(D₀ + β)* (D₀ + β) = −d² + ν(ν − 1)/r² − 2b/r + β²`,

the radial Coulomb operator, shifted by the lowest level `−β² = −b²/ν²`.

`formSpace ℓ β κ` is the closed space of pairs `(x, y)` in `L²(0, ∞)²` with `x = (D₀ + β) u` and
`y = κ u` in the weak sense, tested against the functions `r^ν e^{−qr} Q(r)`. Its norm is the energy
form: `‖(x, y)‖² = ⟨u, (H + c) u⟩` with `c = β² + κ²`.

* `core_mem`: the Laguerre functions `r^ν e^{−pr} P`, `P` a polynomial, are in it, for every `p > 0`;
* `gradient_mem`: so are the functions `r^{ν−1} e^{−pr} P` for `ν ≥ 2`, which start one power lower.
  The gradient of an S state is of this kind, with `ν = 2`;
* `core_inner`: `⟨v, w⟩ = ⟨(H + c) v, w⟩_{L²}` for `v` a Laguerre function and `w` any element;
* `core_dense`: **for each single scale `p > 0`** the Laguerre functions are dense in it, in the
  energy norm. No extra generator is needed for density.

Archimedean step: T3 core_dense
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- **Density of the Laguerre functions** of any one scale `p > 0`, in the energy norm. -/
theorem core_dense (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) :
    Dense (coreSpan ℓ β κ hp : Set (formSpace ℓ β κ)) := by
  have hs : Function.Surjective (change (ℓ := ℓ) (β := 0) hp.ne' β κ) := fun w =>
    ⟨change hκ 0 p w, change_change hκ hp.ne' 0 w⟩
  have h := hs.denseRange.dense_image (change (ℓ := ℓ) (β := 0) hp.ne' β κ).continuous
    (coreSpan_dense_zero (ℓ := ℓ) hp)
  refine h.mono ?_
  rintro _ ⟨w, hw, rfl⟩
  have : (coreSpan ℓ 0 p hp).map (change (ℓ := ℓ) (β := 0) hp.ne' β κ).toLinearMap
      ≤ coreSpan ℓ β κ hp := by
    rw [coreSpan, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, ⟨P, rfl⟩, rfl⟩
    exact Submodule.subset_span ⟨P, (change_core hp.ne' β κ hp P).symm⟩
  exact this ⟨w, hw, rfl⟩

end QOU.Transcendental.Observations.CoulombFormDomain
