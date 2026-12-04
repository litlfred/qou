import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import QCalculus.FaddeevStripGrowthFKV
import QOU.Transcendental.QCalculus.FaddeevPhiStripGrowth

/-!
# Constructing `StripGrowthComparable` from the FKV eq-22 compact bound

Pure algebraic/norm box-reduction constructor (`0` `Complex.exp`, `0` `Real.pi`,
`0` `QOU/Transcendental/` imports): derives `StripGrowthComparable Ψ Φ` for any
reference `Ψ : ℂ → ℂ` from periodicity of `Φ/Ψ` under an `ℝ`-basis of `ℂ`, the
compact-ball two-sided FKV eq-22 ratio bound, and zero inclusion `Ψ z = 0 → Φ z = 0`.

-- Ref: [faddeev-kashaev-volkov2000] https://arxiv.org/abs/hep-th/0006156 (§6, eqs 21-22)
-/

namespace QOU.QBeta.FaddeevStripGrowthConstructor

open Module

/-- **`StripGrowthComparable` from the FKV eq-22 compact bound + zero inclusion.** -/
theorem stripGrowthComparable_of_periodic_fkvBound {Ψ Φ : ℂ → ℂ}
    {bas : Basis (Fin 2) ℝ ℂ} {C : ℝ} (hC : 0 < C)
    (hper : ∀ (i : Fin 2) (z : ℂ),
      (Φ (z + bas i) / Ψ (z + bas i)) = Φ z / Ψ z)
    (hballU : ∀ w : ℂ, ‖w‖ ≤ ‖bas 0‖ + ‖bas 1‖ → ‖Φ w / Ψ w‖ ≤ C)
    (hballL : ∀ w : ℂ, ‖w‖ ≤ ‖bas 0‖ + ‖bas 1‖ → 1 / C ≤ ‖Φ w / Ψ w‖)
    (hDiv : ∀ z : ℂ, Ψ z = 0 → Φ z = 0) :
    StripGrowthComparable Ψ Φ := by
  refine ⟨C, hC, fun z => ?_⟩
  by_cases hz : Ψ z = 0
  · rw [hz, hDiv z hz]
    simp
  · exact FaddeevStripGrowthFKV.comparable_shape_of_periodic_ballBound
      hC hper hballU hballL hz

end QOU.QBeta.FaddeevStripGrowthConstructor
