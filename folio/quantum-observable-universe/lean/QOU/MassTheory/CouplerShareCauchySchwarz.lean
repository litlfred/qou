import Mathlib.Tactic

/-!
# QOU.MassTheory.CouplerShareCauchySchwarz

A coupler share in `[0, 1]` from the Markov state, without a new datum (M5 for M1, 2026-12-05).

The Markov (Ocneanu) trace on the cabled two-row algebra is `τ = Σ_J w_J tr_{M_J}` with block
weights `w_J = [J+1]` (up to the scale `[2]⁻ⁿ`), and these are `≥ 0` at every real `q > 0`.
In a basis where every letter is a symmetric matrix (the unitary-normalised trivalent basis at
real `q`), the transpose of a word is the reversed word, and `⟨A, B⟩ = τ(Aᵀ B)
= Σ_J w_J Σ_{i,j} (A_J)ᵢⱼ (B_J)ᵢⱼ` is a weighted sum of products of entries. A large or
sign-changing expectation `τ(S β) / τ(S)` (M1's `ρ_k`) is therefore not a failure of positivity
of the state: it says only that the braid letter `β` is not a contraction at real `q`.
The bounded share is the squared cosine between `S` and `β` in this inner product,
`s = τ(S β)² / (τ(S Sᵀ) τ(βᵀ β))`, and `0 ≤ s ≤ 1` is weighted Cauchy–Schwarz.

* `weighted_cauchy_schwarz`: `(Σ c x y)² ≤ (Σ c x²)(Σ c y²)` for `c ≥ 0`, over an ordered
  commutative ring (no square roots, no division). Twice the gap is
  `Σᵢ Σⱼ cᵢ cⱼ (xᵢ yⱼ − xⱼ yᵢ)²`.
* `share_num_sq_le`: the cleared form `τ(Sβ)² ≤ τ(SSᵀ) τ(βᵀβ)` of `s ≤ 1`, with both factors `≥ 0`.

Human statement: *for nonnegative weights, the square of a weighted inner product is at most the
product of the weighted squared norms; so the squared cosine of a coupler against the split
nucleus, in the Markov state, lies between 0 and 1.*

The symmetric-letter basis is an input here (the entries are given); it is not proved in Lean.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [ghj1989] F. Goodman, P. de la Harpe, V. F. R. Jones, Coxeter graphs and towers of
--   algebras, MSRI Publ. 14, Springer (1989), Ch. 2.
-/

namespace QOU.MassTheory.CouplerShareCauchySchwarz

open Finset

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {ι : Type*}

/-- **Weighted Cauchy–Schwarz**, division-free: for `c ≥ 0`, `(Σ c x y)² ≤ (Σ c x²)(Σ c y²)`. -/
theorem weighted_cauchy_schwarz (s : Finset ι) (c x y : ι → S) (hc : ∀ i ∈ s, 0 ≤ c i) :
    (∑ i ∈ s, c i * x i * y i) ^ 2 ≤ (∑ i ∈ s, c i * x i ^ 2) * ∑ i ∈ s, c i * y i ^ 2 := by
  have A1 : (∑ i ∈ s, c i * x i ^ 2) * (∑ i ∈ s, c i * y i ^ 2) =
      ∑ i ∈ s, ∑ j ∈ s, c i * c j * x i ^ 2 * y j ^ 2 := by
    rw [Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have A2 : (∑ i ∈ s, c i * x i ^ 2) * (∑ i ∈ s, c i * y i ^ 2) =
      ∑ i ∈ s, ∑ j ∈ s, c i * c j * x j ^ 2 * y i ^ 2 := by
    rw [A1, Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have B : (∑ i ∈ s, c i * x i * y i) ^ 2 =
      ∑ i ∈ s, ∑ j ∈ s, c i * x i * y i * (c j * x j * y j) := by
    rw [sq, Finset.sum_mul_sum]
  have e1 : ∀ i j, c i * c j * (x i * y j - x j * y i) ^ 2 =
      c i * c j * x i ^ 2 * y j ^ 2 + c i * c j * x j ^ 2 * y i ^ 2 -
        2 * (c i * x i * y i * (c j * x j * y j)) := fun i j => by ring
  have R : ∑ i ∈ s, ∑ j ∈ s, c i * c j * (x i * y j - x j * y i) ^ 2 =
      ∑ i ∈ s, ∑ j ∈ s, c i * c j * x i ^ 2 * y j ^ 2 +
        ∑ i ∈ s, ∑ j ∈ s, c i * c j * x j ^ 2 * y i ^ 2 -
        2 * ∑ i ∈ s, ∑ j ∈ s, c i * x i * y i * (c j * x j * y j) := by
    simp only [e1, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum]
  have hnn : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, c i * c j * (x i * y j - x j * y i) ^ 2 :=
    Finset.sum_nonneg fun i hi => Finset.sum_nonneg fun j hj =>
      mul_nonneg (mul_nonneg (hc i hi) (hc j hj)) (sq_nonneg _)
  rw [R, ← A1, ← A2, ← B] at hnn
  linarith

/-- The two norms of the share are nonnegative. -/
theorem weighted_sq_nonneg (s : Finset ι) (c x : ι → S) (hc : ∀ i ∈ s, 0 ≤ c i) :
    0 ≤ ∑ i ∈ s, c i * x i ^ 2 :=
  Finset.sum_nonneg fun i hi => mul_nonneg (hc i hi) (sq_nonneg _)

/-- **Coupler share `≤ 1`, cleared.** Index the entries of all blocks by `ι` (block `J`, row,
column), with weight `c = w_J ≥ 0`, split-nucleus entries `x` and coupler entries `y`. Then
`τ(Sᵀβ)² ≤ τ(SᵀS) τ(βᵀβ)`, both factors `≥ 0`; so `s ∈ [0, 1]` whenever the factors are units. -/
theorem share_num_sq_le (s : Finset ι) (c x y : ι → S) (hc : ∀ i ∈ s, 0 ≤ c i) :
    (∑ i ∈ s, c i * x i * y i) ^ 2 ≤ (∑ i ∈ s, c i * x i ^ 2) * (∑ i ∈ s, c i * y i ^ 2) ∧
      0 ≤ ∑ i ∈ s, c i * x i ^ 2 ∧ 0 ≤ ∑ i ∈ s, c i * y i ^ 2 :=
  ⟨weighted_cauchy_schwarz s c x y hc, weighted_sq_nonneg s c x hc, weighted_sq_nonneg s c y hc⟩

end QOU.MassTheory.CouplerShareCauchySchwarz
