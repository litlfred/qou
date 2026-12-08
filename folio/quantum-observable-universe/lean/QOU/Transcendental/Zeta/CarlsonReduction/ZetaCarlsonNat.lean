import QOU.Transcendental.Zeta.CarlsonReduction.ContinuousOnZetaCarlson

/-!
# `CarlsonReduction`, step 7 of 11: `zetaCarlson_nat`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T1 zetaCarlson_nat
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-- **The values at the natural numbers are rational:** `ζ(−n)/n! = (−1)ⁿ B_{n+1}/((n+1)·n!)`. -/
theorem zetaCarlson_nat (n : ℕ) :
    zetaCarlson n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ) := by
  rw [zetaCarlson, riemannZeta_neg_nat_eq_bernoulli, show (1 + (n : ℂ)) = n + 1 by ring,
    Gamma_nat_eq_factorial]
  push_cast
  field_simp

end QOU.Transcendental.Zeta.CarlsonReduction
