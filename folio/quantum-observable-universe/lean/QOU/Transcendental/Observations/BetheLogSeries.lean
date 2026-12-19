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
import Mathlib.RingTheory.Algebraic.Defs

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

/-! ### Exact terms of each level: rational part and log coefficient

`I1S_closed` puts every `I_k` (`k = n + 2`) in `ℚ + ℚ·ln r_k` with `r_k = (2n+4)/(n+1) = 2k/(k−1)`.
`aRat n` is the rational part, `bLog n` the coefficient of `ln r_k`, both read off `I1S_closed` and `J`. -/

/-- `α_n = (n+1)/(n+3)`, the shift in `I1S_closed`. -/
def alphaQ (n : ℕ) : ℚ := (n + 1) / (n + 3)

/-- The log argument `r_k = (2n+4)/(n+1) = (1 + α_n)/α_n`. -/
def rArg (n : ℕ) : ℚ := (2 * n + 4) / (n + 1)

/-- The coefficient of `ln r_k` in `I_k`. -/
def bLog (n : ℕ) : ℚ :=
  (n + 2) * ∑ j ∈ Finset.range 4, (Nat.choose 3 j : ℚ) *
    (alphaQ n * (alphaQ n - 1) * (-alphaQ n) ^ (2 * n + 1 + j))

/-- The rational part of `I_k`. -/
def aRat (n : ℕ) : ℚ :=
  (n + 2) * ∑ j ∈ Finset.range 4, (Nat.choose 3 j : ℚ) *
    (1 / ((2 * n + 1 + j : ℕ) + 2 : ℚ) - alphaQ n / ((2 * n + 1 + j : ℕ) + 1 : ℚ)
      + alphaQ n * (alphaQ n - 1) * ∑ i ∈ Finset.range (2 * n + 1 + j),
          (-alphaQ n) ^ (2 * n + 1 + j - 1 - i) / (i + 1))

/-- **Baker's theorem, rational-coefficient case** (A. Baker, *Linear forms in the logarithms of
algebraic numbers I*, Mathematika 13 (1966) 204–216), as a class: a rational number plus a
nonzero `ℚ`-linear combination of logarithms of positive rationals is transcendental. Not in
Mathlib; no instance is given here. For positive rational arguments the combination equals
`(1/D)·ln R` with `R` rational, so Hermite–Lindemann already implies this case. -/
class BakerRationalLogs : Prop where
  transcendental : ∀ (b0 : ℚ) (s : Finset ℕ) (b α : ℕ → ℚ), (∀ i ∈ s, 0 < α i) →
    (∑ i ∈ s, (b i : ℝ) * Real.log (α i)) ≠ 0 →
    Transcendental ℚ ((b0 : ℝ) + ∑ i ∈ s, (b i : ℝ) * Real.log (α i))

end QOU.Observations.BetheLogSeries
