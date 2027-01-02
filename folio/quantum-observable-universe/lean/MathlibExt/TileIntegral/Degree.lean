import MathlibExt.TileIntegral.Regions
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring

/-!
# A crossing of two strands of degree `k`

A strand of degree `k` has the states `x = (x 0, …, x (k - 1))`. At a crossing the first strand has the states `x`, the second `y`, and for
each pair `i < j` a number `N i j` of quanta passes: it raises `x i` and lowers `x j`, and it lowers `y i` and raises `y j`. The pairs pass one
after the other, first all pairs with `j = k - 1` and `i` from `k - 2` down to `0`, then all pairs with `j = k - 2`, and so on.

* `jj`, `rr`: the two states that are lowered at the pass `(i, j)`, after the pass. `outX`, `outY`: the outgoing states.
* `exponent`: **the phases of the passes add up**, for every `k`. What is left is a form of the incoming and a form of the outgoing states.
* `arcs`, `arcs_inverse`: what is left is a difference of one function of arcs, the same for both signs of a crossing. It cancels in a
  closed diagram.
* `tiles_telescope`: the product of the `k (k - 1) / 2` products of five tiles has `4 (k - 1) + k (k - 1) / 2` tiles.
* `crossing_eq_passes`: **the crossing of `U_q(sl_k)` on two symmetric powers is the product of `k (k - 1) / 2` crossings of degree two.**

That the braiding of `U_q(sl_k)` is the Cartan factor times an ordered product of exchange sums is cited.

-- Ref: [kirillov-reshetikhin1990] Kirillov and Reshetikhin, q-Weyl group and a multiplicative formula for universal R-matrices, Comm. Math. Phys. 134 (1990), 421-431.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral.Degree

/-! ## The charges -/

section Charges

variable {A : Type*} [AddCommGroup A] (k : ℕ) (x y : ℕ → A) (N : ℕ → ℕ → A)

/-- The upright charge of the first strand at the pass `(i, j)`. -/
def jj (i j : ℕ) : A := x j + ∑ l ∈ Ico (j + 1) k, N j l - ∑ a ∈ Ico i j, N a j

/-- The upright charge of the second strand at the pass `(i, j)`. -/
def rr (i j : ℕ) : A := y i - ∑ l ∈ Ico j k, N i l

/-- The outgoing state of the first strand. -/
def outX (j : ℕ) : A := x j + ∑ l ∈ Ico (j + 1) k, N j l - ∑ a ∈ range j, N a j

/-- The outgoing state of the second strand. -/
def outY (i : ℕ) : A := y i - ∑ l ∈ Ico (i + 1) k, N i l + ∑ a ∈ range i, N a i

end Charges

variable (k : ℕ) (x y : ℕ → ℤ) (N : ℕ → ℕ → ℤ)

/-- The power of `q` of the pass `(i, j)`. -/
def passExp (i j : ℕ) : ℤ := N i j ^ 2 + (jj k x N i j + rr k y N i j) * N i j +
  N i j * ∑ a ∈ Ico (i + 1) j, (x a - y a + 2 * ∑ l ∈ Ico j k, N a l)

/-- One stage: the passes `(a, j)` with `i ≤ a < j`, from the top down. -/
theorem stage (X : ℤ) (x y m : ℕ → ℤ) {i j : ℕ} (h : i ≤ j) :
    ∑ a ∈ Ico i j, (m a ^ 2 + (X - ∑ b ∈ Ico a j, m b + (y a - m a)) * m a + m a * ∑ b ∈ Ico (a + 1) j, (x b - y b + 2 * m b) +
      2 * ((X - ∑ b ∈ Ico a j, m b) * (y a - m a))) =
    2 * X * ∑ a ∈ Ico i j, y a - (∑ a ∈ Ico i j, m a) * (X + ∑ a ∈ Ico i j, y a - ∑ a ∈ Ico i j, m a) +
      ∑ a ∈ Ico i j, y a * ∑ b ∈ Ico (a + 1) j, x b - ∑ a ∈ Ico i j, (y a - m a) * ∑ b ∈ Ico (a + 1) j, (x b + m b) := by
  induction h using Nat.decreasingInduction with
  | self => simp
  | of_succ i hi ih =>
    have e : ∀ g : ℕ → ℤ, ∑ a ∈ Ico i j, g a = g i + ∑ a ∈ Ico (i + 1) j, g a := fun g => sum_eq_sum_Ico_succ_bot hi g
    rw [e, ih]
    simp only [e, sum_add_distrib, sum_sub_distrib, ← mul_sum]
    ring

