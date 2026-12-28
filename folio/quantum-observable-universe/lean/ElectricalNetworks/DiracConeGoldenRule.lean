import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Golden-rule step of the Dirac-cone conductivity

Preregistered derivation, per cone, at zero temperature and zero chemical potential.
The premises are the physics; the algebra from them to `16 ħ σ = e²` is proved.

* `hm`: the interband matrix element amplitude `m` of the perturbation
  `(e v E₀/ω) σₓ / 2` satisfies `2 ω m = e v E₀` (squared and multiplied by
  `sin²θ` under the angle integral).
* `hA`: the angular integral `∫₀^{2π} sin²θ dθ` equals `p` (the circle constant;
  `QOU.Transcendental.Electrical.DiracConeKuboIntegral.angular_integral_sin_sq`).
* `hJ`: the radial delta, `∫ k δ(ħ(2 v k − ω)) dk = ω / (4 ħ v²)`, written
  division-free as `4 ħ v² J = ω`.
* `hP`: the absorbed power `P = ħω · (2p/ħ) · m² · (1/(4p²)) · A · J`, multiplied
  by `4 p² ħ`.
* `hσ`: the conductivity is defined by `P = σ E₀² / 2`.

The conclusion `16 ħ σ = e²` is the per-cone value; four cones give
`DiracConeKubo`. The premises `hm`, `hJ`, `hP` are the golden rule, the linear
dispersion and the delta resolution; they are assumed here, not derived.
-/

namespace MathlibExt.Electrical.DiracConeGoldenRule

variable {R : Type*} [CommRing R] [IsDomain R]

theorem per_cone (e v E₀ ω ħ p m A J P σ : R)
    (h2ne : (2 : R) ≠ 0) (hp : p ≠ 0) (hħ : ħ ≠ 0) (hv : v ≠ 0) (hE : E₀ ≠ 0)
    (hm : 2 * ω * m = e * v * E₀) (hA : A = p) (hJ : 4 * ħ * v ^ 2 * J = ω)
    (hP : 4 * p ^ 2 * ħ * P = ħ * ω * (2 * p) * m ^ 2 * A * J)
    (hσ : 2 * P = σ * E₀ ^ 2) :
    16 * ħ * σ = e ^ 2 := by
  subst hA
  -- 2P = ω m² J
  have h1 : 2 * P = ω * m ^ 2 * J := by
    have : (2 * A ^ 2 * ħ) * (2 * P) = (2 * A ^ 2 * ħ) * (ω * m ^ 2 * J) := by
      linear_combination hP
    exact mul_left_cancel₀ (by simp [hp, hħ, h2ne]) this
  -- 16 ħ v² σ E₀² = e² v² E₀²
  have h2 : (v ^ 2 * E₀ ^ 2) * (16 * ħ * σ) = (v ^ 2 * E₀ ^ 2) * e ^ 2 := by
    linear_combination (-(16 * ħ * v ^ 2)) * hσ + (16 * ħ * v ^ 2) * h1
      + (4 * ω * m ^ 2) * hJ + (2 * ω * m + e * v * E₀) * hm
  exact mul_left_cancel₀ (mul_ne_zero (pow_ne_zero 2 hv) (pow_ne_zero 2 hE)) h2

end MathlibExt.Electrical.DiracConeGoldenRule
