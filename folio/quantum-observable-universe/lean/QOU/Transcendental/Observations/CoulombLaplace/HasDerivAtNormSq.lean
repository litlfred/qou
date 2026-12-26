import QOU.Transcendental.Observations.CoulombLaplace.Extend

/-!
# CoulombLaplace: `hasDerivAt_normSq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 hasDerivAt_normSq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

variable {ℓ : ℕ} {b Λ : ℝ}

/-- Derivative of `|F|²` along a path. -/
theorem hasDerivAt_normSq {γ : ℝ → ℂ} {γ' : ℂ} {t : ℝ} (hγ : HasDerivAt γ γ' t)
    (h0 : 0 < (γ t).re) (k : ℕ) :
    HasDerivAt (fun t => ‖lapl u k (γ t)‖ ^ 2)
      (2 * (star (lapl u k (γ t)) * (-lapl u (k + 1) (γ t) * γ')).re) t := by
  have h1 : HasDerivAt (fun t => lapl u k (γ t)) (-lapl u (k + 1) (γ t) * γ') t :=
    (hasDerivAt_F u k h0).comp t hγ
  have h2 := h1.norm_sq
  convert h2 using 2
  simp [mul_comm]

end QOU.Transcendental.Observations.CoulombLaplace
