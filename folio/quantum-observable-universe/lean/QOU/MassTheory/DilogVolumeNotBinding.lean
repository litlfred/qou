import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Ring.Parity
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The quantum dilogarithm volume is not a binding energy

Bean `qou-mfv6`. The conjecture `conj:quantum-dilogarithm-binding-energy` says that the binding energy is
`Φ_q / ℏ_q²`, where `Φ_q = ∑ log |V̂_i|` and `V̂_i = z a_i + b_i` is the Markov trace of the chain of
crossings at the generator `σ_i`. Nucleon `i` meets every later nucleon there once. One crossing is
`σ + e`, with `e = 0` for two protons, `e = -h` for two neutrons and `2 e = -h` for a mixed pair. Here
`h = q - q⁻¹`, `σ² = h σ + 1` and `2 z = h + 2 c` for the trace parameter `z = q³/(q² + 1)`.

* `pair_mean`: the factor of a mixed pair is the mean of the factors of two neutrons and two protons. So it
  lies strictly between them when `h > 0` (`pair_between`), and so does every strictly monotone reading of
  it, increasing or decreasing (`reading_between`, `reading_between_anti`). `log |V| / ℏ_q²` is such a
  reading for `V > 0`, and so is its negative. No such reading can bind the deuteron and neither of the
  other two pairs.
* `chain_even`, `chain_odd`: at `q = 1` a chain of `k` crossings has the factor `1` for even `k` and `1/2`
  for odd `k`. The last chain of a nucleus has one crossing. So a factor `1/2` always occurs, and `Φ_1` is
  not `0` (`last_factor`).
* `deuteron_factor`, `deuteron_lt_one`: the deuteron's factor is `(q⁴ + 1)/(2 q (q² + 1))`. It is less than
  `1` for `1 ≤ q ≤ 2`, so `Φ_q / ℏ_q²` is negative there.
-/

set_option autoImplicit false

namespace QOU.MassTheory.DilogVolumeNotBinding

section Ring

variable {R : Type*} [CommRing R]

/-- Multiply `a σ + b` by the crossing `σ + e`, with `σ² = h σ + 1`. The pair is `(a, b)`. -/
def step (h : R) (x : R × R) (e : R) : R × R := (x.1 * (h + e) + x.2, x.1 + x.2 * e)

/-- The chain of the crossings `σ + e` for the entries `e` of a list. -/
def chain (h : R) (l : List R) : R × R := l.foldl (step h) (0, 1)

/-- The trace `z a + b`. -/
def factor (z : R) (x : R × R) : R := z * x.1 + x.2

theorem factor_single (h z e : R) : factor z (chain h [e]) = z + e := by
  simp [factor, chain, step]

/-- **A mixed pair is the mean of the other two pairs.** -/
theorem pair_mean {h z e : R} (he : 2 * e = -h) :
    2 * factor z (chain h [e]) = factor z (chain h [0]) + factor z (chain h [-h]) := by
  simp only [factor_single]
  linear_combination he

