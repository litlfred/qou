import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The rates of the q-heat kernel on the whole Hecke tower

Bean `qou-zljf`, on `conj:q-heat-kernel-spectral-decomposition`. The conjecture writes a solution of the
q-heat equation as `∑ d_λ exp (-μ_λ t) π_λ(u₀)` over partitions `λ`, with `μ_λ = ∑ [c][c+1]` over the
contents `c` of the cells. This file has the parts that need no analysis.

* `weights_are_one`: if the `π_λ` are the projections on the blocks, then at `t = 0` the formula gives `u₀`
  only if every weight `d_λ` acts as `1`. So with a weight `d_λ ≠ 1` the formula is false.
* `rate_ge`: a diagram whose longest side is `m` has a rate of at least `[m-1][m-2]`, and `card_le_side` says
  that it has at most `m²` cells. So the rates grow like an exponential of the square root of the size.
* `dim_le`: the hook quotient `[n]!/∏[h]` is at most `(2q)^(n²)`.
* `rate_not_spin`: the partitions `∅` and `(2,2)` have the same spin for `SU_q(2)`, and different rates. So the
  rate is not a function on the isotypic parts of `Rep SU_q(2)`.

The convergence itself is in `QOU.Transcendental.Core.HeckeTowerHeat.Convergence`.
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates

open Finset

/-! ### The weights -/

/-- **The weights at time zero.** For orthogonal idempotents, `∑ d_λ e_λ = 1` forces `d_κ e_κ = e_κ`. -/
theorem weights_are_one {B ι : Type*} [Ring B] [DecidableEq ι] (s : Finset ι) (e d : ι → B)
    (ho : ∀ i ∈ s, ∀ j ∈ s, e i * e j = if i = j then e i else 0)
    (h : ∑ i ∈ s, d i * e i = 1) {k : ι} (hk : k ∈ s) : d k * e k = e k := by
  have := congrArg (· * e k) h
  simp only [sum_mul, one_mul] at this
  refine Eq.trans (Eq.symm ?_) this
  rw [sum_eq_single k]
  · rw [mul_assoc, ho k hk k hk, if_pos rfl]
  · intro i hi hik
    rw [mul_assoc, ho i hi k hk, if_neg hik, mul_zero]
  · exact fun h' => absurd hk h'

/-! ### Quantum integers -/

section Ring

variable {R : Type*} [CommRing R]

/-- `[k] = q^(k-1) + q^(k-3) + ⋯ + q^(1-k)`, with `r = q⁻¹`. -/
def br (q r : R) (k : ℕ) : R := ∑ i ∈ range k, q ^ (k - 1 - i) * r ^ i

/-- `[c][c+1]` for the content `c`; for `c = -(j+1)` it is `[j+1][j]`. -/
def cellRate (b : ℕ → R) : ℤ → R
  | Int.ofNat c => b c * b (c + 1)
  | Int.negSucc j => b (j + 1) * b j

/-- The rate of a diagram: the sum over its cells `(i, j)`, of content `j - i`. -/
def rate (b : ℕ → R) (μ : YoungDiagram) : R := ∑ c ∈ μ.cells, cellRate b ((c.2 : ℤ) - c.1)

