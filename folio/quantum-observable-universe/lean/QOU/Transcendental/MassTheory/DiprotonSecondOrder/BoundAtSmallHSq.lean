import QOU.Transcendental.MassTheory.DiprotonSecondOrder.BindingNegativeOfPosResponse
import QOU.Transcendental.MassTheory.DiprotonSecondOrder

/-!
# `DiprotonSecondOrder`, step 5 of 6: `bound_at_small_h_sq`

Split from `QOU.Transcendental.MassTheory.DiprotonSecondOrder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bound_at_small_h_sq
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection

open QOU.Mass.GammaGammaVertexOrder

/-- **On the arc's own interval.** For `h² ≤ 1/10` — which `1 < q ≤ 23/20` guarantees
(`h_sq_le_of_q_le`, step 4) and the proton pin satisfies with `h² ≈ 0.0437` — the magnitude
is at most `α·r/10`. With `α = 𝔈₀^full ≈ 4.23` MeV and a response of order `10⁻²`, that is a
keV-scale ceiling derived rather than observed. -/
theorem bound_at_small_h_sq {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0)
    (hsmall : h ^ 2 ≤ 1 / 10) :
    |-α * Real.log (1 + h ^ 2 * r)| ≤ α * r / 10 := by
  have hub := (binding_magnitude_second_order hα hr hh).2
  have hαr : 0 ≤ α * r := (mul_pos hα hr).le
  have : α * (h ^ 2 * r) ≤ α * r / 10 :=
    calc α * (h ^ 2 * r) = (α * r) * h ^ 2 := by ring
      _ ≤ (α * r) * (1 / 10) := mul_le_mul_of_nonneg_left hsmall hαr
      _ = α * r / 10 := by ring
  linarith

end QOU.Mass.DiprotonSecondOrder
