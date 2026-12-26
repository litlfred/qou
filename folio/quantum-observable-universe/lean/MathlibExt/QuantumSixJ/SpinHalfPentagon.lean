/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QuantumCharacteristic

/-!
# The pentagon identity with one edge of colour zero or one

Five vertices `0, …, 4` have ten edges with a colour each.  The pentagon identity compares the
three tetrahedra around the edge `13`, summed over its colour, with the two tetrahedra that share
the face `024`.  Everything is stated at a quantum characteristic `r`: `[r] = 0` and
`[1], …, [r - 1]` are units, where `r = 0` means that all `[n]`, `n ≥ 1`, are units.

## Main results

* `pentagon_edge_one`: the identity when the edge between the last two vertices has colour `1`.
  Only two terms of the sum survive, and the identity is one of the three contiguous relations of
  the Racah sum.
* `pentagon_edge_zero`: the same when that edge has colour `0`; only one term survives.

## References

* [kauffmanlins1994] L. H. Kauffman, S. L. Lins, *Temperley–Lieb Recoupling Theory and Invariants
  of 3-Manifolds*, Annals of Mathematics Studies 134, Princeton 1994, Ch. 6 and 7.
-/

set_option autoImplicit false

namespace MathlibExt.QuantumSixJ

open Finset

variable {R : Type*} [CommRing R] {δ : R} {r : ℕ}

/-- One term of the pentagon sum for five vertices `0, …, 4`: the three tetrahedra that contain
the edge `13`, with the weights of the three faces and of the loop that contain it.  The colour of
the edge `13` is `x`. -/
noncomputable def pentTerm (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℤ) : R :=
  loopZ δ x * (tri δ c01 c03 x * tri δ c12 x c23 * tri δ x c14 c34) *
    (tetZ δ c01 c02 c03 c12 x c23 * tetZ δ c01 c03 c04 x c14 c34 * tetZ δ c12 x c14 c23 c24 c34)

/-- The other side of the pentagon: the two tetrahedra that share the face `024`. -/
noncomputable def pentPair (δ : R) (c01 c02 c03 c04 c12 c14 c23 c24 c34 : ℤ) : R :=
  tri δ c02 c04 c24 * (tetZ δ c01 c02 c04 c12 c14 c24 * tetZ δ c02 c03 c04 c23 c24 c34)

/-- The range of summation: every colour that can occur when `r = 0`, and `x ≤ r - 2` if
`r > 0`. -/
abbrev Cut (r N : ℕ) (c : ℤ) : Prop := (r = 0 ∧ c < N) ∨ (r ≠ 0 ∧ N + 1 = r)

/-- A sum over the naturals with at most two nonzero terms, at `j + 1` and `j - 1`. -/
theorem sum_range_eq_two (f : ℤ → R) {j : ℤ} (hj : 0 ≤ j) (N : ℕ)
    (h : ∀ x : ℤ, 0 ≤ x → x ≠ j + 1 → x ≠ j - 1 → f x = 0) (hN : ∀ x : ℤ, N ≤ x → f x = 0)
    (hneg : f (-1) = 0) : ∑ x ∈ range N, f x = f (j + 1) + f (j - 1) := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hj
  cases n with
  | zero =>
    rw [show ((0 : ℕ) : ℤ) - 1 = -1 by norm_num, hneg, add_zero,
      sum_eq_single (f := fun x : ℕ => f x) 1
        (fun x _ hx => h x (by omega) (by push_cast; omega) (by push_cast; omega))
        (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))]
    norm_num
  | succ n =>
    rw [sum_eq_add (f := fun x : ℕ => f x) (n + 2) n (by omega)
      (fun x _ hx => h x (by omega) (by push_cast; omega) (by push_cast; omega))
      (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))
      (fun hx => hN _ (by rw [mem_range, not_lt] at hx; exact_mod_cast hx))]
    push_cast; congr 2; ring

section
variable (hu : ∀ n : ℕ, r = 0 ∨ n + 1 < r → IsUnit (qInt δ (n + 1))) (hr : qInt δ r = 0)
include hu hr

