import QOU.Transcendental.MassTheory.DiprotonSecondOrder.LeLogOneAdd
import QOU.Transcendental.MassTheory.DiprotonSecondOrder

/-!
# `DiprotonSecondOrder`, step 3 of 6: `binding_magnitude_second_order`

Split from `QOU.Transcendental.MassTheory.DiprotonSecondOrder` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 binding_magnitude_second_order
-/

namespace QOU.Mass.DiprotonSecondOrder

open QOU.Mass.GammaGammaWordSelection

open QOU.Mass.GammaGammaVertexOrder

/-- **The headline: the binding magnitude is `Θ(h²)`.** With a positive scale `α`, a
non-zero deformation `h`, and a positive relative response `r`, the magnitude of
`B = −α·log(1 + h²r)` satisfies

    α·h²r / (1 + h²r)  ≤  |B|  ≤  α·h²r.

Both bounds carry `h²`, so the magnitude is exactly second order in the deformation — the
structural reason a γγ-selected interface bond moves a binding by keV rather than MeV, given
an `α` of a few MeV. No constant is chosen anywhere. -/
theorem binding_magnitude_second_order {α h r : ℝ} (hα : 0 < α) (hr : 0 < r) (hh : h ≠ 0) :
    α * (h ^ 2 * r) / (1 + h ^ 2 * r) ≤ |-α * Real.log (1 + h ^ 2 * r)| ∧
      |-α * Real.log (1 + h ^ 2 * r)| ≤ α * (h ^ 2 * r) := by
  have hh2 : 0 < h ^ 2 := by positivity
  have hx : 0 < h ^ 2 * r := by positivity
  have hx1 : -1 < h ^ 2 * r := by linarith
  have hden : (0:ℝ) < 1 + h ^ 2 * r := by linarith
  have hlogpos : 0 < Real.log (1 + h ^ 2 * r) := Real.log_pos (by linarith)
  have habs : |-α * Real.log (1 + h ^ 2 * r)| = α * Real.log (1 + h ^ 2 * r) := by
    rw [abs_of_neg (by nlinarith)]
    ring
  rw [habs]
  refine ⟨?_, ?_⟩
  · have hlow := le_log_one_add hx1
    rw [div_le_iff₀ hden] at *
    nlinarith [hlow, hα.le]
  · have hup := log_one_add_le hx1
    nlinarith [hup, hα.le]

end QOU.Mass.DiprotonSecondOrder
