import Mathlib.Data.Real.Sqrt
import QOU.Core.EuclideanSqrt

/-!
# QOU.Transcendental.Realisation.RealSqrt — `ℝ` is Euclidean through `Real.sqrt`

The real place (tiny-Transcendental layout, owner card 2026-12-04): Mathlib's `Real.sqrt` is the
chosen root of `QOU.Core.EuclideanSqrt ℝ`. A square root is algebraic, so this is not a naming
bridge to a period or an exponential period; it is the completeness of `ℝ` used once, beside
`CutRealisation`. With it every Core statement over a Euclidean ordered
field (the Hecke / Temperley–Lieb / Young orthogonal forms, bean `qou-tnz3`) reads at `K = ℝ`
with Hoefsmit's `b = Real.sqrt |aa′ + 1|`, exactly as `computations/hoefsmit_mpmath.py` writes it.

Archimedean step: T2 instEuclideanSqrtReal (a nonnegative real has a square root: completeness
of `ℝ`; the algebraic content needs only a real-closed field).
-/

namespace QOU.Transcendental.Realisation.RealSqrt

/-- `ℝ` with `Real.sqrt` as its chosen square root. -/
noncomputable instance instEuclideanSqrtReal : QOU.Core.EuclideanSqrt ℝ where
  sqrt := Real.sqrt
  sq_sqrt h := Real.sq_sqrt h
  sqrt_nonneg := Real.sqrt_nonneg

end QOU.Transcendental.Realisation.RealSqrt
