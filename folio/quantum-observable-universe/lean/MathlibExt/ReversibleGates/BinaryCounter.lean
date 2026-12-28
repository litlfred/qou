import MathlibExt.ReversibleGates.PairStep
import Mathlib.Algebra.BigOperators.Intervals

/-!
# A binary counter made of Toffoli gates

The circuit `count l m` adds the bits on the cells `l` to a counter of `m` binary digits. For each cell the carry runs through the
counter: a Toffoli gate writes the next carry on a fresh wire, and a second one, with a control that holds `1`, adds the carry to the
digit. The circuit has `2 m` Toffoli gates for each cell.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace MathlibExt.ReversibleGates

/-- The wires of the counter: the cells, the digits, the carries of each cell, and one wire that holds `1`. -/
inductive Wire (α : Type*)
  | cell (a : α)
  | digit (i : ℕ)
  | carry (a : α) (i : ℕ)
  | one
  deriving DecidableEq

namespace Counter

open Wire

variable {α : Type*} [DecidableEq α]

/-- The incoming carry of digit `i`; for digit `0` it is the cell itself. -/
def cw (a : α) : ℕ → Wire α
  | 0 => cell a
  | i + 1 => carry a i

/-- Add the bit on the cell `a` to the `m` digits. -/
def inc (a : α) : ℕ → List (Finset (Wire α) × Wire α)
  | 0 => []
  | m + 1 => inc a m ++ [({cw a m, digit m}, carry a m), ({cw a m, one}, digit m)]

/-- Add the bits on all cells of the list. -/
def count (l : List α) (m : ℕ) : List (Finset (Wire α) × Wire α) := l.flatMap fun a => inc a m

/-- The number on the first `m` digits. -/
def val (m : ℕ) (x : Wire α → Bool) : ℕ := ∑ i ∈ Finset.range m, 2 ^ i * (x (digit i)).toNat

theorem inc_length (a : α) (m : ℕ) : (inc a m).length = 2 * m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [inc, List.length_append, ih]; rfl

theorem count_length (l : List α) (m : ℕ) : (count l m).length = 2 * m * l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => rw [count, List.flatMap_cons, List.length_append, inc_length, ← count, ih, List.length_cons]; ring

omit [DecidableEq α] in
theorem cw_ne_digit (a : α) (i j : ℕ) : cw a i ≠ digit j := by cases i <;> exact fun h => Wire.noConfusion h
omit [DecidableEq α] in
theorem cw_ne_one (a : α) (i : ℕ) : cw a i ≠ one := by cases i <;> exact fun h => Wire.noConfusion h
omit [DecidableEq α] in
theorem cw_ne_carry (a : α) (i : ℕ) : cw a i ≠ carry a i := by
  cases i with
  | zero => exact fun h => Wire.noConfusion h
  | succ i => exact fun h => by injection h with _ h; exact absurd h (Nat.ne_of_lt (Nat.lt_succ_self i))

/-- Every gate of the counter is a Toffoli gate: two controls, and a target that is not one of them. -/
theorem inc_toffoli (a : α) (m : ℕ) : ∀ g ∈ inc a m, g.2 ∉ g.1 ∧ g.1.card = 2 := by
  induction m with
  | zero => exact fun g hg => absurd hg List.not_mem_nil
  | succ m ih =>
    intro g hg
    rw [inc, List.mem_append, List.mem_cons, List.mem_singleton] at hg
    rcases hg with hg | rfl | rfl
    · exact ih g hg
    · refine ⟨fun h => ?_, Finset.card_pair (cw_ne_digit a m m)⟩
      rcases Finset.mem_insert.1 h with h | h
      · exact cw_ne_carry a m h.symm
      · exact Wire.noConfusion (Finset.mem_singleton.1 h)
    · refine ⟨fun h => ?_, Finset.card_pair (cw_ne_one a m)⟩
      rcases Finset.mem_insert.1 h with h | h
      · exact cw_ne_digit a m m h.symm
      · exact Wire.noConfusion (Finset.mem_singleton.1 h)

theorem ctrl_pair {ι : Type*} [DecidableEq ι] {a b t : ι} (ha : a ≠ t) (hb : b ≠ t) (x : ι → Bool) :
    ctrl {a, b} t x = (x a && x b) := by
  rw [show ({a, b} : Finset ι) = {a} ∪ {b} from rfl, ctrl_union, ctrl_singleton ha, ctrl_singleton hb]