/-- A term vanishes when one of the faces of its three tetrahedra is bad. -/
theorem pentTerm_eq_zero {c01 c02 c03 c04 c12 c14 c23 c24 c34 x : ℤ} (h01 : Col r c01)
    (h02 : Col r c02) (h03 : Col r c03) (h04 : Col r c04) (h12 : Col r c12) (h14 : Col r c14)
    (h23 : Col r c23) (h24 : Col r c24) (h34 : Col r c34) (hx : r = 0 ∨ x < r)
    (h : ¬((Good r c01 c03 x ∧ Good r c12 x c23 ∧ Good r x c14 c34) ∧ Good r c01 c02 c12 ∧
      Good r c01 c04 c14 ∧ Good r c12 c14 c24 ∧ Good r c03 c04 c34 ∧ Good r c23 c24 c34)) :
    pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 c34 x = 0 := by
  unfold pentTerm
  by_cases k1 : Good r c01 c02 c12 ∧ Good r c01 c03 x ∧ Good r c02 c03 c23 ∧ Good r c12 x c23
  swap
  · rw [tetZ_eq_zero hu hr h01.lt h02.lt h03.lt h12.lt hx h23.lt k1]; ring
  by_cases k2 : Good r c01 c03 x ∧ Good r c01 c04 c14 ∧ Good r c03 c04 c34 ∧ Good r x c14 c34
  swap
  · rw [tetZ_eq_zero hu hr h01.lt h03.lt h04.lt hx h14.lt h34.lt k2]; ring
  by_cases k3 : Good r c12 x c23 ∧ Good r c12 c14 c24 ∧ Good r x c14 c34 ∧ Good r c23 c24 c34
  swap
  · rw [tetZ_eq_zero hu hr h12.lt hx h14.lt h23.lt h24.lt h34.lt k3]; ring
  exact absurd ⟨⟨k1.2.1, k1.2.2.2, k2.2.2.2⟩, k1.1, k2.2.1, k3.2.1, k2.2.2.1, k3.2.2.2⟩ h

/-- When the last edge has colour one, only the terms at `c14 + 1` and `c14 - 1` are left; one of
them may be zero. -/
theorem sum_pentTerm_one {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h01 : Col r c01)
    (h02 : Col r c02) (h03 : Col r c03) (h04 : Col r c04) (h12 : Col r c12) (h14 : Col r c14)
    (h23 : Col r c23) (h24 : Col r c24) (h1 : Col r 1) {N : ℕ} (hN : Cut r N (c01 + c03)) :
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x =
      pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 + 1) +
        pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1) := by
  have z : ∀ x : ℤ, (r = 0 ∨ x < r) →
      ¬(Good r c01 c03 x ∧ Good r c12 x c23 ∧ Good r x c14 1) →
      pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 := fun x hx h =>
    pentTerm_eq_zero hu hr h01 h02 h03 h04 h12 h14 h23 h24 h1 hx fun k => h k.1
  let f : ℤ → R := fun x =>
    if x < N then pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x else 0
  have e : ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x
      = ∑ x ∈ range N, f x :=
    sum_congr rfl fun x hx => (if_pos (by rw [mem_range] at hx; exact_mod_cast hx)).symm
  have cutoff : ∀ x : ℤ, x = c14 + 1 ∨ x = c14 - 1 → ¬x < N →
      pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 := fun x hx hx' =>
    z x (by omega) (by omega)
  refine e.trans ((sum_range_eq_two f h14.1 N ?_ (fun x hx => if_neg (by omega)) ?_).trans ?_)
  · intro x hx k1 k2
    dsimp only [f]
    split_ifs with h
    · exact z x (by omega) (by omega)
    · rfl
  · dsimp only [f]
    split_ifs
    · exact z _ (by omega) (by omega)
    · rfl
  · dsimp only [f]
    congr 1
    · split_ifs with h
      · rfl
      · exact (cutoff _ (Or.inl rfl) h).symm
    · split_ifs with h
      · rfl
      · exact (cutoff _ (Or.inr rfl) h).symm

