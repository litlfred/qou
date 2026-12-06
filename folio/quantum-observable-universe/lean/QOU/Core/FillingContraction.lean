import QOU.Core.TwistFillingNZAlgebra
import Mathlib.Topology.MetricSpace.Contracting

/-!
# The filling map as a contraction, with the analytic input as two hypotheses

Moved out of `QOU.Transcendental.TwistFillingNZ` by the per-theorem strangler. The filling map
`T(x) = (c − φ x)/(k + i)` is stated for an ARBITRARY constant `c : ℂ` and nonlinear part
`φ : ℂ → ℂ`. The two archimedean inputs are hypotheses of the lemmas, not statements here:

* `hc`  : `‖c − φ x‖ ≤ 7` on the ball `‖x‖ ≤ 1/4`   (in the module: `norm_two_pi_I_sub_le`);
* `hφ`  : `φ` is `1/4`-Lipschitz on that ball           (in the module: `phi_lipschitz`).

With `800 ≤ k² + 1` the map sends the ball to itself, is `1/2`-Lipschitz there, and has a fixed
point (contraction on a closed ball of a complete space). No exponential, logarithm or `π`.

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

/-- A fixed point of the filling map in the ball `‖x‖ ≤ 1/4`. -/
theorem exists_fillGen_fixed {c : ℂ} {φ : ℂ → ℂ} (hc : ∀ x : ℂ, ‖x‖ ≤ 1 / 4 → ‖c - φ x‖ ≤ 7)
    (hφ : ∀ x y : ℂ, ‖x‖ ≤ 1 / 4 → ‖y‖ ≤ 1 / 4 → ‖φ y - φ x‖ ≤ 1 / 4 * ‖y - x‖) {k : ℤ}
    (hk : (800 : ℝ) ≤ (k : ℝ) ^ 2 + 1) :
    ∃ x : ℂ, ‖x‖ ≤ 1 / 4 ∧ fillGen c φ k x = x := by
  let S : Set ℂ := Metric.closedBall (0 : ℂ) (1 / 4)
  haveI : IsClosed S := Metric.isClosed_closedBall
  haveI : CompleteSpace S := IsClosed.completeSpace_coe
  haveI : Nonempty S := ⟨⟨0, by simp [S]⟩⟩
  have hS : ∀ p : S, ‖(p : ℂ)‖ ≤ 1 / 4 := fun p => by simpa [S] using p.2
  let f : S → S := fun p => ⟨fillGen c φ k p, by simpa [S] using fillGen_maps hc hk (hS p)⟩
  have hf : ContractingWith (1 / 2 : NNReal) f := by
    refine ⟨by norm_num, ?_⟩
    refine LipschitzWith.of_dist_le_mul fun p q => ?_
    have h := fillGen_lipschitz (c := c) hφ hk (hS q) (hS p)
    have e1 : dist (f p) (f q) = ‖fillGen c φ k p - fillGen c φ k q‖ := by
      rw [Subtype.dist_eq, Complex.dist_eq]
    have e2 : dist p q = ‖(p : ℂ) - q‖ := by rw [Subtype.dist_eq, Complex.dist_eq]
    rw [e1, e2]
    simpa using h
  obtain ⟨p, hp⟩ : ∃ p : S, f p = p :=
    ⟨ContractingWith.fixedPoint f hf, ContractingWith.fixedPoint_isFixedPt hf⟩
  exact ⟨p, hS p, congrArg Subtype.val hp⟩

end QOU.Core.FillingContraction