/-- **One addition.** The digits and the last carry hold the sum. -/
theorem inc_spec (a : α) (m : ℕ) (x : Wire α → Bool) (h1 : x one = true) (hc : ∀ i < m, x (carry a i) = false) :
    val m (run (inc a m) x) + 2 ^ m * (run (inc a m) x (cw a m)).toNat = val m x + (x (cell a)).toNat ∧
      ∀ u, (∀ i < m, u ≠ digit i ∧ u ≠ carry a i) → run (inc a m) x u = x u := by
  induction m with
  | zero => exact ⟨by simp [val, inc, run, cw], fun u _ => rfl⟩
  | succ m ih =>
    obtain ⟨e, o⟩ := ih fun i hi => hc i (Nat.lt_succ_of_lt hi)
    rw [inc, run_append]
    generalize hy : run (inc a m) x = y at e o
    have y1 : y one = true := by rw [o one fun i _ => ⟨fun h => Wire.noConfusion h, fun h => Wire.noConfusion h⟩]; exact h1
    have yd : y (digit m) = x (digit m) :=
      o _ fun i hi => ⟨fun h => by injection h with h; omega, fun h => Wire.noConfusion h⟩
    have yc : y (carry a m) = false := by
      rw [o _ fun i hi => ⟨fun h => Wire.noConfusion h, fun h => by injection h with _ h; omega⟩]; exact hc m (Nat.lt_succ_self m)
    have z : run [(({cw a m, digit m} : Finset (Wire α)), carry a m), ({cw a m, one}, digit m)] y = fun u =>
        if u = digit m then xor (y (digit m)) (y (cw a m)) else if u = carry a m then y (cw a m) && y (digit m) else y u := by
      funext u
      change gate {cw a m, one} (digit m) (gate {cw a m, digit m} (carry a m) y) u = _
      have k1 : ∀ v, gate {cw a m, digit m} (carry a m) y v = if v = carry a m then y (cw a m) && y (digit m) else y v := fun v => by
        rw [gate_apply, ctrl_pair (cw_ne_carry a m) (fun h => Wire.noConfusion h), yc, Bool.false_xor]
      rw [gate_apply, ctrl_pair (cw_ne_digit a m m) (fun h => Wire.noConfusion h), k1, k1, k1, k1, if_neg (cw_ne_carry a m),
        if_neg (fun h => Wire.noConfusion h : (one : Wire α) ≠ carry a m),
        if_neg (fun h => Wire.noConfusion h : (digit m : Wire α) ≠ carry a m), y1, Bool.and_true]
    rw [z]
    refine ⟨?_, fun u hu => ?_⟩
    · have v1 : val m (fun u => if u = digit m then xor (y (digit m)) (y (cw a m)) else
          if u = carry a m then y (cw a m) && y (digit m) else y u) = val m y := by
        refine Finset.sum_congr rfl fun i hi => ?_
        have hi := Finset.mem_range.1 hi
        beta_reduce
        rw [if_neg (fun h => by injection h with h; omega : (digit i : Wire α) ≠ digit m),
          if_neg (fun h => Wire.noConfusion h : (digit i : Wire α) ≠ carry a m)]
      have v2 : ∀ w : Wire α → Bool, val (m + 1) w = val m w + 2 ^ m * (w (digit m)).toNat := fun w => Finset.sum_range_succ _ _
      rw [v2, v2, v1, if_pos rfl]
      change _ + _ + 2 ^ (m + 1) * (if carry a m = digit m then _ else if carry a m = carry a m then _ else _ : Bool).toNat = _
      rw [if_neg (fun h => Wire.noConfusion h : (carry a m : Wire α) ≠ digit m), if_pos rfl, ← yd]
      have key : ∀ p q : Bool, (xor p q).toNat + 2 * (q && p).toNat = p.toNat + q.toNat := by decide
      have := key (y (digit m)) (y (cw a m))
      rw [pow_succ]
      calc val m y + 2 ^ m * (xor (y (digit m)) (y (cw a m))).toNat + 2 ^ m * 2 * (y (cw a m) && y (digit m)).toNat
          = val m y + 2 ^ m * ((xor (y (digit m)) (y (cw a m))).toNat + 2 * (y (cw a m) && y (digit m)).toNat) := by ring
        _ = (val m y + 2 ^ m * (y (cw a m)).toNat) + 2 ^ m * (y (digit m)).toNat := by rw [this]; ring
        _ = _ := by rw [e]; ring
    · beta_reduce
      rw [if_neg (hu m (Nat.lt_succ_self m)).1, if_neg (hu m (Nat.lt_succ_self m)).2]
      exact o u fun i hi => hu i (Nat.lt_succ_of_lt hi)

