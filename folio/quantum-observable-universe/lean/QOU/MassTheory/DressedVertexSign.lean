import QOU.MassTheory.VertexPowerChainSign

/-!
# The sign of the chain term between nucleons, for all pairs, from the second power

Bean `qou-rf43`. `VertexPowerChainSign.dressed_difference` treats the bond factor between two
nucleons as a linear functional `f` of the vertex power `V^k`, with `f(1) = e` and `f(V) = v`, and
leaves the sign for general pairs of powers open. `V` has determinant `1` and trace `t` on its
two-dimensional block, so `f(V^{k+2}) = t f(V^{k+1}) − f(V^k)`.

The chain three-body term of the powers `j` and `k` is `−(f(V^j) − e)(f(V^k) − e)` up to a positive
square. For `t ≤ −2` (that is `h² ≥ 1`, `t = −1 − h²`) and `e ≥ 0`:

* `odd_nonpos`, `le_even`: if `f(V²) ≥ e` then `f(V^k) ≤ 0` for every odd `k` and `f(V^k) ≥ e` for
  every even `k`;
* `mixed_all_iff`: when `v < e`, the chain term is `≥ 0` for **every** pair of one odd and one even
  power if and only if it is for the pair `(1, 2)`, that is if and only if `f(V²) ≥ e`;
* `chain_nonneg`: the same for the coefficient `b3corpus`.

So the question for all pairs is the sign of one ring element, `t v − 2e`. Its value for the
nucleon functional is not computed here. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.DressedVertexSign

open QOU.Mass.GammaGammaVertexOrder QOU.MassTheory.B3SignOneRoot
open QOU.MassTheory.UrsellPartitionFunctionB3

section Ring

variable {R : Type*} [CommRing R]

/-- A linear functional of `V^k` with `f(1) = e`, `f(V) = v`. -/
def dressed (t v e : R) (k : ℕ) : R := (lin t k).1 * v + (lin t k).2 * e

theorem dressed_zero (t v e : R) : dressed t v e 0 = e := by simp [dressed]

theorem dressed_one (t v e : R) : dressed t v e 1 = v := by simp [dressed, lin_one]

theorem dressed_add_two (t v e : R) (k : ℕ) :
    dressed t v e (k + 2) = t * dressed t v e (k + 1) - dressed t v e k := by
  simp only [dressed, lin_succ]; ring

theorem dressed_two (t v e : R) : dressed t v e 2 = t * v - e := by
  rw [dressed_add_two, dressed_one, dressed_zero]

/-- Two steps at a time: `f(V^{k+4}) = (t² − 2) f(V^{k+2}) − f(V^k)`. -/
theorem dressed_add_four (t v e : R) (k : ℕ) :
    dressed t v e (k + 4) = (t ^ 2 - 2) * dressed t v e (k + 2) - dressed t v e k := by
  have h1 := dressed_add_two t v e k
  have h2 := dressed_add_two t v e (k + 1)
  have h3 := dressed_add_two t v e (k + 2)
  linear_combination h3 + t * h2 + h1

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {t v e : K}

/-- Even powers increase from `e`. -/
theorem even_step (ht : t ≤ -2) (he : 0 ≤ e) (h2 : e ≤ dressed t v e 2) (m : ℕ) :
    e ≤ dressed t v e (2 * m) ∧ dressed t v e (2 * m) ≤ dressed t v e (2 * m + 2) := by
  induction m with
  | zero => simpa [dressed_zero] using h2
  | succ m ih =>
    obtain ⟨a, b⟩ := ih
    refine ⟨a.trans b, ?_⟩
    have h := dressed_add_four t v e (2 * m)
    have ht2 : 0 ≤ t ^ 2 - 4 := by nlinarith
    have := mul_nonneg ht2 (he.trans (a.trans b))
    show dressed t v e (2 * m + 2) ≤ dressed t v e (2 * m + 4)
    rw [h]; linarith

/-- **Even powers**: `f(V^k) ≥ f(1)`. -/
theorem le_even (ht : t ≤ -2) (he : 0 ≤ e) (h2 : e ≤ dressed t v e 2) {k : ℕ} (hk : Even k) :
    e ≤ dressed t v e k := by
  obtain ⟨m, rfl⟩ := hk
  rw [← two_mul]; exact (even_step ht he h2 m).1

/-- **Odd powers**: `f(V^k) ≤ 0`. The two even neighbours add up to `t f(V^k)`. -/
theorem odd_nonpos (ht : t ≤ -2) (he : 0 ≤ e) (h2 : e ≤ dressed t v e 2) {k : ℕ} (hk : Odd k) :
    dressed t v e k ≤ 0 := by
  obtain ⟨m, rfl⟩ := hk
  obtain ⟨a, b⟩ := even_step ht he h2 m
  have h := dressed_add_two t v e (2 * m)
  by_contra hc
  have := mul_neg_of_neg_of_pos (by linarith : t < 0) (not_le.1 hc)
  linarith

/-- **One pair decides all.** With `f(V) < f(1)`, the product of the two changes is `≤ 0` for every
odd power `j` and even power `k` exactly when `f(V²) ≥ f(1)`. -/
theorem mixed_all_iff (ht : t ≤ -2) (he : 0 ≤ e) (hv : v < e) :
    (∀ j k : ℕ, Odd j → Even k → (dressed t v e j - e) * (dressed t v e k - e) ≤ 0)
      ↔ 2 * e ≤ t * v := by
  constructor
  · intro h
    have h12 := h 1 2 odd_one even_two
    rw [dressed_one, dressed_two] at h12
    by_contra hc
    have := mul_pos_of_neg_of_neg (sub_neg.2 hv) (by linarith [not_le.1 hc] : t * v - e - e < 0)
    linarith
  · intro h j k hj hk
    have h2 : e ≤ dressed t v e 2 := by rw [dressed_two]; linarith
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith [odd_nonpos ht he h2 hj])
      (sub_nonneg.2 (le_even ht he h2 hk))

/-- The same for the chain coefficient: `u` normalises, `u e = 1`. -/
theorem chain_nonneg {u : K} (hu : u * e = 1) (ht : t ≤ -2) (he : 0 ≤ e) (hv : v < e)
    (h : 2 * e ≤ t * v) {j k : ℕ} (hj : Odd j) (hk : Even k) :
    0 ≤ b3corpus (u * dressed t v e j) 1 (u * dressed t v e k) := by
  have h1 := (mixed_all_iff ht he hv).2 h j k hj hk
  have h2 : b3corpus (u * dressed t v e j) 1 (u * dressed t v e k)
      = u ^ 2 * -((dressed t v e j - e) * (dressed t v e k - e)) := by
    rw [b3corpus_chain]
    linear_combination (u * e + 1 - u * dressed t v e j - u * dressed t v e k) * hu
  rw [h2]; exact mul_nonneg (sq_nonneg u) (neg_nonneg.2 h1)

end Order

end QOU.MassTheory.DressedVertexSign
