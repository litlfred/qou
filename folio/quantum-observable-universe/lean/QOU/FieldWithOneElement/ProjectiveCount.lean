import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Group

/-!
# Points of projective space are q-integers (the F₁ count)

**Human-readable statement** (semantic equivalent required by the owner ruling
of 2026-11-28; prose in
`speculative-open-problems/riemann-hypothesis-framing/riemann-hypothesis-framing-intro.md`):

> Let `k` be a finite field with `q` elements. The projective space
> `ℙ^{n−1}(k)` has exactly `1 + q + ⋯ + q^{n−1}` points. Writing `q = v²`,
> this is `v^{n−1} [n]_v`, where `[n]_v = v^{n−1} + v^{n−3} + ⋯ + v^{−(n−1)}`
> is the balanced q-integer used throughout the book. At `q = 1` the count is
> `n`, the number of points of "projective space over the field with one
> element".

The count is Mathlib's `Projectivization.card_of_finrank`; this module only
names the polynomial and relates it to the balanced q-integer. Everything is
algebraic (finite cardinalities, polynomial identities in a field), so it
lives outside the transcendental boundary. The analytic half of the F₁ track,
the `q → 1` limit of the zeta function of `ℙ¹`, is
`QOU.Transcendental.FieldWithOneElement.ProjectiveLineZeta`.
-/

set_option autoImplicit false

open Finset
open scoped LinearAlgebra.Projectivization

namespace QOU.FieldWithOneElement

/-- The point count of `ℙ^{n−1}` as a polynomial in `q`: `1 + q + ⋯ + q^{n−1}`. -/
def projCount {R : Type*} [CommSemiring R] (n : ℕ) (q : R) : R :=
  ∑ i ∈ range n, q ^ i

/-- The balanced q-integer `[n]_v = ∑_{k<n} v^k v^{−(n−1−k)}`, for a unit `v` of a commutative
ring (the inverse is the unit's own, no division). -/
def qIntBal {K : Type*} [CommRing K] (n : ℕ) (v : Kˣ) : K :=
  ∑ k ∈ range n, ((v ^ k * v⁻¹ ^ (n - 1 - k) : Kˣ) : K)

/-- **Point count.** A projective space of dimension `n − 1` over a finite
field with `q` elements has `1 + q + ⋯ + q^{n−1}` points. -/
theorem card_projectivization (k V : Type*) [Field k] [AddCommGroup V] [Module k V]
    [Finite k] {n : ℕ} (h : Module.finrank k V = n) :
    Nat.card (ℙ k V) = projCount n (Nat.card k) :=
  Projectivization.card_of_finrank k V h

/-- The standard case `V = kⁿ`. -/
theorem card_projectiveSpace (k : Type*) [Field k] [Finite k] (n : ℕ) :
    Nat.card (ℙ k (Fin n → k)) = projCount n (Nat.card k) :=
  card_projectivization k (Fin n → k) (Module.finrank_fin_fun k)

/-- **The F₁ count.** At `q = 1` the polynomial gives `n` points. -/
theorem projCount_one (n : ℕ) : projCount n (1 : ℕ) = n := by
  simp [projCount]

/-- **The balanced form.** With `q = v²`, `1 + q + ⋯ + q^{n−1} = v^{n−1} [n]_v`. -/
theorem projCount_sq_eq {K : Type*} [CommRing K] (v : Kˣ) (n : ℕ) :
    projCount n ((v : K) ^ 2) = (v : K) ^ (n - 1) * qIntBal n v := by
  unfold projCount qIntBal
  rw [mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n - 1 := by
    have := mem_range.mp hk; omega
  have e : v ^ (n - 1) * (v ^ k * v⁻¹ ^ (n - 1 - k)) = (v ^ 2) ^ k := by
    obtain ⟨m, hm⟩ : ∃ m, n - 1 = m + k := ⟨n - 1 - k, by omega⟩
    rw [hm, show m + k - k = m by omega, pow_add, inv_pow, ← pow_mul]
    group
  rw [← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
    ← Units.val_mul, e]

/-- **The q-integer counts points.** Over a finite field with `q = v²`
elements, `#ℙ^{n−1} = v^{n−1} [n]_v`. -/
theorem card_projectiveSpace_qIntBal (k : Type*) [Field k] [Finite k] (n : ℕ)
    {K : Type*} [CommRing K] (v : Kˣ) (hq : (Nat.card k : K) = (v : K) ^ 2) :
    (Nat.card (ℙ k (Fin n → k)) : K) = (v : K) ^ (n - 1) * qIntBal n v := by
  rw [card_projectiveSpace, ← projCount_sq_eq v, ← hq]
  simp [projCount]

end QOU.FieldWithOneElement
