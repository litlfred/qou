import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Totient
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.NumberTheory.Divisors
import QOU.Core.NormSumGeneric

/-!
# Selberg's eigenvalue conjecture and its geometric dual: Kloosterman sums

Archimedean step: T2 `QOU.Transcendental.Zeta.KloostermanSelbergDual.kloostermanSum`
(evaluation of `e(x) = exp(2π i x)` at rationals).

Selberg's eigenvalue conjecture says the first nonzero Laplace eigenvalue on `Γ₀(N) \ ℍ` is at
least `1/4`. It is a *spectral* statement. The Kuznetsov trace formula (Kuznetsov 1980) pairs
the spectral side with a *geometric* side made of Kloosterman sums
`S(m, n; c) = Σ_{x ∈ (ℤ/c)ˣ} e((m x + n x⁻¹)/c)`.

* **Geometric side (known).** Weil's bound `|S(m, n; c)| ≤ τ(c) gcd(m, n, c)^{1/2} c^{1/2}` is a
  theorem (Weil 1948, from the Riemann hypothesis for curves over finite fields). Here it is the
  cited class `WeilKloostermanBound`. Selberg (1965) turned it into the proved eigenvalue bound
  `λ₁ ≥ 3/16`: the best unconditional statements on the spectral side come from the dual side.
* **Geometric side (open).** The Linnik–Selberg conjecture on cancellation in
  `Σ_{c ≤ X} S(m, n; c)/c` is the geometric twin of the eigenvalue conjecture. Here it is the
  named conjecture `LinnikSelbergConjecture`, with no instance.

Mathlib has no Laplacian on `Γ₀(N) \ ℍ`, so the spectral statement itself is recorded in prose
only (speculations remark `rem:rh-spectral-dual-dictionary`). What is proved here is the trivial
bound `|S(m, n; c)| ≤ φ(c)`.
-/

namespace QOU.Transcendental.Zeta.KloostermanSelbergDual

open Complex

/-- The additive character `e(x) = exp(2π i x)` on the reals. -/
noncomputable def e (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

/-- The **Kloosterman sum** `S(m, n; c) = Σ_{0 ≤ x < c, gcd(x, c) = 1} e((m x + n x̄)/c)`, where
`x̄` is the inverse of `x` modulo `c` (Mathlib's `ZMod` inverse, read back as a natural number). -/
noncomputable def kloostermanSum (m n : ℤ) (c : ℕ) : ℂ :=
  ∑ x ∈ (Finset.range c).filter c.Coprime,
    e (((m * (x : ℤ) + n * ((((x : ZMod c)⁻¹ : ZMod c)).val : ℤ) : ℤ) : ℝ) / c)

theorem norm_e (x : ℝ) : ‖e x‖ = 1 := by
  unfold e
  rw [show (2 * Real.pi * Complex.I * x : ℂ) = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I by
    push_cast; ring]
  exact Complex.norm_exp_ofReal_mul_I _

/-- **The trivial bound** `|S(m, n; c)| ≤ φ(c)`. -/
theorem norm_kloostermanSum_le (m n : ℤ) (c : ℕ) :
    ‖kloostermanSum m n c‖ ≤ Nat.totient c := by
  unfold kloostermanSum
  refine (QOU.Core.NormSumGeneric.norm_sum_le_card_of_norm_eq_one _ _ fun _ => norm_e _).trans ?_
  rw [Nat.totient]

/-- **Weil's bound for Kloosterman sums (cited theorem).** Weil (1948), from the Riemann
hypothesis for curves over finite fields; the general modulus follows by twisted
multiplicativity. Not formalised: it needs the Weil conjectures for curves. -/
class WeilKloostermanBound : Prop where
  bound : ∀ (m n : ℤ) (c : ℕ), 0 < c →
    ‖kloostermanSum m n c‖ ≤
      (c.divisors.card : ℝ) * Real.sqrt (Int.gcd (Int.gcd m n) c) * Real.sqrt c

/-- **The Linnik–Selberg conjecture (named, open).** For fixed `m, n ≥ 1` and every `ε > 0`,
`Σ_{c ≤ X} S(m, n; c)/c = O(X^ε)`. The geometric twin of Selberg's eigenvalue conjecture under
the Kuznetsov formula. No instance. -/
class LinnikSelbergConjecture : Prop where
  bound : ∀ (m n : ℤ), 0 < m → 0 < n → ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ X : ℕ, 1 ≤ X →
    ‖∑ c ∈ Finset.Icc 1 X, kloostermanSum m n c / c‖ ≤ C * (X : ℝ) ^ ε

end QOU.Transcendental.Zeta.KloostermanSelbergDual
