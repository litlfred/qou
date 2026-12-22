import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Fin

/-!
# `SU3FundamentalWeights`: conditional class for the `O_q(SU(3))` Haar weights

Over a commutative ring `K` with `q : Kˣ`, let `A` be a `K`-algebra carrying a state
`h : A →ₗ[K] K`, a family `u i j` (matrix coefficients of the fundamental representation)
and an antipode map `S`.  The class records the *hypotheses* (the Peter–Weyl thread's
exact fixed-`q` data, bean `qou-7l5v`) of the claim

`h (u i j * S (u k l)) = δ_il δ_jk w_j`,  `w_{j+1} = q² w_j`,  `Σ_j w_j = 1`,

so that `w_j = q^{2(j-1)}/(1+q²+q⁴)`.  The ratio `q²` is a hypothesis
here. For the Hopf algebra `O_q(SL₃)` it is derived in
`CompactQuantumMetrics.OqSL3HaarWeights` (`fundamentalWeights`): every normalised, left and right
invariant functional gives an instance. The existence of such a functional is still open there.  The theorems below
only consequences-from-hypotheses: the closed form of `w` from the ratio and the sum.
No measured value enters.
-/

namespace QOU.AlgebraicSubstrate.OqSU3

/-- Conditional hypotheses on a state/antipode/fundamental-coefficient datum. -/
class SU3FundamentalWeights (K : Type*) [CommRing K] (q : Kˣ)
    (A : Type*) [Ring A] [Algebra K A]
    (h : A →ₗ[K] K) (u : Fin 3 → Fin 3 → A) (S : A → A) where
  w : Fin 3 → K
  w_sum : w 0 + w 1 + w 2 = 1
  ratio01 : w 1 = (q : K) ^ 2 * w 0
  ratio12 : w 2 = (q : K) ^ 2 * w 1
  state_pair : ∀ i j k l : Fin 3,
    h (u i j * S (u k l)) = if i = l ∧ j = k then w j else 0

variable {K : Type*} [CommRing K] {q : Kˣ} {A : Type*} [Ring A] [Algebra K A]
  {h : A →ₗ[K] K} {u : Fin 3 → Fin 3 → A} {S : A → A}

/-- The weights are determined by the ratio and normalisation: `(1+q²+q⁴) w₀ = 1`. -/
theorem SU3FundamentalWeights.norm_w0 [c : SU3FundamentalWeights K q A h u S] :
    (1 + (q : K) ^ 2 + (q : K) ^ 4) * c.w 0 = 1 := by
  have h1 := c.w_sum
  rw [c.ratio12, c.ratio01] at h1
  linear_combination h1

/-- Diagonal pairing values `h (u_jj S(u_jj)) = w_j`. -/
theorem SU3FundamentalWeights.diag [c : SU3FundamentalWeights K q A h u S] (j : Fin 3) :
    h (u j j * S (u j j)) = c.w j := by
  simp [c.state_pair]

end QOU.AlgebraicSubstrate.OqSU3
