import QOU.Confinement.QBetaChiralityMarkovGap
import Mathlib.Tactic.Ring

/-!
# The `λ ↔ λ′` symmetric Markov trace on `H₃(q)` has zero chirality expectation

The automorphism `# : σ ↦ −σ⁻¹` of `H_n(q)` (normalisation `σ² = (q − q⁻¹)σ + 1`; the
Goldman–Iwahori / Kazhdan–Lusztig involution, the transposition symmetry `λ ↔ λᵀ` of
coloured HOMFLY) sends `χ_λ` to `χ_λ′`. On a block-weighted trace
`τ = y₃·χ₍₃₎ + y₂₁·χ₍₂,₁₎ + y₁₁₁·χ₍₁³₎` it swaps `y₃ ↔ y₁₁₁`.

Michel's theorem says a point with maximal (isolated) stabilizer is critical for every
invariant function. This file locates that point on the Markov line of `H₃` and reads off
what it gives the Q_β functional `ε`, which `QBetaChiralityReduction.lean` reduces to the
chirality expectation `τ(J) = y₃ − y₁₁₁`.

## Results

* `markov_swap` (generic commutative ring): the swapped weights of a Markov trace with
  parameter `z` satisfy the three Markov equations with parameter `(q − q⁻¹) − z`.
  So `#` acts on the Markov line by `z ↦ (q − q⁻¹) − z`.
* `markov_symmetric_iff` (generic commutative ring): a Markov trace is `#`-symmetric
  (`y₃ = y₁₁₁`) iff `2qz = q² − 1`, i.e. `z = (q − q⁻¹)/2`, the fixed point.
* `symmetric_tauJ_zero`: at the symmetric point `τ(J) = 0`, so `ε(Δ_S) = 0`.
* `symmetric_weights` (generic commutative ring): at `2qz = q² − 1`,
  `4(q⁴+q²+1)·y₂₁ = (q²+1)²` and `4(q⁴+q²+1)·y₁₁₁ = q⁴ + 1`.
* `symmetric_positive` (ordered commutative ring, `0 < q`): the symmetric trace is positive on all three
  blocks, so it is an admissible trace.
* `symmetric_not_conventionD` (ordered commutative ring, `0 < q`): it is never the convention-D trace
  (`y₁₁₁ ≠ 0`), and no Markov trace has `y₃ = y₁₁₁ = 0`.

## Scope

The symmetric point is a genuine positive Markov trace and the critical point Michel's
theorem names, and it gives `ε = 0`: it does not supply the `y₃` that Q_β needs. This is a
scope-(a) negative about one point; it does not exclude other functionals. No measured
value enters any statement here; the comparison is in
`computations/qbeta/qbeta_y3_symmetric_point_probe.py`.
-/

namespace QOU.Confinement.QBetaChiralitySymmetricPoint

open QOU.Confinement.QBetaChiralityMarkovGap

section Ring

variable {R : Type*} [CommRing R]

/-- **`#` acts on the Markov line by `z ↦ (q − q⁻¹) − z`.** Swapping `y₃ ↔ y₁₁₁` in a Markov
solution at `z` gives a Markov solution at `(q − qi) − z`. -/
theorem markov_swap (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2) :
    y₁₁₁ + 2 * y₂₁ + y₃ = 1 ∧
    q * y₁₁₁ + (q - qi) * y₂₁ + (-qi) * y₃ = (q - qi) - z ∧
    q ^ 2 * y₁₁₁ + (-1) * y₂₁ + qi ^ 2 * y₃ = ((q - qi) - z) ^ 2 := by
  refine ⟨by linear_combination hnorm, by linear_combination (q - qi) * hnorm - hsigma, ?_⟩
  linear_combination hsigmasigma - 2 * (q - qi) * hsigma + (q - qi) ^ 2 * hnorm

/-- **The symmetric Markov trace is the fixed point `2qz = q² − 1`.** -/
theorem markov_symmetric_iff (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hq2 : IsUnit (q ^ 2 + 1)) :
    y₃ = y₁₁₁ ↔ 2 * q * z = q ^ 2 - 1 := by
  have hA := markov_tauJ_affine q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma
  constructor
  · intro h
    rw [h, sub_self, mul_zero] at hA
    linear_combination -hA
  · intro h
    have : (q ^ 2 + 1) * (y₃ - y₁₁₁) = (q ^ 2 + 1) * 0 := by linear_combination hA + h
    have := hq2.mul_left_cancel this
    linear_combination this