section Top

variable {k : ℕ} {x y : ℕ → ℤ} {N : ℕ → ℕ → ℤ}

theorem jj_top (i : ℕ) : jj (k + 1) x N i k = x k - ∑ a ∈ Ico i k, N a k := by simp [jj]

theorem rr_top (i : ℕ) : rr (k + 1) y N i k = y i - N i k := by simp [rr]

theorem jj_succ {i j : ℕ} (h : j < k) : jj (k + 1) x N i j = jj k (fun a => x a + N a k) N i j := by
  rw [jj, jj, sum_Ico_succ_top (by omega)]; ring

theorem rr_succ {i j : ℕ} (h : j < k) : rr (k + 1) y N i j = rr k (fun a => y a - N a k) N i j := by
  rw [rr, rr, sum_Ico_succ_top (by omega)]; ring

theorem outX_top : outX (k + 1) x N k = x k - ∑ a ∈ range k, N a k := by simp [outX]

theorem outY_top : outY (k + 1) y N k = y k + ∑ a ∈ range k, N a k := by simp [outY]

theorem outX_succ {a : ℕ} (h : a < k) : outX (k + 1) x N a = outX k (fun a => x a + N a k) N a := by
  rw [outX, outX, sum_Ico_succ_top (by omega)]; ring

theorem outY_succ {a : ℕ} (h : a < k) : outY (k + 1) y N a = outY k (fun a => y a - N a k) N a := by
  rw [outY, outY, sum_Ico_succ_top (by omega)]; ring

theorem passExp_succ {i j : ℕ} (h : j < k) :
    passExp (k + 1) x y N i j = passExp k (fun a => x a + N a k) (fun a => y a - N a k) N i j := by
  rw [passExp, passExp, jj_succ h, rr_succ h]
  congr 2
  refine sum_congr rfl fun a _ => ?_
  rw [sum_Ico_succ_top (by omega)]; ring

theorem passExp_top (i : ℕ) : passExp (k + 1) x y N i k = N i k ^ 2 + (x k - ∑ b ∈ Ico i k, N b k + (y i - N i k)) * N i k +
    N i k * ∑ b ∈ Ico (i + 1) k, (x b - y b + 2 * N b k) := by
  rw [passExp, jj_top, rr_top]; simp

end Top

/-- The crossing keeps the total charge of the first strand. -/
theorem sum_outX (k : ℕ) (x : ℕ → ℤ) (N : ℕ → ℕ → ℤ) : ∑ a ∈ range k, outX k x N a = ∑ a ∈ range k, x a := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, outX_top, sum_congr rfl fun a ha => outX_succ (mem_range.1 ha), ih, sum_range_succ, sum_add_distrib]; ring

/-- The crossing keeps the total charge of the second strand. -/
theorem sum_outY (k : ℕ) (y : ℕ → ℤ) (N : ℕ → ℕ → ℤ) : ∑ a ∈ range k, outY k y N a = ∑ a ∈ range k, y a := by
  induction k generalizing y with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, outY_top, sum_congr rfl fun a ha => outY_succ (mem_range.1 ha), ih, sum_range_succ, sum_sub_distrib]; ring

