import QOU.Core.HasseDeltaNegNat
import QOU.Transcendental.Zeta.HasseConvergence.DeltaDef

/-!
# Complex `PowerSequence` realisation of `QOU.Core.HasseDeltaNegNat`

Instantiates `delta_neg_nat_alg`, `delta_neg_nat_stirling_alg`, and `delta_one_alg`
(`QOU.Core.HasseDeltaNegNat`) at the concrete complex `PowerSequence ℂ` instance of
`QOU.Transcendental.Zeta.HasseConvergence.DeltaDef` (bean `qou-tnz0`), preserving the exact
syntactic `HasseConvergence.delta` head for `rw [delta_neg_nat]` callers.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.HasseConvergence

/-- At `s = −m` the forward difference is the rational `d(n, m)` of `MathlibExt.HasseNewtonZeta`. -/
theorem delta_neg_nat (n m : ℕ) :
    delta n (-(m : ℂ)) = (HasseNewton.d n m : ℂ) := by
  simpa [delta] using QOU.Core.HasseDeltaNegNat.delta_neg_nat_alg (R := ℂ) n m

end QOU.Transcendental.Zeta.HasseConvergence

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower

open QOU.Transcendental.Zeta.HasseConvergence

/-- **`Δ_n(−m) = φ_n(m) = (−1)^n n! S(m+1, n+1)`**: at negative integers the Hasse term is the
coefficient sequence of `F_n`. -/
theorem delta_neg_nat (n m : ℕ) :
    delta n (-(m : ℂ)) = (HasseNewton.d n m : ℂ) ∧
      (HasseNewton.d n m : ℂ) =
        (-1 : ℂ) ^ n * (n.factorial : ℂ) * (Nat.stirlingSecond (m + 1) (n + 1) : ℂ) := by
  simpa [delta] using QOU.Core.HasseDeltaNegNat.delta_neg_nat_stirling_alg (R := ℂ) n m

/-- At `s = 1`: `Δ_n(1) = 1 / (n + 1)`. -/
theorem delta_one (n : ℕ) :
    delta n 1 = 1 / ((n : ℂ) + 1) := by
  have h := QOU.Core.HasseDeltaNegNat.delta_one_alg (R := ℂ) n
  simpa [delta] using h

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
