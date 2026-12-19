import QOU.Transcendental.MassTheory.MobiusMutualChannel.Nrm3Sq
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 13 of 25: `gaussIntegrand_le_mutualIntegrand`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gaussIntegrand_le_mutualIntegrand
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace MobiusMutualChannel
variable {M : Type*}

/-- **The pointwise domination.**

    `|det(a,b,c)| / ‖c‖³ ≤ ‖a‖‖b‖ / ‖c‖²`. This is the whole geometric content
    of the link bound: one power of `‖c‖` from the determinant estimate cancels
    against the cube in the Gauss kernel, leaving precisely the inverse-square
    Möbius kernel that §7 and §8 force by symmetry.

    It is **proved**, not assumed — `four_pi_abs_lk_le_energy` below takes the
    domination as a hypothesis because it is stated over an abstract parameter
    domain, and this is what discharges it in the concrete ℝ³ case. -/
theorem gaussIntegrand_le_mutualIntegrand
    (a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃ : ℝ) (hc : 0 < nrm3 c₁ c₂ c₃) :
    |det3 a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃| / nrm3 c₁ c₂ c₃ ^ 3
      ≤ nrm3 a₁ a₂ a₃ * nrm3 b₁ b₂ b₃ / nrm3 c₁ c₂ c₃ ^ 2 := by
  /- **`|det3| ≤ ‖a‖ ‖b‖ ‖c‖`.** -/
  have abs_det3_le (a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃ : ℝ) :
      |det3 a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃|
        ≤ nrm3 a₁ a₂ a₃ * nrm3 b₁ b₂ b₃ * nrm3 c₁ c₂ c₃ := by
    have hprod : nrm3 a₁ a₂ a₃ * nrm3 b₁ b₂ b₃ * nrm3 c₁ c₂ c₃
        = Real.sqrt ((a₁ ^ 2 + a₂ ^ 2 + a₃ ^ 2) * (b₁ ^ 2 + b₂ ^ 2 + b₃ ^ 2)
            * (c₁ ^ 2 + c₂ ^ 2 + c₃ ^ 2)) := by
      unfold nrm3
      rw [← Real.sqrt_mul (by positivity), ← Real.sqrt_mul (by positivity)]
    rw [hprod, ← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (det3_sq_le a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃)
  have hle := abs_det3_le a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃
  calc |det3 a₁ a₂ a₃ b₁ b₂ b₃ c₁ c₂ c₃| / nrm3 c₁ c₂ c₃ ^ 3
      ≤ (nrm3 a₁ a₂ a₃ * nrm3 b₁ b₂ b₃ * nrm3 c₁ c₂ c₃) / nrm3 c₁ c₂ c₃ ^ 3 := by
        gcongr
    _ = nrm3 a₁ a₂ a₃ * nrm3 b₁ b₂ b₃ / nrm3 c₁ c₂ c₃ ^ 2 := by
        field_simp

/-! ### §9c  The link version of Theorem D -/


end MobiusMutualChannel

end QOU