/-- **The phase of a crossing of degree `k` is the product of the phases of its passes.** -/
theorem exponent (k : ℕ) (x y : ℕ → ℤ) (N : ℕ → ℕ → ℤ) :
    ∑ j ∈ range k, ∑ i ∈ range j, passExp k x y N i j + ∑ a ∈ range k, outX k x N a * outY k y N a =
      -2 * ∑ j ∈ range k, ∑ i ∈ range j, jj k x N i j * rr k y N i j + (∑ a ∈ range k, x a) * ∑ a ∈ range k, y a +
        ∑ a ∈ range k, y a * ∑ b ∈ Ico (a + 1) k, x b - ∑ b ∈ range k, outY k y N b * ∑ a ∈ range b, outX k x N a := by
  induction k generalizing x y with
  | zero => simp
  | succ k ih =>
    have hs := stage (x k) x y (fun a => N a k) (Nat.zero_le k)
    have e1 : ∑ j ∈ range k, ∑ i ∈ range j, passExp (k + 1) x y N i j =
        ∑ j ∈ range k, ∑ i ∈ range j, passExp k (fun a => x a + N a k) (fun a => y a - N a k) N i j :=
      sum_congr rfl fun j hj => sum_congr rfl fun i _ => passExp_succ (mem_range.1 hj)
    have e2 : ∑ j ∈ range k, ∑ i ∈ range j, jj (k + 1) x N i j * rr (k + 1) y N i j =
        ∑ j ∈ range k, ∑ i ∈ range j, jj k (fun a => x a + N a k) N i j * rr k (fun a => y a - N a k) N i j :=
      sum_congr rfl fun j hj => sum_congr rfl fun i _ => by rw [jj_succ (mem_range.1 hj), rr_succ (mem_range.1 hj)]
    have e3 : ∑ a ∈ range k, outX (k + 1) x N a * outY (k + 1) y N a =
        ∑ a ∈ range k, outX k (fun a => x a + N a k) N a * outY k (fun a => y a - N a k) N a :=
      sum_congr rfl fun a ha => by rw [outX_succ (mem_range.1 ha), outY_succ (mem_range.1 ha)]
    have e4 : ∀ b ≤ k, ∑ a ∈ range b, outX (k + 1) x N a = ∑ a ∈ range b, outX k (fun a => x a + N a k) N a := fun b hb =>
      sum_congr rfl fun a ha => outX_succ ((mem_range.1 ha).trans_le hb)
    have e5 : ∑ b ∈ range k, outY (k + 1) y N b * ∑ a ∈ range b, outX (k + 1) x N a =
        ∑ b ∈ range k, outY k (fun a => y a - N a k) N b * ∑ a ∈ range b, outX k (fun a => x a + N a k) N a :=
      sum_congr rfl fun b hb => by rw [outY_succ (mem_range.1 hb), e4 b (mem_range.1 hb).le]
    have e6 : ∑ a ∈ range k, y a * ∑ b ∈ Ico (a + 1) (k + 1), x b = ∑ a ∈ range k, y a * ∑ b ∈ Ico (a + 1) k, x b + (∑ a ∈ range k, y a) * x k := by
      rw [sum_mul, ← sum_add_distrib]
      exact sum_congr rfl fun a ha => by rw [sum_Ico_succ_top (mem_range.1 ha)]; ring
    have h := ih (fun a => x a + N a k) (fun a => y a - N a k)
    simp only [passExp_top, jj_top, rr_top, sum_range_succ _ k, e1, e2, e3, e5, e6, e4 k le_rfl, outX_top, outY_top, sum_outX, Ico_self, sum_empty]
    simp only [← range_eq_Ico, sum_add_distrib, sum_sub_distrib, ← mul_sum] at hs h ⊢
    linear_combination h + hs

theorem sum_triangle (k : ℕ) (g : ℕ → ℕ → ℤ) : ∑ a ∈ range k, ∑ b ∈ Ico (a + 1) k, g a b = ∑ b ∈ range k, ∑ a ∈ range b, g a b :=
  sum_comm' fun a b => by simp only [mem_range, mem_Ico]; omega

/-! ## The phase of a closed diagram -/

/-- The function of an arc, for the regions `u` on its left and `v` on its right. -/
def arcForm (k : ℕ) (u v : ℕ → ℤ) : ℤ := ∑ a ∈ range k, (u a - v a) ^ 2 - 2 * ∑ b ∈ range k, ∑ a ∈ range b, (u a * v b - u b * v a)

/-- **The phase that is left at a crossing is a difference of arc functions**, for the regions `l`, `b`, `r`, `t` on the left, below, on the
right and above. In a closed diagram every arc leaves one crossing and enters one, so these terms cancel. -/
theorem arcs (k : ℕ) (l b r t : ℕ → ℤ) :
    4 * (∑ c ∈ range k, (l c - b c) * ∑ a ∈ range c, (b a - r a) - ∑ c ∈ range k, (l c - t c) * ∑ a ∈ range c, (t a - r a)) -
        2 * ((∑ a ∈ range k, (l a - b a)) * ∑ a ∈ range k, (b a - r a) - (∑ a ∈ range k, (t a - r a)) * ∑ a ∈ range k, (l a - t a)) =
      arcForm k l b + arcForm k b r - arcForm k t r - arcForm k l t := by
  induction k with
  | zero => simp [arcForm]
  | succ k ih =>
    simp only [arcForm, sum_range_succ _ k] at ih ⊢
    simp only [sum_sub_distrib, ← mul_sum, ← sum_mul] at ih ⊢
    linear_combination ih

