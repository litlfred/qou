import QOU.MassTheory.B3SignOneRoot
import QOU.MassTheory.GammaGammaVertexOrder
import Mathlib.Tactic.Linarith

/-!
# The sign of the chain three-body term, for all pairs of vertex powers

Bean `qou-rf43`. On a chain of three bodies the three-body coefficient is
`b₃ = −(f₀₁ − 1)(f₁₂ − 1)` (`b3corpus_chain`), so it is positive exactly when one bond factor is
above `1` and the other below. This file decides when that happens for the bond factors of the
powers `V^j`, `V^k` of the vertex `V = σ₀σ₁⁻¹`, for every `j` and `k`.

On the two-dimensional block of `H₃(q)`, `V` has determinant `1` and trace `t = −1 − h²`
(`GammaGammaBondTraceOrder.det_V`, `trace_V`), and `V` acts as `1` on the other two blocks. With
block weight `y` the normalised trace of `V^k` is therefore `bondFactor y t k = 1 − y(2 − χ_k)`,
`χ_k` the trace of the `k`-th power on the block.

* `chi_sq_sub_four`: `χ_k² − 4 = (t² − 4) u_k²`, over any commutative ring.
* `chain_nonpos`: for `h² ≤ 1` and `y ≥ 0`, `b₃ ≤ 0` for **every** pair of powers.
* `chain_pos_of_odd_even`: for `h² > 1` and `y > 0`, `b₃ > 0` whenever one power is odd and the
  other is even and positive. So the bound `h² ≤ 1` cannot be improved.

For a vertex between two nucleons the trace is another linear functional of `V^k`.
`dressed_difference` gives its change for every `k` from the change at `k = 1` and one weight, so
the sign question there is about those two ring elements (`dressed_mixed_one_two`). No sign is
claimed for them here.

Ref: [leitner2026] `prop:gamma-gamma-two-nucleon-tower-vertex`, `rem:mtower-gamma-gamma-bond`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.VertexPowerChainSign

open QOU.Mass.GammaGammaVertexOrder QOU.MassTheory.B3SignOneRoot
open QOU.MassTheory.UrsellPartitionFunctionB3

section Ring

variable {R : Type*} [CommRing R]

/-- Trace of the `k`-th power of a determinant-one `2 × 2` block of trace `t`. -/
def chi (t : R) (k : ℕ) : R := (lin t k).1 * t + 2 * (lin t k).2

/-- **`χ_k² − 4 = (t² − 4) u_k²`**, `u_k` the coefficient of `V` in `V^k`. -/
theorem chi_sq_sub_four (t : R) (k : ℕ) :
    chi t k ^ 2 - 4 = (t ^ 2 - 4) * (lin t k).1 ^ 2 := by
  have hn : ∀ k, (lin t k).2 ^ 2 + t * (lin t k).1 * (lin t k).2 + (lin t k).1 ^ 2 = 1 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [lin_succ]; simp only; linear_combination ih
  unfold chi; linear_combination 4 * hn k

/-- The normalised trace of `V^k`: weight `y` on the two-dimensional block, `1` elsewhere. -/
def bondFactor (y t : R) (k : ℕ) : R := 1 - y * (2 - chi t k)

theorem chi_add_two (t : R) (k : ℕ) : chi t (k + 2) = t * chi t (k + 1) - chi t k := by
  simp only [chi, lin_succ]; ring

theorem chi_zero (t : R) : chi t 0 = 2 := by simp [chi]

theorem chi_one (t : R) : chi t 1 = t := by simp [chi, lin_one]

/-- The three-body coefficient of the chain with vertex powers `j` and `k`. -/
theorem chain_eq (y t : R) (j k : ℕ) :
    b3corpus (bondFactor y t j) 1 (bondFactor y t k)
      = -(y ^ 2 * ((2 - chi t j) * (2 - chi t k))) := by
  rw [b3corpus_chain]; simp only [bondFactor]; ring