theorem br_mul (q r : R) (k : ℕ) : (q - r) * br q r k = q ^ k - r ^ k := by
  induction k with
  | zero => simp [br]
  | succ k ih =>
    have e : br q r (k + 1) = q * br q r k + r ^ k := by
      unfold br
      rw [sum_range_succ, mul_sum, Nat.add_sub_cancel, Nat.sub_self, pow_zero, one_mul]
      congr 1
      refine sum_congr rfl fun i hi => ?_
      have := mem_range.mp hi
      rw [← mul_assoc, ← pow_succ', show k - 1 - i + 1 = k - i by omega]
    rw [e, pow_succ, pow_succ]
    linear_combination q * ih

/-- The diagram `(2,2)`. -/
def square : YoungDiagram := YoungDiagram.ofRowLens [2, 2] (by decide)

/-- **The rate is not a function of the spin.** Both diagrams have two equal rows, so spin `0`. The rates
are `0` and `[1][2]`, and `[1][2] = q + r`. -/
theorem rate_not_spin (q r : R) : rate (br q r) ⊥ = 0 ∧ rate (br q r) square = q + r := by
  constructor
  · simp [rate]
  · have : square.cells = {(0, 0), (0, 1), (1, 0), (1, 1)} := by decide
    have h1 : cellRate (br q r) (-1) = br q r 1 * br q r 0 := rfl
    have h2 : cellRate (br q r) 0 = br q r 0 * br q r 1 := rfl
    have h3 : cellRate (br q r) 1 = br q r 1 * br q r 2 := rfl
    simp [rate, this, h1, h2, h3, br, sum_range_succ]

end Ring

/-! ### Size, side and rate -/

/-- The longer of the first row and the first column. -/
def side (μ : YoungDiagram) : ℕ := max (μ.rowLen 0) (μ.colLen 0)

theorem cells_subset (μ : YoungDiagram) : μ.cells ⊆ range (side μ) ×ˢ range (side μ) := by
  intro c hc
  have h : (c.1, c.2) ∈ μ := (YoungDiagram.mem_cells _).mp hc
  have h1 : (0, c.2) ∈ μ := μ.up_left_mem (Nat.zero_le _) le_rfl h
  have h2 : (c.1, 0) ∈ μ := μ.up_left_mem le_rfl (Nat.zero_le _) h
  rw [mem_product, mem_range, mem_range]
  exact ⟨(YoungDiagram.mem_iff_lt_colLen.mp h2).trans_le (le_max_right _ _),
    (YoungDiagram.mem_iff_lt_rowLen.mp h1).trans_le (le_max_left _ _)⟩

/-- A diagram of side `m` has at most `m²` cells. -/
theorem card_le_side (μ : YoungDiagram) : μ.card ≤ side μ ^ 2 := by
  have := card_le_card (cells_subset μ)
  rwa [card_product, card_range, ← pow_two] at this

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem cellRate_nonneg {b : ℕ → K} (hb : ∀ k, 0 ≤ b k) (c : ℤ) : 0 ≤ cellRate b c := by
  cases c
  · exact mul_nonneg (hb _) (hb _)
  · exact mul_nonneg (hb _) (hb _)

/-- **A long side forces a large rate.** -/
theorem rate_ge {b : ℕ → K} (hb : ∀ k, 0 ≤ b k) (hm : Monotone b) (μ : YoungDiagram) {k : ℕ}
    (h : side μ = k + 2) : b (k + 1) * b k ≤ rate b μ := by
  have one : ∀ c ∈ μ.cells, cellRate b ((c.2 : ℤ) - c.1) ≤ rate b μ := fun c hc =>
    single_le_sum (f := fun c : ℕ × ℕ => cellRate b ((c.2 : ℤ) - c.1))
      (fun c _ => cellRate_nonneg hb _) hc
  rcases max_cases (μ.rowLen 0) (μ.colLen 0) with ⟨e, -⟩ | ⟨e, -⟩
  · have hc : (0, k + 1) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr
      (YoungDiagram.mem_iff_lt_rowLen.mpr (by unfold side at h; omega))
    refine le_trans ?_ (one _ hc)
    have : ((k + 1 : ℕ) : ℤ) - (0 : ℕ) = Int.ofNat (k + 1) := by simp
    simp only [this, cellRate]
    exact mul_le_mul_of_nonneg_left (hm (by omega)) (hb _)
  · have hc : (k + 1, 0) ∈ μ.cells := (YoungDiagram.mem_cells _).mpr
      (YoungDiagram.mem_iff_lt_colLen.mpr (by unfold side at h; omega))
    refine le_trans (le_of_eq ?_) (one _ hc)
    have : ((0 : ℕ) : ℤ) - (k + 1 : ℕ) = Int.negSucc k := by simp [Int.negSucc_eq]
    simp only [this, cellRate]

variable {q r : K}

theorem br_nonneg (hq : 0 ≤ q) (hr : 0 ≤ r) (k : ℕ) : 0 ≤ br q r k :=
  sum_nonneg fun _ _ => mul_nonneg (pow_nonneg hq _) (pow_nonneg hr _)

theorem br_succ_ge (hq : 0 ≤ q) (hr : 0 ≤ r) (k : ℕ) : q ^ k ≤ br q r (k + 1) := by
  have := single_le_sum (f := fun i => q ^ (k + 1 - 1 - i) * r ^ i)
    (fun i _ => mul_nonneg (pow_nonneg hq _) (pow_nonneg hr _)) (mem_range.mpr k.succ_pos)
  simpa [br] using this

theorem br_mono (hq : 1 ≤ q) (hr : 0 ≤ r) : Monotone (br q r) := by
  refine monotone_nat_of_le_succ fun k => ?_
  unfold br
  rw [sum_range_succ]
  refine le_trans (sum_le_sum fun i hi => ?_) (le_add_of_nonneg_right
    (mul_nonneg (pow_nonneg (zero_le_one.trans hq) _) (pow_nonneg hr _)))
  exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hq (by omega)) (pow_nonneg hr _)