/-- The same for the inverse crossing, which has the phase of the states at its start. -/
theorem arcs_inverse (k : ℕ) (l b r t : ℕ → ℤ) :
    4 * (∑ c ∈ range k, (b c - r c) * ∑ a ∈ range c, (l a - b a) - ∑ c ∈ range k, (t c - r c) * ∑ a ∈ range c, (l a - t a) +
          ∑ a ∈ range k, (l a - b a) * (b a - r a) - ∑ a ∈ range k, (t a - r a) * (l a - t a)) -
        2 * ((∑ a ∈ range k, (l a - b a)) * ∑ a ∈ range k, (b a - r a) - (∑ a ∈ range k, (t a - r a)) * ∑ a ∈ range k, (l a - t a)) =
      -(arcForm k l b + arcForm k b r - arcForm k t r - arcForm k l t) := by
  induction k with
  | zero => simp [arcForm]
  | succ k ih =>
    simp only [arcForm, sum_range_succ _ k] at ih ⊢
    simp only [sum_sub_distrib, ← mul_sum, ← sum_mul] at ih ⊢
    linear_combination ih

/-! ## The tiles -/

section Tiles

variable {R : Type*} [CommRing R] {p : Rˣ} {f : ℤ → R}

/-- A tile upside down is absorbed by the same tile, if quanta are only taken out. -/
theorem absorb (hf : IsTile p f) (h0 : f 0 = 1) (z m : ℤ) : num p z * f z * (f (z - m) * f m) = f (z - m) * f m := by
  rcases lt_or_ge m 0 with hm | hm
  · rw [hf.eq_zero hm]; simp
  rcases lt_or_ge (z - m) 0 with hz | hz
  · rw [hf.eq_zero hz]; simp
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ z by omega)
  rw [num_mul_tile hf h0, one_mul]

/-- **The tiles of one state telescope** over the passes that take quanta out of it. -/
theorem chain (hf : IsTile p f) (h0 : f 0 = 1) {z : ℤ} (hz : 0 ≤ z) (m : ℕ → ℤ) {i j : ℕ} (h : i ≤ j) :
    (∏ a ∈ Ico i j, num p (z - ∑ b ∈ Ico (a + 1) j, m b) * f (z - ∑ b ∈ Ico a j, m b)) * ∏ a ∈ Ico i j, f (m a) =
      num p z * f (z - ∑ b ∈ Ico i j, m b) * ∏ a ∈ Ico i j, f (m a) := by
  induction h using Nat.decreasingInduction with
  | self =>
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hz
    simp [num_mul_tile hf h0]
  | of_succ i hi ih =>
    have h := absorb hf h0 (z - ∑ b ∈ Ico (i + 1) j, m b) (m i)
    rw [prod_eq_prod_Ico_succ_bot hi, prod_eq_prod_Ico_succ_bot hi, sum_eq_sum_Ico_succ_bot hi,
      show z - (m i + ∑ b ∈ Ico (i + 1) j, m b) = z - ∑ b ∈ Ico (i + 1) j, m b - m i by ring]
    linear_combination num p (z - ∑ b ∈ Ico (i + 1) j, m b) * f (z - ∑ b ∈ Ico (i + 1) j, m b - m i) * f (m i) * ih +
      num p z * (∏ a ∈ Ico (i + 1) j, f (m a)) * h

