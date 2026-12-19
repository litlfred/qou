import QOU.Core.BetheLogSeriesAlgebra
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# 1S / nS Bethe-log series: the definitions

The archimedean objects of the hydrogen Bethe-log series: the polynomial integrand of `r_N`, the
1S terms `f1S`, `g1S`, `gq`, the logarithmic primitive `J`, the chart `T(y) = artanh y`, the
comparison term `psi`, and the scaled small-`y` mass `Gs`.

Each result about them is its own module under `QOU/Transcendental/Observations/BetheLogSeries/`,
one archimedean statement per module (transcendental per-theorem strangler, owner card
2026-12-19 "Split everything now"). The ring lemmas are in `QOU.Core.BetheLogSeriesAlgebra`.
The headline result is `one_s_series_identity`
(`BetheLogSeries/OneSSeriesIdentity.lean`): the `ε → 0` limit of the 1S series.
-/

namespace QOU.Observations.BetheLogSeries

open Real

/-- The polynomial integrand of `r_N` after `t = u/(1-u)`. -/
noncomputable def rIntegrand (N : ℕ) (u : ℝ) : ℝ :=
  N * ∑ i ∈ Finset.range (2 * N - 1), u ^ i
    - ∑ j ∈ Finset.range (N - 1),
        ((N.choose j * (N - 1).choose j : ℕ) : ℝ) * (u ^ (2 * j + 1) * (1 - u) ^ (2 * N - 3 - 2 * j))

/-- `f_{n+2}(y)/y` for 1S, written with `q(y) = ((1-y)/(1+y))²`. -/
noncomputable def f1S (n : ℕ) (y : ℝ) : ℝ :=
  16 * ((n + 2) / (n + 2 - y)) * (1 - y ^ 2) * ((1 - y) / (1 + y)) ^ (2 * n)
    * (y ^ 2 - 2 * (n + 2) * y + 1) / (1 + y) ^ 8

/-- `J m a = Σ_{i<m} (−a)^{m−1−i}/(i+1) + (−a)^m ln((1+a)/a)`. -/
noncomputable def J (m : ℕ) (a : ℝ) : ℝ :=
  ∑ i ∈ Finset.range m, (-a) ^ (m - 1 - i) / (i + 1) + (-a) ^ m * Real.log ((1 + a) / a)

/-- `f_k(y)/y` for 1S with `k = n + 2`. -/
noncomputable def g1S (n : ℕ) (y : ℝ) : ℝ :=
  16 * (n + 2) * (1 - y) ^ (2 * n + 1) * (y ^ 2 - 2 * (n + 2) * y + 1)
    / ((1 + y) ^ (2 * n + 7) * (n + 2 - y))

/-- `G(t) = 2 − 2e^{−4t} + 8t e^{−4t} = ∫₀ᵗ 16 e^{−4s}(1 − 2s) ds`, the scaled small-`y` mass. -/
noncomputable def Gs (t : ℝ) : ℝ := 2 - 2 * exp (-4 * t) + 8 * t * exp (-4 * t)

/-- `T(y) = (ln(1+y) − ln(1−y))/2`, so `q = ((1−y)/(1+y))² = e^{−4T}` and `T' = 1/(1−y²)`. -/
noncomputable def T (y : ℝ) : ℝ := (log (1 + y) - log (1 - y)) / 2

/-- The comparison term `16 q^k (1 − 2kT)/(1 − y²)`, written with `q^k = e^{−4kT}`. -/
noncomputable def psi (k : ℝ) (y : ℝ) : ℝ :=
  16 * exp (-4 * (k * T y)) * (1 - 2 * (k * T y)) / (1 - y ^ 2)

/-- `q(y) = ((1−y)/(1+y))²`. -/
noncomputable def qq (y : ℝ) : ℝ := ((1 - y) / (1 + y)) ^ 2

/-- The 1S term `g_k(y) = 16 q^k k (1 + y² − 2ky)/((1 − y²)³ (k − y))`. -/
noncomputable def gq (k : ℕ) (y : ℝ) : ℝ :=
  16 * qq y ^ k * k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 3 * (k - y))

end QOU.Observations.BetheLogSeries
