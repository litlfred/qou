import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.ContinuousOnPoint
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.IntegrableCube

/-!
# The degree integral of a map of a torus is a homotopy invariant: `integrable_dpull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `integrable_dpull`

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

lemma integrable_dpull {f g h : E × E' → ℝ × E × E'} (hf : Continuous f) (hg : Continuous g) (hh : Continuous h) :
    Integrable (fun q : ℝ × ℝ × ℝ => dpull Φ (q.1, x q.2.1, y q.2.2) (f (deriv x q.2.1, deriv y q.2.2))
      (g (deriv x q.2.1, deriv y q.2.2)) (h (deriv x q.2.1, deriv y q.2.2))) (cubeMeas a b) :=
  integrable_cube hx hy (G := fun q => dpull Φ (q.1.1, x q.1.2.1, y q.1.2.2) (f q.2) (g q.2) (h q.2))
    (continuousOn_dpull_comp hΦ (P := fun q : (ℝ × ℝ × ℝ) × E × E' => (q.1.1, x q.1.2.1, y q.1.2.2)) (continuousOn_point hx hy)
      (hf.comp continuous_snd).continuousOn (hg.comp continuous_snd).continuousOn (hh.comp continuous_snd).continuousOn
      fun q hq => h0 _ hq.1.1 _ hq.1.2.1 _ hq.1.2.2)

end Homotopy

end QOU.TripleLinking