/-- **The tiles of a crossing of degree `k`.** After the product over the passes is telescoped there are two tiles for each state of the first
strand, two for each state of the second, and one for each pair. The two tiles of the state `0` of the first strand, and of the state `k - 1` of
the second, cancel. So `4 (k - 1) + k (k - 1) / 2` tiles are left. -/
theorem tiles_telescope (hf : IsTile p f) (h0 : f 0 = 1) (k : ℕ) (x y : ℕ → ℤ) (N : ℕ → ℕ → ℤ)
    (hx : ∀ j < k, 0 ≤ x j + ∑ l ∈ Ico (j + 1) k, N j l) (hy : ∀ i < k, 0 ≤ y i) :
    ∏ j ∈ range k, ∏ i ∈ range j, tiles p f (up (jj k x N i j) (rr k y N i j) (N i j)) (down (jj k x N i j) (rr k y N i j) (N i j)) =
      (∏ j ∈ range k, num p (x j + ∑ l ∈ Ico (j + 1) k, N j l) * f (outX k x N j)) *
        (∏ i ∈ range k, num p (y i) * f (y i - ∑ l ∈ Ico (i + 1) k, N i l)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) := by
  have swap : ∀ g : ℕ → ℕ → R, ∏ j ∈ range k, ∏ i ∈ range j, g i j = ∏ i ∈ range k, ∏ j ∈ Ico (i + 1) k, g i j := fun g =>
    prod_comm' fun a b => by simp only [mem_range, mem_Ico]; omega
  have hA : (∏ j ∈ range k, ∏ i ∈ range j, num p (jj k x N i j + N i j) * f (jj k x N i j)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) =
      (∏ j ∈ range k, num p (x j + ∑ l ∈ Ico (j + 1) k, N j l) * f (outX k x N j)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) := by
    rw [← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun j hj => ?_
    have h := chain hf h0 (hx j (mem_range.1 hj)) (fun a => N a j) (Nat.zero_le j)
    rw [← range_eq_Ico] at h
    rw [outX, ← h]
    congr 1
    refine prod_congr rfl fun i hi => ?_
    rw [jj, sum_eq_sum_Ico_succ_bot (mem_range.1 hi)]; congr 2; ring
  have hC : (∏ j ∈ range k, ∏ i ∈ range j, num p (rr k y N i j + N i j) * f (rr k y N i j)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) =
      (∏ i ∈ range k, num p (y i) * f (y i - ∑ l ∈ Ico (i + 1) k, N i l)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) := by
    rw [swap, swap, ← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun i hi => ?_
    rw [← chain hf h0 (hy i (mem_range.1 hi)) (fun l => N i l) (mem_range.1 hi)]
    congr 1
    refine prod_congr rfl fun j hj => ?_
    rw [rr, sum_eq_sum_Ico_succ_bot (mem_Ico.1 hj).2]; congr 2; ring
  have hT : ∏ j ∈ range k, ∏ i ∈ range j, tiles p f (up (jj k x N i j) (rr k y N i j) (N i j)) (down (jj k x N i j) (rr k y N i j) (N i j)) =
      (∏ j ∈ range k, ∏ i ∈ range j, num p (jj k x N i j + N i j) * f (jj k x N i j)) *
        (∏ j ∈ range k, ∏ i ∈ range j, num p (rr k y N i j + N i j) * f (rr k y N i j)) * ∏ j ∈ range k, ∏ i ∈ range j, f (N i j) := by
    simp only [← prod_mul_distrib]
    refine prod_congr rfl fun j _ => prod_congr rfl fun i _ => ?_
    simp only [tiles, up, down, Fin.prod_univ_two, Fin.prod_univ_three, Matrix.cons_val]
    ring
  rw [hT]
  linear_combination (∏ j ∈ range k, ∏ i ∈ range j, num p (rr k y N i j + N i j) * f (rr k y N i j)) * hA +
    (∏ j ∈ range k, num p (x j + ∑ l ∈ Ico (j + 1) k, N j l) * f (outX k x N j)) * hC

/-! ## The crossing of `U_q(sl_k)` -/

/-- **The composite raising operator keeps one bracket.** If `E E'` has the count `{m}` in the middle state and `E' E` the count `{m + 1}`, then
`E E' - q E' E` has a power of `q` there. So on the symmetric powers every composite operator is a raising operator, up to a power of `q`. -/
theorem composite (q : Rˣ) (m : ℤ) : (br q m : R) - q * br q (m + 1) = -((q ^ (m + 1) : Rˣ) : R) * br q 1 := by
  have e1 : (q : R) * ((q ^ (-(m + 1)) : Rˣ) : R) = ((q ^ (-m) : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_one_add]; congr 2; ring
  have e2 : ((q ^ (m + 1) : Rˣ) : R) * ((q ^ (-1 : ℤ) : Rˣ) : R) = ((q ^ m : Rˣ) : R) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  simp only [br, zpow_one]
  linear_combination e1 - e2

/-- **A crossing of degree `k` is a product of `k (k - 1) / 2` crossings of degree two.** On the left is the coefficient of the ordered product of
the exchange sums of `U_q(sl_k)` on two symmetric powers: for each pair `i < j` the coefficient `q ^ (n (n - 1) / 2) / ({1} ⋯ {n})`, the brackets
of the two raising operators and the power of `q` that `composite` gives, and then the Cartan factor at the end. On the right each pair gives
`MathlibExt.TileIntegral.entry`. The power of `q` that is left is a colour constant and a difference of arc functions (`arcs`). -/
theorem crossing_eq_passes (q : Rˣ) {f : ℤ → R} (hf : IsTile (q ^ (-2 : ℤ)) f) (h0 : f 0 = 1) (k : ℕ) (x y : ℕ → ℤ) (N : ℕ → ℕ → ℤ)
    (hj : ∀ j < k, ∀ i < j, 0 ≤ jj k x N i j) (hr : ∀ j < k, ∀ i < j, 0 ≤ rr k y N i j) (hN : ∀ j < k, ∀ i < j, 0 ≤ N i j)
    (c : ℕ → ℕ → R) (hc : ∀ j < k, ∀ i < j, c i j * raise q 0 (N i j).toNat = 1) :
    ((q ^ (∑ a ∈ range k, outX k x N a * outY k y N a) : Rˣ) : R) * ∏ j ∈ range k, ∏ i ∈ range j,
        (((q ^ (tri (N i j) - N i j + N i j * ∑ a ∈ Ico (i + 1) j, (x a - y a + 2 * ∑ l ∈ Ico j k, N a l)) : Rˣ) : R) *
          (c i j * (raise q (jj k x N i j) (N i j).toNat * raise q (rr k y N i j) (N i j).toNat))) =
      ((q ^ ((∑ a ∈ range k, x a) * ∑ a ∈ range k, y a + ∑ b ∈ range k, x b * ∑ a ∈ range b, y a -
          ∑ b ∈ range k, outY k y N b * ∑ a ∈ range b, outX k x N a) : Rˣ) : R) *
        ∏ j ∈ range k, ∏ i ∈ range j, entry (q ^ (-2 : ℤ)) f (jj k x N i j) (rr k y N i j) (N i j) := by
  have hp : ∀ j ∈ range k, ∀ i ∈ range j,
      (((q ^ (tri (N i j) - N i j + N i j * ∑ a ∈ Ico (i + 1) j, (x a - y a + 2 * ∑ l ∈ Ico j k, N a l)) : Rˣ) : R) *
          (c i j * (raise q (jj k x N i j) (N i j).toNat * raise q (rr k y N i j) (N i j).toNat))) =
        ((q ^ (passExp k x y N i j + 2 * (jj k x N i j * rr k y N i j)) : Rˣ) : R) *
          entry (q ^ (-2 : ℤ)) f (jj k x N i j) (rr k y N i j) (N i j) := by
    intro j hj' i hi'
    have h1 := mem_range.1 hj'
    have h2 := mem_range.1 hi'
    have e1 := hj j h1 i h2
    have e2 := hr j h1 i h2
    have e3 := hN j h1 i h2
    have hc' := hc j h1 i h2
    rw [passExp]
    generalize ∑ a ∈ Ico (i + 1) j, (x a - y a + 2 * ∑ l ∈ Ico j k, N a l) = S
    generalize jj k x N i j = J at *
    generalize rr k y N i j = T at *
    generalize N i j = M at *
    obtain ⟨J, rfl⟩ := Int.eq_ofNat_of_zero_le e1
    obtain ⟨T, rfl⟩ := Int.eq_ofNat_of_zero_le e2
    obtain ⟨M, rfl⟩ := Int.eq_ofNat_of_zero_le e3
    rw [Int.toNat_natCast] at hc' ⊢
    rw [raise_entry q hf h0 J T M hc', entry, ← zpow_mul, ← mul_assoc, ← mul_assoc, ← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add]
    congr 3
    have h := two_mul_tri M
    change tri (M : ℤ) - M + M * S + ((J + T) * M + tri M) = _
    linear_combination h
  have he := exponent k x y N
  simp only [mul_sum] at he
  rw [sum_triangle k fun a b => y a * x b] at he
  rw [prod_congr rfl fun j hj' => prod_congr rfl (hp j hj')]
  simp only [prod_mul_distrib]
  rw [← mul_assoc]
  congr 1
  have hz : ∀ (s : Finset ℕ) (g : ℕ → ℤ), ∏ a ∈ s, ((q ^ g a : Rˣ) : R) = ((q ^ (∑ a ∈ s, g a) : Rˣ) : R) := fun s g => by
    induction s using Finset.cons_induction with
    | empty => simp
    | cons a s ha ih => rw [prod_cons, sum_cons, ih, zpow_add, Units.val_mul]
  simp only [hz, ← Units.val_mul, ← zpow_add]
  congr 2
  simp only [mul_sum, sum_add_distrib] at he ⊢
  simp only [mul_comm (y _) (x _)] at he
  simp only [neg_mul, sum_neg_distrib, ← mul_sum] at he ⊢
  linear_combination he

end Tiles

end MathlibExt.TileIntegral.Degree
