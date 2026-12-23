/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.ZeroStretch
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# Stretching the closing squares

The squares of `GeomBraid.sLink` (`QOU/BraidsAndKnots/GenBraid/ZeroStretch.lean`) at stretch `t m`,
`t ∈ [0, 1]`, have vertices affine in `t`, and form a link at every `t`. So the unstretched and the
stretched links are Δ-equivalent.

## What is a THEOREM here

* `GeomBraid.deltaEquiv_sLink` — the links of squares at stretch `0` and at stretch `m`.

Archimedean step: T3 deltaEquiv_sLink
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

/-- **Stretching the squares is a Δ-equivalence.** -/
theorem deltaEquiv_sLink {k : ℕ} (A : Fin k → ℝ) (hA : Function.Injective A) {e : ℝ}
    (he : 0 < e) (heA : ∀ i, e < A i) {m : ℝ} (hm : 0 ≤ m) :
    DeltaEquiv (sLink A hA le_rfl he heA) (sLink A hA hm he heA) := by
  have hnn : ∀ t : unitInterval, 0 ≤ t.1 * m := fun t => mul_nonneg t.2.1 hm
  have hV : ∀ i, Continuous fun t : unitInterval => sVerts (t.1 * m) e (A i) := by
    intro i
    refine continuous_pi fun j => continuous_pi fun c => ?_
    fin_cases j <;> fin_cases c <;> simp [sVerts, sRect] <;> fun_prop
  refine PolygonalLink.deltaEquiv_of_preconnected (N := fun _ : Fin k => 3)
    (fun t i => sVerts (t.1 * m) e (A i)) hV
    (fun t => ⟨sLink A hA (hnn t) he heA, rfl, fun _ => rfl⟩) 0 1
    ⟨rfl, fun i => ?_⟩ ⟨rfl, fun i => ?_⟩
  · show polyOf ℝ (sVerts 0 e (A i)) = polyOf ℝ (sVerts ((0 : unitInterval).1 * m) e (A i))
    simp
  · show polyOf ℝ (sVerts m e (A i)) = polyOf ℝ (sVerts ((1 : unitInterval).1 * m) e (A i))
    simp

end GeomBraid

end QOU.MathlibExt.PL