private theorem chain_replicate (n : ℕ) :
    chain (0 : R) (List.replicate (2 * n) 0) = (0, 1) ∧
      chain (0 : R) (List.replicate (2 * n + 1) 0) = (1, 0) := by
  induction n with
  | zero => simp [chain, step]
  | succ n ih =>
    have h1 : chain (0 : R) (List.replicate (2 * (n + 1)) 0) = (0, 1) := by
      rw [show 2 * (n + 1) = (2 * n + 1) + 1 by ring, List.replicate_succ', chain, List.foldl_append,
        ← chain, ih.2]
      simp [step]
    refine ⟨h1, ?_⟩
    rw [List.replicate_succ', chain, List.foldl_append, ← chain, h1]
    simp [step]

/-- At `q = 1` an even chain has the factor `1`. -/
theorem chain_even (z : R) (n : ℕ) :
    factor z (chain 0 (List.replicate (2 * n) 0)) = 1 := by
  rw [(chain_replicate n).1]; simp [factor]

/-- At `q = 1`, where `2 z = 1`, an odd chain has the factor `1/2`. -/
theorem chain_odd {z : R} (hz : 2 * z = 1) (n : ℕ) :
    2 * factor z (chain 0 (List.replicate (2 * n + 1) 0)) = 1 := by
  rw [(chain_replicate n).2]; simp [factor, hz]

/-- **The last factor is never `1` at `q = 1`.** -/
theorem last_factor [Nontrivial R] {z : R} (hz : 2 * z = 1) :
    factor z (chain 0 [0]) ≠ 1 := by
  rw [factor_single, add_zero]
  intro h
  rw [h, mul_one] at hz
  exact one_ne_zero (α := R) (by linear_combination hz)

/-- **The deuteron's factor**: `2 q (q² + 1) V = q⁴ + 1`. -/
theorem deuteron_factor {q r z e : R} (hq : q * r = 1) (hz : z * (q ^ 2 + 1) = q ^ 3)
    (he : 2 * e = -(q - r)) :
    2 * q * (q ^ 2 + 1) * factor z (chain (q - r) [e]) = q ^ 4 + 1 := by
  rw [factor_single]
  linear_combination 2 * q * hz + q * (q ^ 2 + 1) * he + (q ^ 2 + 1) * hq

end Ring

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **For `h > 0` a mixed pair lies strictly between two neutrons and two protons.** -/
theorem pair_between {h z e : K} (hh : 0 < h) (he : 2 * e = -h) :
    factor z (chain h [-h]) < factor z (chain h [e]) ∧
      factor z (chain h [e]) < factor z (chain h [0]) := by
  simp only [factor_single]
  constructor <;> linarith

variable {E : Type*} [Preorder E]

/-- Every strictly increasing reading keeps the mixed pair between the other two. -/
theorem reading_between {h z e : K} (hh : 0 < h) (he : 2 * e = -h) (hp : 0 < z - h) {f : K → E}
    (hf : StrictMonoOn f (Set.Ioi 0)) :
    f (factor z (chain h [-h])) < f (factor z (chain h [e])) ∧
      f (factor z (chain h [e])) < f (factor z (chain h [0])) := by
  obtain ⟨h1, h2⟩ := pair_between (z := z) hh he
  have h0 : 0 < factor z (chain h [-h]) := by rw [factor_single]; linarith
  exact ⟨hf h0 (h0.trans h1) h1, hf (h0.trans h1) (h0.trans (h1.trans h2)) h2⟩

/-- Every strictly decreasing reading does too, in the opposite order. -/
theorem reading_between_anti {h z e : K} (hh : 0 < h) (he : 2 * e = -h) (hp : 0 < z - h) {f : K → E}
    (hf : StrictAntiOn f (Set.Ioi 0)) :
    f (factor z (chain h [0])) < f (factor z (chain h [e])) ∧
      f (factor z (chain h [e])) < f (factor z (chain h [-h])) := by
  obtain ⟨h1, h2⟩ := pair_between (z := z) hh he
  have h0 : 0 < factor z (chain h [-h]) := by rw [factor_single]; linarith
  exact ⟨hf (h0.trans h1) (h0.trans (h1.trans h2)) h2, hf h0 (h0.trans h1) h1⟩

/-- `z - h` is positive: it is the trace of `σ⁻¹`, and `q (q² + 1)(z - h) = 1`. -/
theorem neutron_pair_pos {q r z : K} (h0 : 0 < q) (hq : q * r = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    0 < z - (q - r) := by
  have e : (z - (q - r)) * (q * (q ^ 2 + 1)) = 1 := by
    linear_combination q * hz + (q ^ 2 + 1) * hq
  exact pos_of_mul_pos_left (by rw [e]; exact one_pos) (by positivity)

/-- **The deuteron's factor lies strictly between `0` and `1` for `1 ≤ q ≤ 2`.** -/
theorem deuteron_lt_one {q r z e : K} (h1 : 1 ≤ q) (h2 : q ≤ 2) (hq : q * r = 1)
    (hz : z * (q ^ 2 + 1) = q ^ 3) (he : 2 * e = -(q - r)) :
    0 < factor z (chain (q - r) [e]) ∧ factor z (chain (q - r) [e]) < 1 := by
  have e1 := deuteron_factor hq hz he
  have hc : 0 < 2 * q * (q ^ 2 + 1) := by positivity
  refine ⟨pos_of_mul_pos_right (by rw [e1]; positivity) hc.le, ?_⟩
  refine lt_of_mul_lt_mul_left ?_ hc.le
  rw [e1, mul_one]
  nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2), pow_pos (zero_lt_one.trans_le h1) 3,
    mul_nonneg (pow_nonneg (zero_le_one.trans h1) 3) (sub_nonneg.mpr h2)]

end Order

#print axioms reading_between_anti
#print axioms deuteron_lt_one
#print axioms last_factor
#print axioms chain_odd
end QOU.MassTheory.DilogVolumeNotBinding
