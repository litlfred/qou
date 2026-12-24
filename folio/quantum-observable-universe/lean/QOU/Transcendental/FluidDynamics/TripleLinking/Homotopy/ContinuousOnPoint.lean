import QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy.Defs

/-!
# The degree integral of a map of a torus is a homotopy invariant: `continuousOn_point`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Homotopy`.

Archimedean step: T2 `continuousOn_point`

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

omit [FiniteDimensional ℝ E] [FiniteDimensional ℝ E'] hΦ h0 in
lemma continuousOn_point : ContinuousOn (fun q : (ℝ × ℝ × ℝ) × E × E' => ((q.1.1, x q.1.2.1, y q.1.2.2) : ℝ × E × E'))
    ((Icc 0 1 ×ˢ Icc 0 a ×ˢ Icc 0 b) ×ˢ univ) :=
  (by fun_prop : Continuous fun q : (ℝ × ℝ × ℝ) × E × E' => q.1.1).continuousOn.prodMk
    ((hx.cont.comp (by fun_prop : Continuous fun q : (ℝ × ℝ × ℝ) × E × E' => q.1.2.1).continuousOn fun q hq => hq.1.2.1).prodMk
      (hy.cont.comp (by fun_prop : Continuous fun q : (ℝ × ℝ × ℝ) × E × E' => q.1.2.2).continuousOn fun q hq => hq.1.2.2))

end Homotopy

end QOU.TripleLinking