/-- **At the symmetric point the chirality expectation vanishes**, so `ε(Δ_S) = 0`. -/
theorem symmetric_tauJ_zero (y₃ y₁₁₁ : R) (h : y₃ = y₁₁₁) : y₃ - y₁₁₁ = 0 := by
  rw [h, sub_self]

/-- **`τ(J)` is odd under `#`**: the swapped trace has the opposite chirality expectation. -/
theorem tauJ_swap_odd (y₃ y₁₁₁ : R) : y₁₁₁ - y₃ = -(y₃ - y₁₁₁) := by ring

/-- Closed-form weights of the symmetric Markov trace. -/
theorem symmetric_weights (q qi z y₃ y₂₁ y₁₁₁ : R)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2)
    (hz : 2 * q * z = q ^ 2 - 1) :
    4 * (q ^ 4 + q ^ 2 + 1) * y₂₁ = (q ^ 2 + 1) ^ 2 ∧
    (q ^ 2 + 1) * (4 * (q ^ 4 + q ^ 2 + 1) * y₁₁₁) = (q ^ 2 + 1) * (q ^ 4 + 1) := by
  have hB := markov_y21_closed q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma hsigmasigma
  have hC := markov_y111_closed q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma hsigmasigma
  constructor
  · linear_combination 4 * hB - (2 * q * z - q ^ 2 + 1) * hz
  · linear_combination 4 * hC + ((q ^ 2 + 1) * (2 * q * z) - 3 * q ^ 4 - 2 * q ^ 2 - 1) * hz

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The symmetric Markov trace is positive on every block** (`0 < q`), and its sign-block
weight is `y₁₁₁ = (q⁴+1)/(4(q⁴+q²+1)) > 0`. -/
theorem symmetric_positive (q qi z y₃ y₂₁ y₁₁₁ : K)
    (hq : 0 < q)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2)
    (hsym : y₃ = y₁₁₁) :
    0 < y₃ ∧ 0 < y₂₁ ∧ 0 < y₁₁₁ := by
  have hq2 : (0 : K) < q ^ 2 + 1 := by positivity
  have hz : 2 * q * z = q ^ 2 - 1 := by
    have hA := markov_tauJ_affine q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma
    rw [hsym, sub_self, mul_zero] at hA
    linear_combination -hA
  obtain ⟨h21, h111⟩ := symmetric_weights q qi z y₃ y₂₁ y₁₁₁ hqi hnorm hsigma hsigmasigma hz
  have h111' : 4 * (q ^ 4 + q ^ 2 + 1) * y₁₁₁ = q ^ 4 + 1 :=
    mul_left_cancel₀ hq2.ne' h111
  have hD : (0 : K) < 4 * (q ^ 4 + q ^ 2 + 1) := by positivity
  have p21 : 0 < y₂₁ := by
    by_contra hn
    push_neg at hn
    have : 4 * (q ^ 4 + q ^ 2 + 1) * y₂₁ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hD.le hn
    nlinarith [sq_nonneg (q ^ 2 + 1), hq2]
  have p111 : 0 < y₁₁₁ := by
    by_contra hn
    push_neg at hn
    have : 4 * (q ^ 4 + q ^ 2 + 1) * y₁₁₁ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hD.le hn
    have : (0 : K) < q ^ 4 + 1 := by positivity
    linarith
  exact ⟨hsym ▸ p111, p21, p111⟩

/-- **The symmetric point is never convention D**, and no Markov trace with `0 < q` has
`y₃ = y₁₁₁ = 0` (the pure `χ₍₂,₁₎` point). -/
theorem symmetric_not_conventionD (q qi z y₃ y₂₁ y₁₁₁ : K)
    (hq : 0 < q)
    (hqi : q * qi = 1)
    (hnorm : y₃ + 2 * y₂₁ + y₁₁₁ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₁₁ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₁₁ = z ^ 2)
    (hsym : y₃ = y₁₁₁) :
    y₁₁₁ ≠ 0 :=
  (symmetric_positive q qi z y₃ y₂₁ y₁₁₁ hq hqi hnorm hsigma hsigmasigma hsym).2.2.ne'

end Ordered

end QOU.Confinement.QBetaChiralitySymmetricPoint
