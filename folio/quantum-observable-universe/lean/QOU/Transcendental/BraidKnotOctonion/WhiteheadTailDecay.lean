import QOU.Core.WhiteheadWindowAlgebra
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.FunctionalNearSaddleGe

/-!
# Whitehead tail decay (vdV Lemma 2b, quantitative) — bean qou-vy77

Quadratic decay of the van der Veen functional
`g(u,v) = clausen u + 2 clausen v − 2 clausen(u+v)` away from its saddle
`(π, π/2)`, by two one-dimensional monotone-split bricks.

The earlier steps of this file are a chain of modules under `WhiteheadTailDecay/`, one
archimedean step each (issue #12834).

Archimedean step: T3 functional_centre_ge
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume QOU.Core.WhiteheadWindowAlgebra

/-- **Saddle Lipschitz brick.** `g(u₀,v₀) ≥ 4·clausen(π/2) − 8π/N` at the grid saddle. -/
theorem functional_centre_ge {N : ℕ} (hN : 24 ≤ N) :
    4 * clausen (π / 2) - 8 * (π / N)
      ≤ whiteheadFunctional2 (2 * (((N / 2 : ℕ) : ℝ) * (π / N)))
          (2 * (((N / 4 : ℕ) : ℝ) * (π / N))) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN24 : (24 : ℝ) ≤ N := by exact_mod_cast hN
  have hh12 : π / N ≤ π / 24 := by
    rw [div_le_div_iff₀ hNpos (by norm_num)]; nlinarith
  have hn0 : |((N / 2 : ℕ) : ℝ) - N / 2| ≤ 1 := by
    have h := abs_mul_div_sub_le (R := ℝ) (m := 2) (by norm_num) N
    push_cast at h
    rw [abs_le] at h ⊢
    constructor <;> linarith [h.1, h.2]
  have hk0 : |((N / 4 : ℕ) : ℝ) - N / 4| ≤ 1 := by
    have h := abs_mul_div_sub_le (R := ℝ) (m := 4) (by norm_num) N
    push_cast at h
    rw [abs_le] at h ⊢
    constructor <;> linarith [h.1, h.2]
  refine functional_near_saddle_ge (by positivity) hh12 ?_ ?_
  · have : 2 * (((N / 2 : ℕ) : ℝ) * (π / N)) - π = 2 * (π / N) * (((N / 2 : ℕ) : ℝ) - N / 2) := by
      field_simp; try ring
    rw [this, abs_mul, abs_of_pos (by positivity)]
    nlinarith [div_pos hpi hNpos]
  · have : 2 * (((N / 4 : ℕ) : ℝ) * (π / N)) - π / 2 = 2 * (π / N) * (((N / 4 : ℕ) : ℝ) - N / 4) := by
      field_simp; try ring
    rw [this, abs_mul, abs_of_pos (by positivity)]
    nlinarith [div_pos hpi hNpos]

end QOU.Knot.WhiteheadInner
