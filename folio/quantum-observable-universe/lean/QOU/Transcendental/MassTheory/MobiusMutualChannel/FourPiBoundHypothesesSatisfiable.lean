import QOU.Transcendental.MassTheory.MobiusMutualChannel.NoPositiveUniformMutualLowerBound
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 18 of 25: `four_pi_bound_hypotheses_satisfiable`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 four_pi_bound_hypotheses_satisfiable
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **The hypotheses are satisfiable with a nonzero linking number.**

    A one-point parameter domain with `I = evaluation` is monotone and odd, and
    the constant integrands `gauss = energy = 4π` satisfy the domination. The
    resulting `lk` is `1`. -/
theorem four_pi_bound_hypotheses_satisfiable :
    ∃ (I : (Unit → ℝ) → ℝ) (gauss energy : Unit → ℝ) (lk : ℝ),
      lk ≠ 0 ∧
      (∀ f g : Unit → ℝ, (∀ x, f x ≤ g x) → I f ≤ I g) ∧
      (∀ f : Unit → ℝ, I (fun x => -f x) = - I f) ∧
      I gauss = 4 * Real.pi * lk ∧
      (∀ x, |gauss x| ≤ energy x) := by
  refine ⟨fun f => f (), fun _ => 4 * Real.pi, fun _ => 4 * Real.pi, 1,
    one_ne_zero, fun f g h => h (), fun _ => rfl, by ring, fun _ => ?_⟩
  rw [abs_of_pos (by positivity : (0:ℝ) < 4 * Real.pi)]

end MobiusMutualChannel

end QOU