/-- `[k] ≤ (2q)^k` for `q ≥ 1` and `0 ≤ r ≤ 1`. -/
theorem br_le (hq : 1 ≤ q) (hr : 0 ≤ r) (hr1 : r ≤ 1) (k : ℕ) : br q r k ≤ (2 * q) ^ k := by
  have h0 : (0 : K) ≤ q := zero_le_one.trans hq
  have h : br q r k ≤ ∑ _i ∈ range k, q ^ k := sum_le_sum fun i _ => by
    calc q ^ (k - 1 - i) * r ^ i ≤ q ^ (k - 1 - i) * 1 :=
          mul_le_mul_of_nonneg_left (pow_le_one₀ hr hr1) (pow_nonneg h0 _)
      _ ≤ q ^ k := by rw [mul_one]; exact pow_le_pow_right₀ hq (by omega)
  refine h.trans ?_
  rw [sum_const, card_range, nsmul_eq_mul, mul_pow]
  refine mul_le_mul_of_nonneg_right ?_ (pow_nonneg h0 _)
  exact_mod_cast (Nat.lt_two_pow_self (n := k)).le

/-- **The hook quotient is at most `(2q)^(n²)`.** Here `d ∏[h] = [1][2]⋯[n]`, and every `[h] ≥ 1`. -/
theorem dim_le (hq : 1 ≤ q) (hr : 0 ≤ r) (hr1 : r ≤ 1) {d H : K} (hd : 0 ≤ d) (hH : 1 ≤ H) (n : ℕ)
    (h : d * H = ∏ k ∈ range n, br q r (k + 1)) : d ≤ (2 * q) ^ n ^ 2 := by
  have h1 : (1 : K) ≤ 2 * q := by linarith
  have p : ∏ k ∈ range n, br q r (k + 1) ≤ (2 * q) ^ n ^ 2 := by
    calc ∏ k ∈ range n, br q r (k + 1) ≤ ∏ _k ∈ range n, (2 * q) ^ n :=
          prod_le_prod₀ (fun k _ => br_nonneg (zero_le_one.trans hq) hr _) fun k hk =>
            (br_le hq hr hr1 _).trans (pow_le_pow_right₀ h1 (mem_range.mp hk))
      _ = (2 * q) ^ n ^ 2 := by rw [prod_const, card_range, ← pow_mul, pow_two]
  exact (le_mul_of_one_le_right hd hH).trans (h.le.trans p)

/-- A diagram of side `k + 3` has a rate of at least `q^k`. -/
theorem rate_ge_pow (hq : 1 ≤ q) (hr : 0 ≤ r) (μ : YoungDiagram) {k : ℕ} (h : side μ = k + 3) :
    q ^ k ≤ rate (br q r) μ := by
  have h0 : (0 : K) ≤ q := zero_le_one.trans hq
  refine le_trans ?_ (rate_ge (br_nonneg h0 hr) (br_mono hq hr) μ (k := k + 1) h)
  have a := br_succ_ge h0 hr k
  have b : 1 ≤ br q r (k + 1 + 1) := (one_le_pow₀ hq).trans (br_succ_ge h0 hr (k + 1))
  exact a.trans (le_mul_of_one_le_left (br_nonneg h0 hr _) b)

end Order

/-- At most `2^(m²)` diagrams have side `m`: a finite set of such diagrams has at most so many. -/
theorem card_side_le (s : Finset YoungDiagram) (m : ℕ) :
    (s.filter fun μ => side μ = m).card ≤ 2 ^ m ^ 2 := by
  have : ((s.filter fun μ => side μ = m).image YoungDiagram.cells).card
      ≤ (range m ×ˢ range m).powerset.card := card_le_card fun c hc => by
    obtain ⟨μ, hμ, rfl⟩ := mem_image.mp hc
    have := cells_subset μ
    rw [(mem_filter.mp hμ).2] at this
    exact mem_powerset.mpr this
  rw [card_image_of_injective _ fun a b h => YoungDiagram.ext h, card_powerset, card_product,
    card_range, ← pow_two] at this
  exact this

/-! ## An operator with one value on each block -/

/-- The operator `∑ μ i • e i`. -/
def blockOp {S B ι : Type*} [CommRing S] [Ring B] [Algebra S B] [Fintype ι] (μ : ι → S) (e : ι → B) : B :=
  ∑ i, μ i • e i

theorem idem_mul_blockOp {S B ι : Type*} [CommRing S] [Ring B] [Algebra S B] [Fintype ι] [DecidableEq ι]
    (μ : ι → S) (e : ι → B) (ho : ∀ i j, e i * e j = if i = j then e i else 0) (k : ι) :
    e k * blockOp μ e = μ k • e k := by
  simp [blockOp, mul_sum, ho]

theorem blockOp_mul_idem {S B ι : Type*} [CommRing S] [Ring B] [Algebra S B] [Fintype ι] [DecidableEq ι]
    (μ : ι → S) (e : ι → B) (ho : ∀ i j, e i * e j = if i = j then e i else 0) (k : ι) :
    blockOp μ e * e k = μ k • e k := by
  simp [blockOp, sum_mul, ho]

#print axioms weights_are_one
#print axioms rate_not_spin
#print axioms rate_ge_pow
#print axioms dim_le
#print axioms card_side_le
end QOU.Core.HeckeTowerRates
