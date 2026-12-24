import QOU.Core.TwistFillingNZAlgebra

/-!
# The filling map as a contraction, with the analytic input as two hypotheses

Moved out of `QOU.Transcendental.TwistFillingNZ` by the per-theorem strangler. The filling map
`T(x) = (c − φ x)/(k + i)` is stated for an ARBITRARY constant `c : ℂ` and nonlinear part
`φ : ℂ → ℂ`. The two archimedean inputs are hypotheses of the lemmas, not statements here:

* `hc`  : `‖c − φ x‖ ≤ 7` on the ball `‖x‖ ≤ 1/4`   (in the module: `norm_two_pi_I_sub_le`);
* `hφ`  : `φ` is `1/4`-Lipschitz on that ball           (in the module: `phi_lipschitz`).

With `800 ≤ k² + 1` the map sends the ball to itself and is `1/2`-Lipschitz there. No limit,
exponential, logarithm or `π`. The fixed point (completeness of `ℂ`) is the single archimedean
statement, in `QOU.Transcendental.BraidKnotOctonion.FillingFixedPoint`.

Sorry-free, axiom-free, no empirical input.
-/

set_option autoImplicit false

namespace QOU.Core.FillingContraction

open Complex

/-- The filling map for constant `c` and nonlinear part `φ`. -/
noncomputable def fillGen (c : ℂ) (φ : ℂ → ℂ) (k : ℤ) (x : ℂ) : ℂ := (c - φ x) / ((k : ℂ) + I)

theorem fillGen_maps {c : ℂ} {φ : ℂ → ℂ} (hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖c - φ x‖ ≤ 7) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) {x : ℂ} (hx : ‖x‖ ≤ 1 / 4) :
    ‖fillGen c φ k x‖ ≤ 1 / 4 := by
  unfold fillGen
  have hK := QOU.Transcendental.TwistFillingNZ.norm_k_add_I_ge hk
  rw [norm_div, div_le_iff₀ (by linarith)]
  have := hc x hx
  linarith

theorem fillGen_lipschitz {c : ℂ} {φ : ℂ → ℂ}
    (hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖φ y - φ x‖ ≤ 1 / 4 * ‖y - x‖) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) {x y : ℂ} (hx : ‖x‖ ≤ 1 / 4) (hy : ‖y‖ ≤ 1 / 4) :
    ‖fillGen c φ k y - fillGen c φ k x‖ ≤ 1 / 2 * ‖y - x‖ := by
  unfold fillGen
  have hK := QOU.Transcendental.TwistFillingNZ.norm_k_add_I_ge hk
  have hne : (k : ℂ) + I ≠ 0 := by intro h; rw [h, norm_zero] at hK; linarith
  rw [div_sub_div_same, norm_div, show c - φ y - (c - φ x) = -(φ y - φ x) by ring, norm_neg,
    div_le_iff₀ (by linarith)]
  have := hφ x y hx hy
  nlinarith [norm_nonneg (y - x)]

end QOU.Core.FillingContraction
