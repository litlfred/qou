import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.ContinuousOnPoint
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableRect

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integrable_pull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integrable_pull`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics.S3

namespace QOU.TripleLinking

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E'] [NormedSpace ℝ E']

variable [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']

section Homotopy

variable {a b : ℝ} {x : ℝ → E} {y : ℝ → E'} {Φ : ℝ × E × E' → E3} (hx : TorusLoop a x) (hy : TorusLoop b y) (hΦ : ContDiff ℝ 2 Φ)

include hx hy

variable (h0 : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, Φ (τ, x s, y t) ≠ 0)

include hΦ h0

lemma integrable_pull {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) :
    Integrable (fun c : ℝ × ℝ => pull Φ (τ, x c.1, y c.2) (inU (deriv x c.1)) (inV (deriv y c.2))) (rectMeas a b) := by
  have c1 : Continuous fun q : (ℝ × ℝ) × E × E' => (((τ, q.1), q.2) : (ℝ × ℝ × ℝ) × E × E') := by fun_prop
  refine integrable_rect hx hy (G := fun q => pull Φ (τ, x q.1.1, y q.1.2) (inU q.2.1) (inV q.2.2)) ?_
  refine continuousOn_pull_comp hΦ (P := fun q : (ℝ × ℝ) × E × E' => (τ, x q.1.1, y q.1.2))
    ((continuousOn_point hx hy).comp c1.continuousOn fun q hq => ⟨⟨hτ, hq.1⟩, mem_univ _⟩)
    (by unfold inU; fun_prop : Continuous fun q : (ℝ × ℝ) × E × E' => (inU q.2.1 : ℝ × E × E')).continuousOn
    (by unfold inV; fun_prop : Continuous fun q : (ℝ × ℝ) × E × E' => (inV q.2.2 : ℝ × E × E')).continuousOn
    fun q hq => h0 _ hτ _ hq.1.1 _ hq.1.2

end Homotopy

end QOU.TripleLinking
