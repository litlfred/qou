import QOU.Core.B3AggSecantCharacterisation

/-!
# The power-law reading of the 3-body cumulant (real-exponent step)

Split from `QOU.Core.B3AggSecantCharacterisation` (strangler): the algebraic
statement `b3Agg_pos_iff_scale_gt_three` stays in Core over a plain scale `c`;
only the passage from the real power `3 ^ p` to the exponent `p` uses
`Real.rpow`, so it lives behind the archimedean cut.

Archimedean step: T1 b3Agg_pos_iff_exponent_gt_one (the real-index power `3 ^ (p : ℝ)`)
-/

namespace QOU.MassTheory.B3AggSecant

open QOU.MassTheory.B3AggSecant

/-- **The power-law reading.** A `p`-homogeneous aggregator scales by `3 ^ p`, so
`b₃ > 0` iff `p > 1`: the assembly must be *superlinear* in the bond count.
`p = 1` is additive superposition and gives exactly zero; `p < 1` — which is
where a concave law such as a logarithm sits — gives a negative cumulant.

So the open question "why should the aggregator curve upward?" becomes the
sharper and more answerable "**is the assembly law superlinear in the bond
count, and why?**" That is a question about scaling, which the framework can in
principle settle without reference to the measured sign. -/
theorem b3Agg_pos_iff_exponent_gt_one (Φ : ℝ → ℝ) {g p : ℝ}
    (hhom : Φ (3 * g) = (3:ℝ) ^ (p : ℝ) * Φ g) (hpos : 0 < Φ g) :
    0 < b3Agg Φ g ↔ 1 < p := by
  rw [b3Agg_pos_iff_scale_gt_three Φ hhom hpos]
  constructor
  · intro h
    have : (3:ℝ) ^ (1:ℝ) < (3:ℝ) ^ p := by rwa [Real.rpow_one]
    exact (Real.rpow_lt_rpow_left_iff (by norm_num : (1:ℝ) < 3)).mp this
  · intro h
    have : (3:ℝ) ^ (1:ℝ) < (3:ℝ) ^ p :=
      (Real.rpow_lt_rpow_left_iff (by norm_num : (1:ℝ) < 3)).mpr h
    rwa [Real.rpow_one] at this

end QOU.MassTheory.B3AggSecant