/-- The two terms add up to the other side, when the parities are right. -/
theorem pentTerm_add_pentTerm {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h01 : Col r c01)
    (h02 : Col r c02) (h03 : Col r c03) (h04 : Col r c04) (h12 : Col r c12) (h14 : Col r c14)
    (h23 : Col r c23) (h24 : Col r c24) (h1 : Col r 1) {α A B C : ℤ} (hα : c01 + c02 + c12 = 2 * α)
    (hA : c01 + c04 + c14 = 2 * A) (hB : c12 + c14 + c24 = 2 * B) (hC : c02 + c04 + c24 = 2 * C)
    (h3 : (c03 = c04 + 1 ∨ c03 = c04 - 1) ∧ (c23 = c24 + 1 ∨ c23 = c24 - 1)) :
    pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 + 1) +
        pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1) =
      pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 1 := by
  have hunit : IsUnit (zInt δ (c14 + 1)) := by
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h14.1
    exact hu n (by omega)
  refine hunit.mul_left_cancel ?_
  -- the three long tetrahedra are zero if one of their faces is bad
  have zu : _ → tetZ δ c01 c02 c03 c12 (c14 + 1) c23 = 0 :=
    tetZ_eq_zero hu hr h01.lt h02.lt h03.lt h12.lt (by omega) h23.lt
  have zd : _ → tetZ δ c01 c02 c03 c12 (c14 - 1) c23 = 0 :=
    tetZ_eq_zero hu hr h01.lt h02.lt h03.lt h12.lt (by omega) h23.lt
  have zt : _ → tetZ δ c01 c02 c04 c12 c14 c24 = 0 :=
    tetZ_eq_zero hu hr h01.lt h02.lt h04.lt h12.lt h14.lt h24.lt
  -- the values of the four short tetrahedra, where the long one is not zero
  have val : ∀ {a i b : ℤ} {t T v : R}, (Good r a i b → tri δ a i b * t = v) →
      (¬Good r a i b → T = 0) → tri δ a i b * t * T = v * T := by
    intro a i b t T v h1 h2
    by_cases h : Good r a i b
    · rw [h1 h]
    · rw [h2 h, mul_zero, mul_zero]
  have key : ∀ {vu vu' vd vd' w : R},
      tri δ c01 c03 (c14 + 1) * tetZ δ c01 c03 c04 (c14 + 1) c14 1
          * tetZ δ c01 c02 c03 c12 (c14 + 1) c23 = vu * tetZ δ c01 c02 c03 c12 (c14 + 1) c23 →
      tri δ c12 (c14 + 1) c23 * tetZ δ c12 (c14 + 1) c14 c23 c24 1
          * tetZ δ c01 c02 c03 c12 (c14 + 1) c23 = vu' * tetZ δ c01 c02 c03 c12 (c14 + 1) c23 →
      (1 ≤ c14 → tri δ c01 c03 (c14 - 1) * tetZ δ c01 c03 c04 (c14 - 1) c14 1
          * tetZ δ c01 c02 c03 c12 (c14 - 1) c23 = vd * tetZ δ c01 c02 c03 c12 (c14 - 1) c23) →
      (1 ≤ c14 → tri δ c12 (c14 - 1) c23 * tetZ δ c12 (c14 - 1) c14 c23 c24 1
          * tetZ δ c01 c02 c03 c12 (c14 - 1) c23 = vd' * tetZ δ c01 c02 c03 c12 (c14 - 1) c23) →
      tri δ c02 c04 c24 * tetZ δ c02 c03 c04 c23 c24 1 * tetZ δ c01 c02 c04 c12 c14 c24
        = w * tetZ δ c01 c02 c04 c12 c14 c24 →
      zInt δ (c14 + 1) * w * tetZ δ c01 c02 c04 c12 c14 c24
        = vu * vu' * tetZ δ c01 c02 c03 c12 (c14 + 1) c23
          - vd * vd' * tetZ δ c01 c02 c03 c12 (c14 - 1) c23 →
      zInt δ (c14 + 1) * (pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 + 1)
          + pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1))
        = zInt δ (c14 + 1) * pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 1 := by
    intro vu vu' vd vd' w e1 e2 e3 e4 e5 e6
    have d : zInt δ (c14 + 1) * pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 - 1)
        = -(vd * vd' * tetZ δ c01 c02 c03 c12 (c14 - 1) c23) := by
      rcases (show 1 ≤ c14 ∨ c14 = 0 by omega) with h | h
      · have down := loopZ_mul_tri_down hu h (by omega)
        unfold pentTerm
        linear_combination (tri δ c01 c03 (c14 - 1) * tetZ δ c01 c03 c04 (c14 - 1) c14 1
          * (tri δ c12 (c14 - 1) c23 * tetZ δ c12 (c14 - 1) c14 c23 c24 1)
          * tetZ δ c01 c02 c03 c12 (c14 - 1) c23) * down
          - (tri δ c12 (c14 - 1) c23 * tetZ δ c12 (c14 - 1) c14 c23 c24 1) * e3 h - vd * e4 h
      · have z : tetZ δ c01 c02 c03 c12 (c14 - 1) c23 = 0 := zd (by omega)
        rw [pentTerm, z]; ring
    have u : zInt δ (c14 + 1) * pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 (c14 + 1)
        = vu * vu' * tetZ δ c01 c02 c03 c12 (c14 + 1) c23 := by
      by_cases h : r = 0 ∨ c14 + 2 < r
      · have up := loopZ_mul_tri_up hu h14.1 h
        unfold pentTerm
        linear_combination (tri δ c01 c03 (c14 + 1) * tetZ δ c01 c03 c04 (c14 + 1) c14 1
          * (tri δ c12 (c14 + 1) c23 * tetZ δ c12 (c14 + 1) c14 c23 c24 1)
          * tetZ δ c01 c02 c03 c12 (c14 + 1) c23) * up
          + (tri δ c12 (c14 + 1) c23 * tetZ δ c12 (c14 + 1) c14 c23 c24 1) * e1 + vu * e2
      · have z : tetZ δ c01 c02 c03 c12 (c14 + 1) c23 = 0 := zu (by omega)
        rw [pentTerm, z]; ring
    rw [mul_add, d, u]
    unfold pentPair
    linear_combination -zInt δ (c14 + 1) * e5 - e6
  obtain ⟨rfl | rfl, rfl | rfl⟩ := h3
  · -- both up
    refine key (vu := zInt δ (A - c01 + 1)) (vu' := zInt δ (B - c12 + 1))
      (vd := zInt δ (A - c14 + 1)) (vd' := zInt δ (B - c14 + 1)) (w := -zInt δ (C + 2))
      (val (tri_mul_tetZ_up_up hu hA h04.1)
        fun h => zu fun k => h k.2.1)
      (val (tri_mul_tetZ_up_up hu hB h14.1)
        fun h => zu fun k => h k.2.2.2)
      (fun h1 => val (tri_mul_tetZ_up_down hu hA h04.1)
        fun h => zd fun k => h k.2.1)
      (fun h1 => val (tri_mul_tetZ_down_up hu hB h1)
        fun h => zd fun k => h k.2.2.2)
      (val (fun h => ?_)
        fun h => zt fun k => h k.2.2.1)
      (tetZ_up_up δ hα hA hB hC (by omega))
    have e := tri_mul_tetZ_down_down hu (x := c02) (i := c04 + 1) (j := c24 + 1)
      (a := C + 1) (by omega) (by omega) (by simpa using h)
    rw [add_sub_cancel_right, add_sub_cancel_right] at e
    rw [tetZ_swap, e]; ring_nf
  · -- up along `03`, down along `23`
    refine key (vu := zInt δ (A - c01 + 1)) (vu' := zInt δ (B - c24 + 1))
      (vd := zInt δ (A - c14 + 1)) (vd' := -zInt δ (B + 1)) (w := zInt δ (C - c04))
      (val (tri_mul_tetZ_up_up hu hA h04.1)
        fun h => zu fun k => h k.2.1)
      (val (tri_mul_tetZ_up_down hu hB h14.1)
        fun h => zu fun k => h k.2.2.2)
      (fun h1 => val (tri_mul_tetZ_up_down hu hA h04.1)
        fun h => zd fun k => h k.2.1)
      (fun h1 => val (tri_mul_tetZ_down_down hu hB h1)
        fun h => zd fun k => h k.2.2.2)
      (val (fun h => ?_)
        fun h => zt fun k => h k.2.2.1)
      (tetZ_up_down δ hα hA hB hC (by omega))
    have e := tri_mul_tetZ_down_up hu (x := c02) (i := c04 + 1) (j := c24 - 1)
      (a := C) (by omega) (by omega) (by simpa using h)
    rw [add_sub_cancel_right, sub_add_cancel] at e
    rw [tetZ_swap, e]; ring_nf
  · -- down along `03`, up along `23`
    refine key (vu := zInt δ (A - c04 + 1)) (vu' := zInt δ (B - c12 + 1))
      (vd := -zInt δ (A + 1)) (vd' := zInt δ (B - c14 + 1)) (w := zInt δ (C - c24))
      (val (tri_mul_tetZ_down_up hu hA (by omega))
        fun h => zu fun k => h k.2.1)
      (val (tri_mul_tetZ_up_up hu hB h14.1)
        fun h => zu fun k => h k.2.2.2)
      (fun h1 => val (tri_mul_tetZ_down_down hu hA (by omega))
        fun h => zd fun k => h k.2.1)
      (fun h1 => val (tri_mul_tetZ_down_up hu hB h1)
        fun h => zd fun k => h k.2.2.2)
      (val (fun h => ?_)
        fun h => zt fun k => h k.2.2.1)
      (tetZ_down_up δ hα hA hB hC (by omega))
    have e := tri_mul_tetZ_up_down hu (x := c02) (i := c04 - 1) (j := c24 + 1)
      (a := C) (by omega) (by omega) (by simpa using h)
    rw [add_sub_cancel_right, sub_add_cancel] at e
    rw [tetZ_swap, e]; ring_nf
  · -- both down
    refine key (vu := zInt δ (A - c04 + 1)) (vu' := zInt δ (B - c24 + 1))
      (vd := -zInt δ (A + 1)) (vd' := -zInt δ (B + 1)) (w := zInt δ (C - c02))
      (val (tri_mul_tetZ_down_up hu hA (by omega))
        fun h => zu fun k => h k.2.1)
      (val (tri_mul_tetZ_up_down hu hB h14.1)
        fun h => zu fun k => h k.2.2.2)
      (fun h1 => val (tri_mul_tetZ_down_down hu hA (by omega))
        fun h => zd fun k => h k.2.1)
      (fun h1 => val (tri_mul_tetZ_down_down hu hB h1)
        fun h => zd fun k => h k.2.2.2)
      (val (fun h => ?_)
        fun h => zt fun k => h k.2.2.1)
      (tetZ_down_down δ hα hA hB hC (by omega))
    have e := tri_mul_tetZ_up_up hu (x := c02) (i := c04 - 1) (j := c24 - 1)
      (a := C - 1) (by omega) (by omega) (by simpa using h)
    rw [sub_add_cancel, sub_add_cancel] at e
    rw [tetZ_swap, e]; ring_nf

/-- **The pentagon identity when the last edge has colour one.** -/
theorem pentagon_edge_one {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h01 : Col r c01)
    (h02 : Col r c02) (h03 : Col r c03) (h04 : Col r c04) (h12 : Col r c12) (h14 : Col r c14)
    (h23 : Col r c23) (h24 : Col r c24) (h1 : Col r 1) {N : ℕ} (hN : Cut r N (c01 + c03)) :
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 1 := by
  rw [sum_pentTerm_one hu hr h01 h02 h03 h04 h12 h14 h23 h24 h1 hN]
  have z : ∀ x : ℤ, (r = 0 ∨ x < r) → _ → pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 :=
    fun x => pentTerm_eq_zero hu hr h01 h02 h03 h04 h12 h14 h23 h24 h1
  -- with a bad parity both sides are zero
  by_cases hp : 2 ∣ c01 + c02 + c12 ∧ 2 ∣ c01 + c04 + c14 ∧ 2 ∣ c12 + c14 + c24
  swap
  · have hL : ∀ x : ℤ, (r = 0 ∨ x < r) → pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 :=
      fun x hx => z x hx fun k => hp ⟨k.2.1.1.1, k.2.2.1.1.1, k.2.2.2.1.1.1⟩
    rw [hL _ (by omega), hL _ (by omega), pentPair,
      tetZ_eq_zero hu hr h01.lt h02.lt h04.lt h12.lt h14.lt h24.lt
      fun k => hp ⟨k.1.1.1, k.2.1.1.1, k.2.2.2.1.1⟩]
    ring
  obtain ⟨⟨α, hα⟩, ⟨A, hA⟩, ⟨B, hB⟩⟩ := hp
  -- the colours at the end of the short edge differ by one, or both sides are zero
  by_cases h3 : (c03 = c04 + 1 ∨ c03 = c04 - 1) ∧ (c23 = c24 + 1 ∨ c23 = c24 - 1)
  · exact pentTerm_add_pentTerm hu hr h01 h02 h03 h04 h12 h14 h23 h24 h1
      (C := α + A + B - c01 - c12 - c14) hα hA hB (by omega) h3
  · have hs : ¬(Good r c03 c04 1 ∧ Good r c23 c24 1) := fun k => h3 (by
      obtain ⟨⟨k1, -⟩, ⟨k2, -⟩⟩ := k
      omega)
    have hL : ∀ x : ℤ, (r = 0 ∨ x < r) → pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 1 x = 0 :=
      fun x hx => z x hx fun k => hs k.2.2.2.2
    rw [hL _ (by omega), hL _ (by omega), pentPair,
      tetZ_eq_zero hu hr h02.lt h03.lt h04.lt h23.lt h24.lt h1.lt
      fun k => hs k.2.2]
    ring

/-- **The pentagon identity when the last edge has colour zero.** -/
theorem pentagon_edge_zero {c01 c02 c03 c04 c12 c14 c23 c24 : ℤ} (h01 : Col r c01)
    (h02 : Col r c02) (h03 : Col r c03) (h04 : Col r c04) (h12 : Col r c12) (h14 : Col r c14)
    (h23 : Col r c23) (h24 : Col r c24) {N : ℕ} (hN : Cut r N (c01 + c03)) :
    ∑ x ∈ range N, pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 0 x
      = pentPair δ c01 c02 c03 c04 c12 c14 c23 c24 0 := by
  have z : ∀ x : ℤ, (r = 0 ∨ x < r) → ¬(Good r c01 c03 x ∧ Good r c12 x c23 ∧ Good r x c14 0) →
      pentTerm δ c01 c02 c03 c04 c12 c14 c23 c24 0 x = 0 := fun x hx h =>
    pentTerm_eq_zero hu hr h01 h02 h03 h04 h12 h14 h23 h24 (by omega) hx fun k => h k.1
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le h14.1
  rw [sum_eq_single (f := fun x : ℕ => pentTerm δ c01 c02 c03 c04 c12 n c23 c24 0 x) n
    (fun x hx' hx => z x (by rw [mem_range] at hx'; omega) (by omega))
    (fun hx => z n (by omega) (by rw [mem_range, not_lt] at hx; omega))]
  by_cases h3 : c03 = c04 ∧ c23 = c24
  swap
  · unfold pentTerm pentPair
    rw [tetZ_eq_zero hu hr h02.lt h03.lt h04.lt h23.lt h24.lt (by omega) (by omega)]
    by_cases h1 : c03 = c04
    · rw [tetZ_eq_zero hu hr h12.lt h14.lt h14.lt h23.lt h24.lt (by omega) (by omega)]; ring
    · rw [tetZ_eq_zero hu hr h01.lt h03.lt h04.lt h14.lt h14.lt (by omega) (by omega)]; ring
  obtain ⟨rfl, rfl⟩ := h3
  unfold pentTerm pentPair
  by_cases h : Good r c01 c02 c12 ∧ Good r c01 c03 n ∧ Good r c02 c03 c23 ∧ Good r c12 n c23
  · have e1 := tri_mul_tetZ_edge_zero hu h.2.1
    have e2 := tri_mul_tetZ_edge_zero hu h.2.2.1
    have e3 := tri_mul_tetZ_edge_zero hu h.2.2.2
    have e4 := loopZ_mul_tri_zero hu (Int.natCast_nonneg n) (by omega)
    linear_combination (tri δ c01 c03 n * tetZ δ c01 c03 c03 n n 0
        * (tri δ c12 n c23 * tetZ δ c12 n n c23 c23 0) * tetZ δ c01 c02 c03 c12 n c23) * e4
      + (tri δ c12 n c23 * tetZ δ c12 n n c23 c23 0 * tetZ δ c01 c02 c03 c12 n c23) * e1
      + tetZ δ c01 c02 c03 c12 n c23 * e3 - tetZ δ c01 c02 c03 c12 n c23 * e2
  · rw [tetZ_eq_zero hu hr h01.lt h02.lt h03.lt h12.lt h14.lt h23.lt h]; ring

end

end MathlibExt.QuantumSixJ