/-- **Any linear functional of `V^k`.** If `f k = u_k v + w_k e` (a linear functional on the block
with `f(V) = v`, `f(1) = e`), its change from `k = 0` is `u_k (v − e) + (u_k + w_k − 1) e`. -/
theorem dressed_difference (t v e : R) (k : ℕ) :
    ((lin t k).1 * v + (lin t k).2 * e) - ((lin t 0).1 * v + (lin t 0).2 * e)
      = (lin t k).1 * (v - e) + ((lin t k).1 + (lin t k).2 - 1) * e := by
  simp only [lin_zero]; ring

/-- For powers `1` and `2` the product of the two changes is `a(t a + (t − 2)e)`, `a = v − e`. -/
theorem dressed_mixed_one_two (t v e : R) :
    (((lin t 1).1 * v + (lin t 1).2 * e) - e) * (((lin t 2).1 * v + (lin t 2).2 * e) - e)
      = (v - e) * (t * (v - e) + (t - 2) * e) := by
  simp only [lin_one, lin_two]; ring

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem chi_le_two {t : K} (h1 : -2 ≤ t) (h2 : t ≤ 2) (k : ℕ) : chi t k ≤ 2 := by
  have h := chi_sq_sub_four t k
  have h3 : (t ^ 2 - 4) * (lin t k).1 ^ 2 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by nlinarith) (sq_nonneg _)
  exact le_of_sq_le_sq (by linarith) (by norm_num)

/-- **For `h² ≤ 1` no pair of vertex powers gives a positive chain term.** -/
theorem chain_nonpos {y h : K} (hh : h ^ 2 ≤ 1) (j k : ℕ) :
    b3corpus (bondFactor y (-1 - h ^ 2) j) 1 (bondFactor y (-1 - h ^ 2) k) ≤ 0 := by
  have b : ∀ k, 0 ≤ 2 - chi (-1 - h ^ 2) k := fun k =>
    sub_nonneg.2 (chi_le_two (by linarith) (by linarith [sq_nonneg h]) k)
  rw [chain_eq]
  exact neg_nonpos.2 (mul_nonneg (sq_nonneg y) (mul_nonneg (b j) (b k)))

/-- For `t < −2` the block traces alternate in sign and grow. -/
theorem chi_alternates {t : K} (ht : t < -2) (k : ℕ) :
    2 ≤ (-1) ^ k * chi t k ∧ (-1) ^ k * chi t k < (-1) ^ (k + 1) * chi t (k + 1) := by
  induction k with
  | zero => rw [chi_zero, chi_one]; constructor <;> norm_num; linarith
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    refine ⟨by linarith, ?_⟩
    have e : (-1 : K) ^ (k + 1 + 1) * chi t (k + 1 + 1)
        = (-t) * ((-1) ^ (k + 1) * chi t (k + 1)) - (-1) ^ k * chi t k := by
      rw [show k + 1 + 1 = k + 2 from rfl, chi_add_two]; ring
    rw [e]; nlinarith

/-- **For `h² > 1` an odd and a positive even power give a positive chain term.** -/
theorem chain_pos_of_odd_even {y h : K} (hy : 0 < y) (hh : 1 < h ^ 2) {j k : ℕ} (hj : Odd j)
    (hk : Even k) (hk0 : k ≠ 0) :
    0 < b3corpus (bondFactor y (-1 - h ^ 2) j) 1 (bondFactor y (-1 - h ^ 2) k) := by
  have ht : -1 - h ^ 2 < -2 := by linarith
  have h1 := (chi_alternates ht j).1
  rw [hj.neg_one_pow] at h1
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk0
  have h2 := chi_alternates ht m
  have h3 := lt_of_le_of_lt h2.1 h2.2
  rw [show m + 1 = m.succ from rfl, hk.neg_one_pow] at h3
  rw [chain_eq]
  have : (2 - chi (-1 - h ^ 2) j) * (2 - chi (-1 - h ^ 2) m.succ) < 0 :=
    mul_neg_of_pos_of_neg (by linarith) (by linarith)
  exact neg_pos.2 (mul_neg_of_pos_of_neg (pow_pos hy 2) this)

end Order

end QOU.MassTheory.VertexPowerChainSign
