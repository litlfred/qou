import QOU.Transcendental.Nuclear.FiveTwoPairSaddle.ArgMemNonneg

/-!
# `FiveTwoPairSaddle`, step 6 of 13: `abs_arg_lt_of_re_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoPairSaddle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoPairSaddle.lean`.

Archimedean step: T3 abs_arg_lt_of_re_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Complex Real QOU.MathlibExt

/-- `|arg z| < π/2` whenever `Re z > 0` — the shape regime 3 needs, where the
`π/2` comes from `Re(x·y) ≤ 0` rather than from a sign of an imaginary part. -/
theorem abs_arg_lt_of_re_pos {z : ℂ} (h : 0 < z.re) : |z.arg| < Real.pi / 2 :=
  Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl h)

end QOU.QBeta.FiveTwoDeformedSaddle
