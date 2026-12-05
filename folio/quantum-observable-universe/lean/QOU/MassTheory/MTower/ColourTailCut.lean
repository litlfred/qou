import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The colour tail as a cut (mass-tower open question Q8, thread M3)

The nucleon colour tower is `M = Σ_k f(1/r_k)`, `r_k = J^fr_k / J^fr_{k−1}`, with the slot
`f(x) = −Li₂^q(−x) = Σ_{n ≥ 1} (−1)^{n+1} x^n / (n [n])`. This file gives the tail after `K` colours as
a two-sided cut over any linearly ordered field, with no limit taken:

* `alt_sum_bounds`: for an antitone non-negative sequence `a`, every alternating partial sum
  `Σ_{n<N} (−1)^n a_n` lies in `[0, a_0]`.
* `slot_partial_bounds`: for `q > 1` and `0 ≤ x ≤ 1`, every partial sum of the slot series lies in
  `[0, x]` (`a_n = x^{n+1}/((n+1)[n+1])` is antitone because `x ≤ 1` and `n[n]` grows).
* `tail_cut`: if the slot values `F k` lie in `[0, y_k]` and `y_k ≤ C ρ^k` for `K < k ≤ N`
  (the growth hypothesis `1/r_k ≤ C ρ^k`, `0 ≤ ρ < 1`), then
  `0 ≤ Σ_{K<k≤N} F k ≤ C ρ^{K+1} / (1 − ρ)` for every `N`.