/-- All additions: the counter holds the sum modulo `2 ^ m`, and only digits and carries change. -/
theorem count_spec (l : List α) (hl : l.Nodup) (m : ℕ) (x : Wire α → Bool) (h1 : x one = true)
    (hc : ∀ a ∈ l, ∀ i < m, x (carry a i) = false) :
    val m (run (count l m) x) ≡ val m x + l.countP (fun a => x (cell a)) [MOD 2 ^ m] ∧
      ∀ u, (∀ i < m, u ≠ digit i ∧ ∀ a ∈ l, u ≠ carry a i) → run (count l m) x u = x u := by
  induction l generalizing x with
  | nil => exact ⟨Nat.ModEq.refl _, fun u _ => rfl⟩
  | cons a l ih =>
    obtain ⟨e, o⟩ := inc_spec a m x h1 (hc a List.mem_cons_self)
    rw [count, List.flatMap_cons, run_append, ← count]
    generalize run (inc a m) x = y at e o
    have hal : a ∉ l := (List.nodup_cons.1 hl).1
    obtain ⟨e', o'⟩ := ih (List.nodup_cons.1 hl).2 y
      (by rw [o one fun i _ => ⟨fun h => Wire.noConfusion h, fun h => Wire.noConfusion h⟩]; exact h1)
      (fun b hb i hi => by
        rw [o _ fun j _ => ⟨fun h => Wire.noConfusion h, fun h => by injection h with h; exact hal (h ▸ hb)⟩]
        exact hc b (List.mem_cons_of_mem _ hb) i hi)
    have cells : ∀ b, y (cell b) = x (cell b) := fun b => o _ fun i _ => ⟨fun h => Wire.noConfusion h, fun h => Wire.noConfusion h⟩
    refine ⟨?_, fun u hu => ?_⟩
    · have s1 : val m y ≡ val m x + (x (cell a)).toNat [MOD 2 ^ m] := by
        rw [← e]; exact (Nat.ModEq.symm (Nat.ModEq.trans (Nat.ModEq.add_left _ ((Nat.modEq_zero_iff_dvd).2 (Dvd.intro _ rfl)))
          (by rw [add_zero])))
      have s2 : (l.countP fun a => y (cell a)) = l.countP fun a => x (cell a) := by simp only [cells]
      have s3 : ((a :: l).countP fun a => x (cell a)) = (x (cell a)).toNat + l.countP fun a => x (cell a) := by
        rw [List.countP_cons]; cases x (cell a) <;> simp [add_comm]
      rw [s2] at e'
      rw [s3, ← add_assoc]
      exact e'.trans (s1.add_right _)
    · rw [o' u fun i hi => ⟨(hu i hi).1, fun b hb => (hu i hi).2 b (List.mem_cons_of_mem _ hb)⟩]
      exact o u fun i hi => ⟨(hu i hi).1, (hu i hi).2 a List.mem_cons_self⟩

omit [DecidableEq α] in
theorem val_lt (m : ℕ) (x : Wire α → Bool) : val m x < 2 ^ m := by
  induction m with
  | zero => exact Nat.zero_lt_one
  | succ m ih =>
    rw [val, Finset.sum_range_succ, ← val, pow_succ]
    have : (x (digit m)).toNat ≤ 1 := Bool.toNat_le _
    have := Nat.mul_le_mul_left (2 ^ m) this
    omega

theorem digit_step (k m : ℕ) : k % 2 ^ (m + 1) = k % 2 ^ m + 2 ^ m * (k.testBit m).toNat := by
  rw [Nat.mod_pow_succ, Nat.testBit_eq_decide_div_mod_eq]
  rcases Nat.mod_two_eq_zero_or_one (k / 2 ^ m) with h | h <;> rw [h] <;> rfl

omit [DecidableEq α] in
theorem digits_of_val (m k : ℕ) (x : Wire α → Bool) (h : val m x = k % 2 ^ m) : ∀ i < m, x (digit i) = k.testBit i := by
  induction m with
  | zero => exact fun i hi => absurd hi (Nat.not_lt_zero i)
  | succ m ih =>
    rw [val, Finset.sum_range_succ, ← val, digit_step] at h
    have a1 := val_lt m x
    have a2 : k % 2 ^ m < 2 ^ m := Nat.mod_lt _ (Nat.two_pow_pos m)
    have a3 : val m x = k % 2 ^ m ∧ x (digit m) = k.testBit m := by
      revert h
      cases x (digit m) <;> cases k.testBit m <;> simp <;> omega
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact ih a3.1 i hi
    · exact a3.2

/-- **The counter.** From digits and carries that hold `0`, the circuit of `2 m` Toffoli gates for each cell writes the first `m` binary
digits of the number of live cells, and it changes no cell. -/
theorem count_digits (l : List α) (hl : l.Nodup) (m : ℕ) (x : Wire α → Bool) (h1 : x one = true) (hd : ∀ i < m, x (digit i) = false)
    (hc : ∀ a ∈ l, ∀ i < m, x (carry a i) = false) :
    (∀ i < m, run (count l m) x (digit i) = (l.countP fun a => x (cell a)).testBit i) ∧
      (∀ a, run (count l m) x (cell a) = x (cell a)) ∧ run (count l m) x one = true := by
  obtain ⟨e, o⟩ := count_spec l hl m x h1 hc
  have v0 : val m x = 0 := Finset.sum_eq_zero fun i hi => by rw [hd i (Finset.mem_range.1 hi)]; rfl
  rw [v0, zero_add] at e
  refine ⟨digits_of_val m _ _ ?_, fun a => o _ fun i _ => ⟨fun h => Wire.noConfusion h, fun b _ h => Wire.noConfusion h⟩, ?_⟩
  · rw [← Nat.mod_eq_of_lt (val_lt m _)]; exact e
  · rw [o _ fun i _ => ⟨fun h => Wire.noConfusion h, fun b _ h => Wire.noConfusion h⟩]; exact h1

end Counter

end MathlibExt.ReversibleGates
