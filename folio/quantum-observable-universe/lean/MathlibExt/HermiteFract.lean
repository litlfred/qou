import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.ZMod.Units
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Rat.Floor
import Mathlib.Tactic.Linarith

/-!
# Hermite's identity

For `n ≥ 1` and rational `y`, `Σ_{j<n} ⌊y + j/n⌋ = ⌊n y⌋` (`sum_floor_add_div`), equivalently
`Σ_{j<n} {y + j/n} = {n y} + (n - 1)/2` for the fractional part (`sum_fract_add_div`). It is the
distribution relation of `{·}` behind the Hasse–Davenport product formula: with
`y = <p^i t r / N>`, it matches the Stickelberger exponents of `∏_{j<n} g(χ ρ^j)` with those of
`g(χ^n) ∏_{0<j<n} g(ρ^j)`.

Proof: shifting `y` by an integer changes both sides by `n` times it, so take `0 ≤ y < 1` and
`m = ⌊n y⌋ < n`; then `⌊y + j/n⌋` is `1` exactly when `j ≥ n - m`, which happens `m` times.
-/

namespace HermiteFract

open Finset

theorem floor_add_div_of_lt {n : ℕ} (hn : 0 < n) {f : ℚ} (hf0 : 0 ≤ f) (hf1 : f < 1) (j : ℕ)
    (hj : j < n) : ⌊f + j / n⌋ = if n ≤ ⌊n * f⌋.toNat + j then 1 else 0 := by
  have hnq : (0 : ℚ) < n := by exact_mod_cast hn
  have hm0 : 0 ≤ ⌊(n : ℚ) * f⌋ := Int.floor_nonneg.2 (by positivity)
  have hm := Int.floor_le ((n : ℚ) * f)
  have hm' := Int.lt_floor_add_one ((n : ℚ) * f)
  have hcast : ((⌊(n : ℚ) * f⌋.toNat : ℕ) : ℚ) = ⌊(n : ℚ) * f⌋ := by
    rw [← Int.cast_natCast, Int.toNat_of_nonneg hm0]
  have hjn : (j : ℚ) < n := by exact_mod_cast hj
  have key : f + j / n = ((n : ℚ) * f + j) / n := by
    rw [add_div, mul_div_cancel_left₀ _ hnq.ne']
  have hfn : (n : ℚ) * f < n := by nlinarith
  rw [key]
  split_ifs with h
  · have h' : (n : ℚ) ≤ ⌊(n : ℚ) * f⌋ + j := by rw [← hcast]; exact_mod_cast h
    rw [Int.floor_eq_iff, Int.cast_one, le_div_iff₀ hnq, div_lt_iff₀ hnq]
    constructor <;> linarith
  · push_neg at h
    have h' : ((⌊(n : ℚ) * f⌋.toNat + j : ℕ) : ℚ) + 1 ≤ n := by exact_mod_cast h
    push_cast at h'
    rw [hcast] at h'
    rw [Int.floor_eq_iff, Int.cast_zero, le_div_iff₀ hnq, div_lt_iff₀ hnq]
    constructor <;> nlinarith

/-- **Hermite's identity** for `0 ≤ f < 1`. -/
theorem sum_floor_add_div_of_lt {n : ℕ} (hn : 0 < n) {f : ℚ} (hf0 : 0 ≤ f) (hf1 : f < 1) :
    ∑ j ∈ range n, ⌊f + j / n⌋ = ⌊(n : ℚ) * f⌋ := by
  have hnq : (0 : ℚ) < n := by exact_mod_cast hn
  have hm0 : 0 ≤ ⌊(n : ℚ) * f⌋ := Int.floor_nonneg.2 (by positivity)
  have hmn : ⌊(n : ℚ) * f⌋.toNat ≤ n := by
    have : ⌊(n : ℚ) * f⌋ < n := Int.floor_lt.2 (by push_cast; nlinarith)
    omega
  rw [sum_congr rfl fun j hj => floor_add_div_of_lt hn hf0 hf1 j (mem_range.1 hj),
    ← sum_filter, sum_const, nsmul_eq_mul, mul_one]
  have : (range n).filter (fun j => n ≤ ⌊(n : ℚ) * f⌋.toNat + j) =
      Ico (n - ⌊(n : ℚ) * f⌋.toNat) n := by
    ext j
    simp only [mem_filter, mem_range, mem_Ico]
    omega
  rw [this, Nat.card_Ico, Nat.sub_sub_self hmn, Int.toNat_of_nonneg hm0]

/-- **Hermite's identity.** `Σ_{j<n} ⌊y + j/n⌋ = ⌊n y⌋` for `n ≥ 1`. -/
theorem sum_floor_add_div {n : ℕ} (hn : 0 < n) (y : ℚ) :
    ∑ j ∈ range n, ⌊y + j / n⌋ = ⌊(n : ℚ) * y⌋ := by
  have h := sum_floor_add_div_of_lt hn (Int.fract_nonneg y) (Int.fract_lt_one y)
  have e1 : ∀ j : ℕ, ⌊y + j / n⌋ = ⌊y⌋ + ⌊Int.fract y + j / n⌋ := fun j => by
    rw [← Int.floor_intCast_add, ← add_assoc, Int.floor_add_fract]
  have e2 : ⌊(n : ℚ) * y⌋ = n * ⌊y⌋ + ⌊(n : ℚ) * Int.fract y⌋ := by
    rw [← Int.floor_intCast_add]
    congr 1
    rw [Int.fract]
    push_cast
    ring
  rw [sum_congr rfl fun j _ => e1 j, sum_add_distrib, sum_const, card_range, h, e2, nsmul_eq_mul]

/-- **Hermite's identity for fractional parts.**
`Σ_{j<n} {y + j/n} = {n y} + (n - 1)/2` for `n ≥ 1`. -/
theorem sum_fract_add_div {n : ℕ} (hn : 0 < n) (y : ℚ) :
    ∑ j ∈ range n, Int.fract (y + j / n) = Int.fract ((n : ℚ) * y) + ((n : ℚ) - 1) / 2 := by
  have hnq : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have hid : ∑ x ∈ range n, (x : ℚ) / n = ((n : ℚ) - 1) / 2 := by
    rw [← sum_div, ← Nat.cast_sum]
    have h2 := Finset.sum_range_id_mul_two n
    have h2' : ((∑ i ∈ range n, i : ℕ) : ℚ) * 2 = n * ((n : ℚ) - 1) := by
      rw [← Nat.cast_ofNat, ← Nat.cast_mul, h2, Nat.cast_mul, Nat.cast_sub hn, Nat.cast_one]
    rw [div_eq_div_iff hnq two_ne_zero]
    linarith
  have hfl := congrArg (Int.cast : ℤ → ℚ) (sum_floor_add_div hn y)
  rw [Int.cast_sum] at hfl
  simp only [Int.fract, sum_sub_distrib, sum_add_distrib, sum_const, card_range, nsmul_eq_mul]
  rw [hfl, hid]
  ring

/-- `{y + k/n}` only depends on `k` modulo `n`. -/
theorem fract_add_div_mod {n : ℕ} (hn : 0 < n) (y : ℚ) (k : ℕ) :
    Int.fract (y + k / n) = Int.fract (y + (k % n : ℕ) / n) := by
  have hnq : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  conv_lhs => rw [← Nat.div_add_mod k n]
  rw [Nat.cast_add, Nat.cast_mul, add_div, mul_div_cancel_left₀ _ hnq, ← add_assoc,
    add_right_comm, Int.fract_add_natCast]

/-- A sum over `0, …, n-1` of a function of the residue modulo `n` is a sum over `ZMod n`. -/
theorem sum_range_eq_sum_zmod {M : Type*} [AddCommMonoid M] {n : ℕ} [NeZero n]
    (h : ZMod n → M) : ∑ j ∈ range n, h (j : ZMod n) = ∑ x : ZMod n, h x := by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by have := NeZero.pos n; omega⟩
  rw [← Fin.sum_univ_eq_sum_range (fun i => h (i : ZMod (n + 1)))]
  exact Fintype.sum_congr _ _ fun i => congrArg h (ZMod.natCast_zmod_val (n := n + 1) i)

/-- **Multiplying the shifts by a unit modulo `n` permutes them.** For `m` prime to `n`,
`Σ_{j<n} {y + jm/n} = Σ_{j<n} {y + j/n}`. -/
theorem sum_fract_add_mul_div {n m : ℕ} (hn : 0 < n) (hm : m.Coprime n) (y : ℚ) :
    ∑ j ∈ range n, Int.fract (y + ((j * m : ℕ) : ℚ) / n) =
      ∑ j ∈ range n, Int.fract (y + (j : ℚ) / n) := by
  haveI : NeZero n := ⟨hn.ne'⟩
  set h : ZMod n → ℚ := fun x => Int.fract (y + (x.val : ℚ) / n)
  have hk : ∀ k : ℕ, Int.fract (y + (k : ℚ) / n) = h (k : ZMod n) := fun k => by
    simp only [h, ZMod.val_natCast]
    exact fract_add_div_mod hn y k
  simp_rw [hk, Nat.cast_mul]
  rw [sum_range_eq_sum_zmod (fun x : ZMod n => h (x * (m : ZMod n))), sum_range_eq_sum_zmod h]
  refine Fintype.sum_equiv (Units.mulRight (ZMod.unitOfCoprime m hm)) (fun x => h (x * (m : ZMod n)))
    h fun x => ?_
  rfl

/-- **Hermite's identity with a unit step.** For `m` prime to `n`,
`Σ_{j<n} {y + jm/n} = {n y} + (n - 1)/2`. -/
theorem sum_fract_add_mul_div' {n m : ℕ} (hn : 0 < n) (hm : m.Coprime n) (y : ℚ) :
    ∑ j ∈ range n, Int.fract (y + ((j * m : ℕ) : ℚ) / n) =
      Int.fract ((n : ℚ) * y) + ((n : ℚ) - 1) / 2 := by
  rw [sum_fract_add_mul_div hn hm, sum_fract_add_div hn]

end HermiteFract