So the tower after `K` colours is the cut `[S_K, S_K + C ρ^{K+1}/(1 − ρ)]`. The growth hypothesis is
the one input not proved here: it is checked with the fusion engine
(`computations/probes/mtower/m3_fusion/tower_tail.py`), where `1/r_k` falls by about `q^{−8}` per
colour for the proton (leading degree `4k(k+1)`) and `q^{−12}` for the neutron.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourTailCut

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Alternating partial sums of an antitone non-negative sequence lie in `[0, a 0]`. -/
theorem alt_sum_bounds (N : ℕ) : ∀ a : ℕ → K, Antitone a → (∀ n, 0 ≤ a n) →
    0 ≤ ∑ n ∈ range N, (-1) ^ n * a n ∧ ∑ n ∈ range N, (-1) ^ n * a n ≤ a 0 := by
  induction N with
  | zero => intro a _ h0; simp [h0 0]
  | succ N ih =>
    intro a ha h0
    obtain ⟨l, u⟩ := ih (fun n => a (n + 1)) (fun i j hij => ha (by omega)) (fun n => h0 _)
    have e : ∑ n ∈ range (N + 1), (-1) ^ n * a n =
        a 0 - ∑ n ∈ range N, (-1) ^ n * a (n + 1) := by
      rw [sum_range_succ']
      simp only [pow_succ, mul_neg, mul_one, neg_mul, sum_neg_distrib, pow_zero, one_mul]
      ring
    have h01 : a 1 ≤ a 0 := ha (by norm_num)
    simp only [zero_add] at u
    rw [e]
    constructor <;> linarith

/-- The symmetric `q`-integer `[n] = (q^n − q^{−n})/(q − q^{−1})`. -/
noncomputable def qint (q : K) (n : ℕ) : K := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

theorem qint_pos {q : K} (hq : 1 < q) (n : ℕ) (hn : 1 ≤ n) : 0 < qint q n := by
  have hq0 : 0 < q := by linarith
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hd : 0 < q - q⁻¹ := by linarith
  unfold qint
  apply div_pos _ hd
  have h1 : 1 ≤ q ^ n := one_le_pow₀ hq.le
  have h2 : q⁻¹ ^ n < 1 := pow_lt_one₀ hi0.le hi (by omega)
  linarith

theorem qint_mono {q : K} (hq : 1 < q) (n : ℕ) : qint q n ≤ qint q (n + 1) := by
  have hq0 : 0 < q := by linarith
  have hi0 : 0 < q⁻¹ := inv_pos.mpr hq0
  have hi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hd : 0 < q - q⁻¹ := by linarith
  unfold qint
  apply div_le_div_of_nonneg_right _ hd.le
  have a1 : q ^ n ≤ q ^ (n + 1) := pow_le_pow_right₀ hq.le (by omega)
  have a2 : q⁻¹ ^ (n + 1) ≤ q⁻¹ ^ n := pow_le_pow_of_le_one hi0.le hi.le (by omega)
  linarith

/-- The `n`-th slot coefficient `x^{n+1} / ((n+1) [n+1])` (0-indexed). -/
noncomputable def slotTerm (q x : K) (n : ℕ) : K := x ^ (n + 1) / ((n + 1 : K) * qint q (n + 1))

theorem slotTerm_antitone {q x : K} (hq : 1 < q) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    Antitone (slotTerm q x) := by
  apply antitone_nat_of_succ_le
  intro n
  unfold slotTerm
  have p1 : 0 < qint q (n + 1) := qint_pos hq _ (by omega)
  have p2 : qint q (n + 1) ≤ qint q (n + 1 + 1) := qint_mono hq _
  have d1 : 0 < (n + 1 : K) * qint q (n + 1) := by positivity
  have dle : (n + 1 : K) * qint q (n + 1) ≤ (↑(n + 1) + 1 : K) * qint q (n + 1 + 1) := by
    have : (n + 1 : K) ≤ ↑(n + 1) + 1 := by push_cast; linarith
    exact mul_le_mul this p2 p1.le (by positivity)
  have xle : x ^ (n + 1 + 1) ≤ x ^ (n + 1) := pow_le_pow_of_le_one hx0 hx1 (by omega)
  calc x ^ (n + 1 + 1) / ((↑(n + 1) + 1 : K) * qint q (n + 1 + 1))
      ≤ x ^ (n + 1) / ((↑(n + 1) + 1 : K) * qint q (n + 1 + 1)) :=
        div_le_div_of_nonneg_right xle (by linarith)
    _ ≤ x ^ (n + 1) / ((n + 1 : K) * qint q (n + 1)) :=
        div_le_div_of_nonneg_left (by positivity) d1 dle

theorem slotTerm_nonneg {q x : K} (hq : 1 < q) (hx0 : 0 ≤ x) (n : ℕ) : 0 ≤ slotTerm q x n := by
  unfold slotTerm
  have := qint_pos hq (n + 1) (by omega)
  positivity

theorem slotTerm_zero {q x : K} (hq : 1 < q) : slotTerm q x 0 = x := by
  have hq0 : q ≠ 0 := by intro h; linarith
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    intro h; linarith
  unfold slotTerm qint
  simp [div_self hd]

/-- **Slot bound.** For `q > 1`, `0 ≤ x ≤ 1`, every partial sum of `f(x) = −Li₂^q(−x)` lies in `[0, x]`. -/
theorem slot_partial_bounds {q x : K} (hq : 1 < q) (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (N : ℕ) :
    0 ≤ ∑ n ∈ range N, (-1) ^ n * slotTerm q x n ∧ ∑ n ∈ range N, (-1) ^ n * slotTerm q x n ≤ x := by
  have h := alt_sum_bounds N (slotTerm q x) (slotTerm_antitone hq hx0 hx1) (slotTerm_nonneg hq hx0)
  rwa [slotTerm_zero hq] at h

/-- **Tail cut.** Slot values in `[0, y_k]` with `y_k ≤ C ρ^k` for `K < k`, `0 ≤ ρ < 1`: every finite
tail after `K` colours lies in `[0, C ρ^{K+1}/(1 − ρ)]`. -/
theorem tail_cut (F y : ℕ → K) (C ρ : K) (Kc : ℕ) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (hC : 0 ≤ C)
    (hF : ∀ k, Kc < k → 0 ≤ F k ∧ F k ≤ y k) (hy : ∀ k, Kc < k → y k ≤ C * ρ ^ k) (M : ℕ) :
    0 ≤ ∑ i ∈ range M, F (Kc + 1 + i) ∧
      ∑ i ∈ range M, F (Kc + 1 + i) ≤ C * ρ ^ (Kc + 1) / (1 - ρ) := by
  constructor
  · exact sum_nonneg fun i _ => (hF _ (by omega)).1
  · have hpos : 0 < 1 - ρ := by linarith
    calc ∑ i ∈ range M, F (Kc + 1 + i) ≤ ∑ i ∈ range M, C * ρ ^ (Kc + 1) * ρ ^ i :=
          sum_le_sum fun i _ => by
            rw [mul_assoc, ← pow_add]; exact ((hF _ (by omega)).2).trans (hy _ (by omega))
      _ = C * ρ ^ (Kc + 1) * ∑ i ∈ range M, ρ ^ i := by rw [mul_sum]
      _ ≤ C * ρ ^ (Kc + 1) * (1 / (1 - ρ)) := by
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          rw [le_div_iff₀ hpos]
          have := geom_sum_mul_neg ρ M
          have : 0 ≤ ρ ^ M := pow_nonneg hρ0 M
          nlinarith
      _ = C * ρ ^ (Kc + 1) / (1 - ρ) := by ring

end QOU.MTower.ColourTailCut
