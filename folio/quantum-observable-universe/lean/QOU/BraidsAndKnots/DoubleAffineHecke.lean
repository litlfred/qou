import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# The double affine Hecke algebra of `GL_{r+1}`: three commuting families and their shifts

`Data r h q T U x w` is a family of elements of an algebra that satisfies the relations of the double
affine Hecke algebra of `GL_{r+1}`: `T_0, …, T_{r-1}` generate the Hecke algebra (`U_i` is the inverse
of `T_i`, and `T_i - U_i = h`), `x_0, …, x_r` commute, `x_{i+1} = T_i x_i T_i`, and `w` shifts:
`w x_i = x_{i+1} w` with `w x_r = q x_0 w`, and `w T_i = T_{i+1} w`.

* `Y 0 = w T_{r-1} ⋯ T_0` and `Y (i+1) = U_i (Y i) U_i` commute (`Y_comm`), and their power sums
  commute with all `T_i` (`powY_T`).
* `P = x_0 T_0 ⋯ T_{r-1}` does for the `Y_i` what `w` does for the `x_i`: `P Y_i = Y_{i+1} P` for
  `i < r`, and `Y_0 P = q P Y_r` (`P_Y`, `Y_zero_P`). Moreover `P Y_r = x_0 w` (`P_Y_last`).
* So a power sum of the `Y_i` moves past `P` with one extra term, `powY_P`, and a power sum of the
  `x_i` past `w` with one extra term, `w_powX`.
* `Data.twist`: if `w` satisfies the relations, so does `x_0 w`. This is a generator of the
  `SL₂(ℤ)` symmetry. It gives the third family, `Z`, and `P` is the same for it.

-- Ref: [schiffmann-vasserot2011] O. Schiffmann, E. Vasserot, *The elliptic Hall algebra, Cherednik
--      Hecke algebras and Macdonald polynomials*, Compositio Math. 147 (2011), 188-234; section 2
--      has the presentation with `Y_1` in place of `w`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.DoubleAffineHecke

open Finset

variable {k : Type*} [CommRing k] {H : Type*} [Ring H] [Algebra k H]

/-- The relations of the double affine Hecke algebra of `GL_{r+1}`. -/
structure Data (r : ℕ) (h q : k) (T U x : ℕ → H) (w : H) : Prop where
  TU : ∀ i < r, T i * U i = 1
  UT : ∀ i < r, U i * T i = 1
  quad : ∀ i < r, T i = U i + algebraMap k H h
  braid : ∀ i, i + 1 < r → T i * T (i + 1) * T i = T (i + 1) * T i * T (i + 1)
  far : ∀ i j, i + 1 < j → j < r → Commute (T i) (T j)
  xx : ∀ i ≤ r, ∀ j ≤ r, Commute (x i) (x j)
  xT : ∀ i < r, x (i + 1) = T i * x i * T i
  xfar : ∀ i < r, ∀ j ≤ r, j ≠ i → j ≠ i + 1 → Commute (T i) (x j)
  wx : ∀ i < r, w * x i = x (i + 1) * w
  wx_last : w * x r = q • (x 0 * w)
  wT : ∀ i, i + 1 < r → w * T i = T (i + 1) * w
  wwT : ∀ s, r = s + 1 → w * w * T s = T 0 * (w * w)

/-- `t_{j-1} ⋯ t_0`. -/
def desc (t : ℕ → H) : ℕ → H
  | 0 => 1
  | j + 1 => t j * desc t j

/-- `t_0 ⋯ t_{j-1}`. -/
def asc (t : ℕ → H) : ℕ → H
  | 0 => 1
  | j + 1 => asc t j * t j

lemma desc_succ' (t : ℕ → H) (j : ℕ) : desc t (j + 1) = desc (fun i => t (i + 1)) j * t 0 := by
  induction j with
  | zero => simp [desc]
  | succ j ih => rw [desc, ih, desc, mul_assoc]

lemma asc_succ' (t : ℕ → H) (j : ℕ) : asc t (j + 1) = t 0 * asc (fun i => t (i + 1)) j := by
  induction j with
  | zero => simp [asc]
  | succ j ih => rw [asc, ih, asc, mul_assoc]

lemma desc_comm {t : ℕ → H} {y : H} {j : ℕ} (h : ∀ i < j, Commute (t i) y) :
    Commute (desc t j) y := by
  induction j with
  | zero => exact Commute.one_left y
  | succ j ih => exact (h j (by omega)).mul_left (ih fun i hi => h i (by omega))

lemma asc_comm {t : ℕ → H} {y : H} {j : ℕ} (h : ∀ i < j, Commute (t i) y) :
    Commute (asc t j) y := by
  induction j with
  | zero => exact Commute.one_left y
  | succ j ih => exact (ih fun i hi => h i (by omega)).mul_left (h j (by omega))

/-- If `w` intertwines `t` and `t'` then it intertwines the products. -/
lemma intertwine_desc {t t' : ℕ → H} {w : H} {j : ℕ} (h : ∀ i < j, w * t i = t' i * w) :
    w * desc t j = desc t' j * w := by
  induction j with
  | zero => simp [desc]
  | succ j ih =>
    rw [desc, desc, ← mul_assoc, h j (by omega), mul_assoc, ih fun i hi => h i (by omega), mul_assoc]

lemma intertwine_asc {t t' : ℕ → H} {w : H} {j : ℕ} (h : ∀ i < j, w * t i = t' i * w) :
    w * asc t j = asc t' j * w := by
  induction j with
  | zero => simp [asc]
  | succ j ih =>
    rw [asc, asc, ← mul_assoc, ih fun i hi => h i (by omega), mul_assoc, h j (by omega), mul_assoc]

/-- The same with the intertwiner on the other side. -/
lemma desc_intertwine {t t' : ℕ → H} {w : H} {j : ℕ} (h : ∀ i < j, t i * w = w * t' i) :
    desc t j * w = w * desc t' j := by
  induction j with
  | zero => simp [desc]
  | succ j ih =>
    rw [desc, desc, mul_assoc, ih fun i hi => h i (by omega), ← mul_assoc, h j (by omega), mul_assoc]

/-- The sum of `m`-th powers. -/
def pow (a : ℕ → H) (r m : ℕ) : H := ∑ i ∈ range (r + 1), a i ^ m

/-- The family that starts at `y` and has `Y (i+1) = U_i (Y i) U_i`. -/
def fam (U : ℕ → H) (y : H) : ℕ → H
  | 0 => y
  | i + 1 => U i * fam U y i * U i

/-- If `b = U a U`, with `T = U⁻¹` and `T - U = h` central, then `T` commutes with `aᵐ + bᵐ`. -/
lemma commute_pow_add {h : k} {T U a b : H} (h1 : T * U = 1) (h2 : U * T = 1)
    (hq : T = U + algebraMap k H h) (hb : b = U * a * U) (hab : Commute a b) (m : ℕ) :
    Commute T (a ^ m + b ^ m) := by
  have e1 : T * b = a * U := by rw [hb, ← mul_assoc, ← mul_assoc, h1, one_mul]
  have e2 : b * T = U * a := by rw [hb, mul_assoc, h2, mul_one]
  have hc := Algebra.commutes h a
  have s1 : Commute T (a + b) := by
    change T * (a + b) = (a + b) * T
    rw [mul_add, add_mul, e1, e2]
    calc T * a + a * U = (U + algebraMap k H h) * a + a * U := by rw [← hq]
      _ = a * (U + algebraMap k H h) + U * a := by rw [add_mul, mul_add, hc]; abel
      _ = a * T + U * a := by rw [← hq]
  have s2 : Commute T (a * b) := by
    change T * (a * b) = a * b * T
    rw [mul_assoc, e2, hab.eq, ← mul_assoc, e1, mul_assoc]
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    match m with
    | 0 => simp only [pow_zero]; exact (Commute.one_right T).add_right (Commute.one_right T)
    | 1 => simpa using s1
    | m + 2 =>
      have : a ^ (m + 2) + b ^ (m + 2) =
          (a + b) * (a ^ (m + 1) + b ^ (m + 1)) - a * b * (a ^ m + b ^ m) := by
        have e3 : a * b * a ^ m = b * a ^ (m + 1) := by rw [hab.eq, mul_assoc, ← pow_succ']
        have e4 : a * b * b ^ m = a * b ^ (m + 1) := by rw [mul_assoc, ← pow_succ']
        rw [add_mul, mul_add, mul_add, mul_add, e3, e4, ← pow_succ', ← pow_succ']; abel
      rw [this]
      exact (s1.mul_right (ih (m + 1) (by omega))).sub_right (s2.mul_right (ih m (by omega)))

namespace Data

variable {r : ℕ} {h q : k} {T U x : ℕ → H} {w : H} (D : Data r h q T U x w)
include D

/-- What commutes with `T_i` commutes with `U_i`. -/
lemma commute_U {i : ℕ} (hi : i < r) {y : H} (hy : Commute (T i) y) : Commute (U i) y := by
  have : U i = T i - algebraMap k H h := by rw [D.quad i hi, add_sub_cancel_right]
  rw [this]
  exact hy.sub_left (Algebra.commutes h y)

lemma T_ne {i j : ℕ} (hi : i < r) (hj : j < r) (h1 : i ≠ j + 1) (h2 : j ≠ i + 1) :
    Commute (T i) (T j) := by
  rcases lt_trichotomy i j with h3 | rfl | h3
  · exact D.far i j (by omega) hj
  · exact Commute.refl _
  · exact (D.far j i (by omega) hi).symm

/-- `T_i T_{j-1} ⋯ T_0 = T_{j-1} ⋯ T_0 T_{i+1}`. -/
lemma T_desc {j i : ℕ} (hij : i + 1 < j) (hj : j ≤ r) :
    T i * desc T j = desc T j * T (i + 1) := by
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.lt_or_ge (i + 1) j with h1 | h1
    · rw [desc, ← mul_assoc, (D.T_ne (by omega) (by omega) (by omega) (by omega)).eq, mul_assoc,
        ih h1 (by omega), mul_assoc]
    · obtain rfl : j = i + 1 := by omega
      have c : Commute (desc T i) (T (i + 1)) :=
        desc_comm fun l hl => D.far l (i + 1) (by omega) (by omega)
      calc T i * (T (i + 1) * (T i * desc T i)) = T i * T (i + 1) * T i * desc T i := by
            simp only [mul_assoc]
        _ = T (i + 1) * T i * (T (i + 1) * desc T i) := by
            rw [D.braid i (by omega)]; simp only [mul_assoc]
        _ = _ := by rw [← c.eq]; simp only [desc, mul_assoc]

/-- `T_0 ⋯ T_{j-1} T_i = T_{i+1} T_0 ⋯ T_{j-1}`. -/
lemma asc_T {j i : ℕ} (hij : i + 1 < j) (hj : j ≤ r) :
    asc T j * T i = T (i + 1) * asc T j := by
  induction j with
  | zero => omega
  | succ j ih =>
    rcases Nat.lt_or_ge (i + 1) j with h1 | h1
    · rw [asc, mul_assoc, (D.T_ne (by omega) (by omega) (by omega) (by omega)).eq, ← mul_assoc,
        ih h1 (by omega), mul_assoc]
    · obtain rfl : j = i + 1 := by omega
      have c : Commute (asc T i) (T (i + 1)) :=
        asc_comm fun l hl => D.far l (i + 1) (by omega) (by omega)
      have b := D.braid i (by omega)
      calc asc T i * T i * T (i + 1) * T i = asc T i * (T i * T (i + 1) * T i) := by
            simp only [mul_assoc]
        _ = asc T i * T (i + 1) * (T i * T (i + 1)) := by rw [b]; simp only [mul_assoc]
        _ = _ := by rw [c.eq]; simp only [asc, mul_assoc]

/-! ### The family `Y` -/

omit D in
/-- The commuting family of the generator `w`. -/
def Y (r : ℕ) (T U : ℕ → H) (w : H) : ℕ → H := fam U (w * desc T r)

omit D in
lemma Y_succ (i : ℕ) : Y r T U w (i + 1) = U i * Y r T U w i * U i := rfl

lemma T_Y_zero {i : ℕ} (hi : i + 1 < r) : Commute (T (i + 1)) (Y r T U w 0) := by
  change T (i + 1) * (w * desc T r) = w * desc T r * T (i + 1)
  rw [← mul_assoc, ← D.wT i hi, mul_assoc, D.T_desc hi le_rfl, mul_assoc]

lemma T_Y_of_lt : ∀ {j i : ℕ}, j < i → i < r → Commute (T i) (Y r T U w j)
  | 0, i, h1, h2 => by obtain ⟨l, rfl⟩ : ∃ l, i = l + 1 := ⟨i - 1, by omega⟩; exact D.T_Y_zero h2
  | j + 1, i, h1, h2 => by
    have c : Commute (T i) (U j) := (D.commute_U (by omega) (D.far j i (by omega) h2)).symm
    exact (c.mul_right (T_Y_of_lt (by omega) h2)).mul_right c

lemma T_Y_of_gt {i : ℕ} : ∀ {j : ℕ}, i + 1 < j → j ≤ r → Commute (T i) (Y r T U w j)
  | 0, h1, _ => by omega
  | j + 1, h1, h2 => by
    rcases Nat.lt_or_ge (i + 1) j with h3 | h3
    · have c : Commute (T i) (U j) := (D.commute_U (by omega) (D.far i j (by omega) h2).symm).symm
      exact (c.mul_right (T_Y_of_gt h3 (by omega))).mul_right c
    · obtain rfl : j = i + 1 := by omega
      have b := D.braid i (by omega)
      have a1 := D.TU i (by omega)
      have a2 := D.UT i (by omega)
      have a3 := D.TU (i + 1) (by omega)
      have a4 := D.UT (i + 1) (by omega)
      -- the braid relation with inverses
      have b1 : T i * (U (i + 1) * U i) = U (i + 1) * U i * T (i + 1) := by
        calc T i * (U (i + 1) * U i)
            = (U (i + 1) * (U i * T i) * T (i + 1)) * T i * (U (i + 1) * U i) := by
              rw [a2, mul_one, a4, one_mul]
          _ = U (i + 1) * U i * (T i * T (i + 1) * T i) * (U (i + 1) * U i) := by
              simp only [mul_assoc]
          _ = U (i + 1) * U i * T (i + 1) * (T i * (T (i + 1) * U (i + 1)) * U i) := by
              rw [b]; simp only [mul_assoc]
          _ = _ := by rw [a3, mul_one, a1, mul_one]
      have b2 : U i * U (i + 1) * T i = T (i + 1) * (U i * U (i + 1)) := by
        calc U i * U (i + 1) * T i
            = U i * U (i + 1) * (T i * (T (i + 1) * (T i * U i) * U (i + 1))) := by
              rw [a1, mul_one, a3, mul_one]
          _ = U i * U (i + 1) * (T i * T (i + 1) * T i) * (U i * U (i + 1)) := by
              simp only [mul_assoc]
          _ = U i * (U (i + 1) * T (i + 1)) * T i * T (i + 1) * (U i * U (i + 1)) := by
              rw [b]; simp only [mul_assoc]
          _ = _ := by rw [a4, mul_one, a2, one_mul]
      have c := D.T_Y_of_lt (j := i) (i := i + 1) (by omega) (by omega)
      change T i * (U (i + 1) * (U i * Y r T U w i * U i) * U (i + 1)) =
        U (i + 1) * (U i * Y r T U w i * U i) * U (i + 1) * T i
      calc _ = T i * (U (i + 1) * U i) * Y r T U w i * (U i * U (i + 1)) := by
            simp only [mul_assoc]
        _ = U (i + 1) * U i * (T (i + 1) * Y r T U w i) * (U i * U (i + 1)) := by
            rw [b1]; simp only [mul_assoc]
        _ = U (i + 1) * U i * Y r T U w i * (U i * U (i + 1) * T i) := by
            rw [c.eq, b2]; simp only [mul_assoc]
        _ = _ := by simp only [mul_assoc]

/-- `Y_1 = U_0 w T_{r-1} ⋯ T_1`. -/
lemma Y_one {s : ℕ} (hs : r = s + 1) :
    Y r T U w 1 = U 0 * (w * desc (fun i => T (i + 1)) s) := by
  subst hs
  change U 0 * (w * desc T (s + 1)) * U 0 = _
  rw [desc_succ', mul_assoc, mul_assoc w, mul_assoc _ (T 0), D.TU 0 (by omega), mul_one]

lemma Y_zero_one {s : ℕ} (hs : r = s + 1) : Commute (Y r T U w 0) (Y r T U w 1) := by
  have e1 := D.Y_one hs
  subst hs
  set d' := desc (fun i => T (i + 1)) s with hd'
  have e0 : Y (s + 1) T U w 0 = w * d' * T 0 := by
    change w * desc T (s + 1) = _
    rw [desc_succ', mul_assoc]
  have a1 : d' * w = w * desc T s := (intertwine_desc fun i hi => D.wT i (by omega)).symm
  have a2 : desc T s * desc T (s + 1) = desc T (s + 1) * d' :=
    desc_intertwine fun i hi => D.T_desc (by omega) le_rfl
  have a3 : T 0 * (w * d' * (w * d')) = w * d' * (w * d') * T 0 := by
    have l : w * d' * (w * d') = w * w * (desc T s * d') := by
      calc _ = w * (d' * w) * d' := by simp only [mul_assoc]
        _ = _ := by rw [a1]; simp only [mul_assoc]
    rw [l, ← mul_assoc, ← D.wwT s rfl, mul_assoc, mul_assoc (w * w)]
    congr 1
    rw [mul_assoc, ← desc_succ', a2, desc, mul_assoc]
  have t := D.TU 0 (by omega)
  have t' := D.UT 0 (by omega)
  change Y (s + 1) T U w 0 * Y (s + 1) T U w 1 = Y (s + 1) T U w 1 * Y (s + 1) T U w 0
  rw [e0, e1]
  calc w * d' * T 0 * (U 0 * (w * d')) = w * d' * (T 0 * U 0) * (w * d') := by simp only [mul_assoc]
    _ = U 0 * T 0 * (w * d' * (w * d')) := by rw [t, t', mul_one, one_mul]
    _ = U 0 * (w * d' * (w * d') * T 0) := by rw [mul_assoc, a3]
    _ = _ := by simp only [mul_assoc]

lemma Y_zero_lt : ∀ {j : ℕ}, j + 1 ≤ r → Commute (Y r T U w 0) (Y r T U w (j + 1))
  | 0, h2 => D.Y_zero_one (s := r - 1) (by omega)
  | j + 1, h2 => by
    have c : Commute (Y r T U w 0) (U (j + 1)) :=
      (D.commute_U (by omega) (D.T_Y_zero (by omega))).symm
    exact (c.mul_right (Y_zero_lt (by omega))).mul_right c

lemma Y_lt : ∀ {i j : ℕ}, i < j → j ≤ r → Commute (Y r T U w i) (Y r T U w j)
  | 0, j, h1, h2 => by
    obtain ⟨l, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
    exact D.Y_zero_lt h2
  | i + 1, j, h1, h2 => by
    have c : Commute (U i) (Y r T U w j) := D.commute_U (by omega) (D.T_Y_of_gt h1 h2)
    exact (c.mul_left (Y_lt (by omega) h2)).mul_left c

/-- The family `Y` commutes. -/
lemma Y_comm {i j : ℕ} (hi : i ≤ r) (hj : j ≤ r) : Commute (Y r T U w i) (Y r T U w j) := by
  rcases lt_trichotomy i j with h3 | rfl | h3
  · exact D.Y_lt h3 hj
  · exact Commute.refl _
  · exact (D.Y_lt h3 hi).symm

omit D in
/-- A power sum is the sum of two neighbours and of terms with other indices. -/
lemma commute_pow {a : ℕ → H} {y : H} {i : ℕ} (hi : i < r) (m : ℕ)
    (h1 : Commute y (a i ^ m + a (i + 1) ^ m))
    (h2 : ∀ j ≤ r, j ≠ i → j ≠ i + 1 → Commute y (a j)) : Commute y (pow a r m) := by
  rw [pow, ← add_sum_erase _ _ (mem_range.2 (show i < r + 1 by omega)),
    ← add_sum_erase _ _ (mem_erase.2 ⟨show i + 1 ≠ i by omega, mem_range.2 (by omega)⟩), ← add_assoc]
  refine h1.add_right (Commute.sum_right _ _ _ fun j hj => ?_)
  simp only [mem_erase, mem_range] at hj
  exact (h2 j (by omega) hj.2.1 hj.1).pow_right m

/-- The power sums of the `Y_i` commute with `T_i`. -/
lemma powY_T {i : ℕ} (hi : i < r) (m : ℕ) : Commute (T i) (pow (Y r T U w) r m) :=
  commute_pow hi m
    (commute_pow_add (D.TU i hi) (D.UT i hi) (D.quad i hi) rfl
      (D.Y_comm (i := i) (j := i + 1) (by omega) (by omega)) m)
    fun j hj h1 h2 => by
      rcases Nat.lt_or_ge j i with h3 | h3
      · exact D.T_Y_of_lt h3 hi
      · exact D.T_Y_of_gt (by omega) hj

/-- The power sums of the `x_i` commute with `T_i`. -/
lemma powX_T {i : ℕ} (hi : i < r) (m : ℕ) : Commute (T i) (pow x r m) := by
  refine commute_pow hi m ?_ fun j hj h1 h2 => D.xfar i hi j hj h1 h2
  have c := commute_pow_add (h := -h) (D.UT i hi) (D.TU i hi)
    (by rw [D.quad i hi, map_neg, add_neg_cancel_right]) (D.xT i hi)
    (D.xx i (by omega) (i + 1) (by omega)) m
  rw [D.quad i hi]
  exact c.add_left (Algebra.commutes h _)

lemma powY_comm (m n : ℕ) : Commute (pow (Y r T U w) r m) (pow (Y r T U w) r n) :=
  Commute.sum_left _ _ _ fun i hi => Commute.sum_right _ _ _ fun j hj =>
    (D.Y_comm (by simpa [Nat.lt_succ_iff] using hi)
      (by simpa [Nat.lt_succ_iff] using hj)).pow_pow m n

lemma powX_comm (m n : ℕ) : Commute (pow x r m) (pow x r n) :=
  Commute.sum_left _ _ _ fun i hi => Commute.sum_right _ _ _ fun j hj =>
    (D.xx i (by simpa [Nat.lt_succ_iff] using hi) j
      (by simpa [Nat.lt_succ_iff] using hj)).pow_pow m n

/-! ### The shift `P` of the family `Y` -/

omit D in
/-- `P = x_0 T_0 ⋯ T_{r-1}`. -/
def P (r : ℕ) (T x : ℕ → H) : H := x 0 * asc T r

lemma P_T {i : ℕ} (hi : i + 1 < r) : P r T x * T i = T (i + 1) * P r T x := by
  rw [P, mul_assoc, D.asc_T hi le_rfl, ← mul_assoc, ← mul_assoc,
    (D.xfar (i + 1) hi 0 (by omega) (by omega) (by omega)).eq]

lemma P_U {i : ℕ} (hi : i + 1 < r) : P r T x * U i = U (i + 1) * P r T x := by
  have e : ∀ j < r, U j = T j - algebraMap k H h := fun j hj => by
    rw [D.quad j hj, add_sub_cancel_right]
  rw [e i (by omega), e (i + 1) hi, mul_sub, sub_mul, D.P_T hi, ← Algebra.commutes h]

lemma asc_Y {j : ℕ} (hj : j ≤ r) : asc T j * Y r T U w j = w * desc T r * asc U j := by
  induction j with
  | zero => simp [asc, Y, fam]
  | succ j ih =>
    rw [Y_succ, asc, asc]
    calc asc T j * T j * (U j * Y r T U w j * U j)
        = asc T j * (T j * U j) * Y r T U w j * U j := by simp only [mul_assoc]
      _ = _ := by rw [D.TU j (by omega), mul_one, ih (by omega), mul_assoc]

lemma desc_asc {j : ℕ} (hj : j ≤ r) : desc T j * asc U j = 1 := by
  induction j with
  | zero => simp [asc, desc]
  | succ j ih =>
    rw [desc, asc]
    calc T j * desc T j * (asc U j * U j) = T j * (desc T j * asc U j) * U j := by
          simp only [mul_assoc]
      _ = 1 := by rw [ih (by omega), mul_one, D.TU j (by omega)]

/-- **`P Y_r = x_0 w`.** -/
lemma P_Y_last : P r T x * Y r T U w r = x 0 * w := by
  rw [P, mul_assoc, D.asc_Y le_rfl, mul_assoc, D.desc_asc le_rfl, mul_one]

lemma desc_x_asc {j : ℕ} (hj : j ≤ r) : desc T j * x 0 * asc T j = x j := by
  induction j with
  | zero => simp [asc, desc]
  | succ j ih =>
    rw [desc, asc, D.xT j (by omega), ← ih (by omega)]
    simp only [mul_assoc]

/-- **`Y_0 P = q P Y_r`.** -/
lemma Y_zero_P : Y r T U w 0 * P r T x = q • (P r T x * Y r T U w r) := by
  rw [D.P_Y_last, ← D.wx_last, ← D.desc_x_asc le_rfl]
  change w * desc T r * (x 0 * asc T r) = _
  simp only [mul_assoc]

/-- **`P Y_i = Y_{i+1} P`** for `i < r`. -/
lemma P_Y {i : ℕ} (hi : i < r) : P r T x * Y r T U w i = Y r T U w (i + 1) * P r T x := by
  induction i with
  | zero =>
    obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
    rw [zero_add, D.Y_one rfl, P]
    change x 0 * asc T (s + 1) * (w * desc T (s + 1)) = _
    set d' := desc (fun i => T (i + 1)) s with hd'
    have a1 : asc (fun i => T (i + 1)) s * w = w * asc T s :=
      (intertwine_asc fun i hi => D.wT i (by omega)).symm
    have a2 : asc T s * desc T (s + 1) = d' * asc T (s + 1) := by
      rw [desc, ← mul_assoc]
      change asc T (s + 1) * desc T s = _
      exact intertwine_desc fun i hi => D.asc_T (by omega) le_rfl
    have a3 : Commute d' (x 0) :=
      desc_comm fun i hi => D.xfar (i + 1) (by omega) 0 (by omega) (by omega) (by omega)
    have a4 : U 0 * x 1 = x 0 * T 0 := by
      rw [D.xT 0 hi, ← mul_assoc, ← mul_assoc, D.UT 0 hi, one_mul]
    calc x 0 * asc T (s + 1) * (w * desc T (s + 1))
        = x 0 * T 0 * (asc (fun i => T (i + 1)) s * w) * desc T (s + 1) := by
          rw [asc_succ']; simp only [mul_assoc]
      _ = x 0 * T 0 * w * (asc T s * desc T (s + 1)) := by rw [a1]; simp only [mul_assoc]
      _ = U 0 * (x 1 * w) * (d' * asc T (s + 1)) := by rw [a2, ← a4]; simp only [mul_assoc]
      _ = U 0 * w * (x 0 * d') * asc T (s + 1) := by
          rw [← D.wx 0 hi]; simp only [mul_assoc]
      _ = _ := by rw [← a3.eq]; simp only [mul_assoc]
  | succ i ih =>
    rw [Y_succ, Y_succ (i + 1)]
    calc P r T x * (U i * Y r T U w i * U i) = P r T x * U i * Y r T U w i * U i := by
          simp only [mul_assoc]
      _ = U (i + 1) * (P r T x * Y r T U w i) * U i := by rw [D.P_U hi]; simp only [mul_assoc]
      _ = U (i + 1) * Y r T U w (i + 1) * (P r T x * U i) := by
          rw [ih (by omega)]; simp only [mul_assoc]
      _ = _ := by rw [D.P_U hi]; simp only [mul_assoc]

omit D in
lemma pow_intertwine {a b p : H} (h1 : p * a = b * p) (m : ℕ) : p * a ^ m = b ^ m * p := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, ← mul_assoc, ih, mul_assoc, h1, ← mul_assoc, pow_succ]

/-- **A power sum of the `Y_i` moves past `P` with one extra term.** -/
lemma powY_P (m : ℕ) : pow (Y r T U w) r m * P r T x =
    P r T x * pow (Y r T U w) r m + (q ^ m - 1) • (P r T x * Y r T U w r ^ m) := by
  have e0 : Y r T U w 0 ^ m * P r T x = q ^ m • (P r T x * Y r T U w r ^ m) := by
    have := pow_intertwine (a := q • Y r T U w r) (b := Y r T U w 0) (p := P r T x)
      (by rw [mul_smul_comm, D.Y_zero_P]) m
    rw [← this, smul_pow, mul_smul_comm]
  rw [pow, sum_mul, sum_range_succ', e0, mul_sum, sum_range_succ (fun i => P r T x * _),
    sum_congr rfl fun i hi => (pow_intertwine (D.P_Y (mem_range.1 hi)) m).symm, sub_smul, one_smul]
  abel

/-- **A power sum of the `x_i` moves past `w` with one extra term.** -/
lemma w_powX (m : ℕ) : w * pow x r m = pow x r m * w + (q ^ m - 1) • (x 0 ^ m * w) := by
  have e0 : w * x r ^ m = q ^ m • (x 0 ^ m * w) := by
    rw [pow_intertwine (b := q • x 0) (by rw [D.wx_last, smul_mul_assoc]) m, smul_pow,
      smul_mul_assoc]
  rw [pow, mul_sum, sum_range_succ, e0, sum_mul, sum_range_succ' (fun i => x i ^ m * w),
    sum_congr rfl fun i hi => pow_intertwine (D.wx i (mem_range.1 hi)) m, sub_smul, one_smul]
  abel

/-- **The twist**: `x_0 w` satisfies the relations of `w`. -/
theorem twist : Data r h q T U x (x 0 * w) where
  TU := D.TU
  UT := D.UT
  quad := D.quad
  braid := D.braid
  far := D.far
  xx := D.xx
  xT := D.xT
  xfar := D.xfar
  wx i hi := by
    rw [mul_assoc, D.wx i hi, ← mul_assoc, (D.xx 0 (by omega) (i + 1) (by omega)).eq, mul_assoc]
  wx_last := by rw [mul_assoc, D.wx_last, mul_smul_comm]
  wT i hi := by
    rw [mul_assoc, D.wT i hi, ← mul_assoc, ← mul_assoc,
      (D.xfar (i + 1) hi 0 (by omega) (by omega) (by omega)).eq]
  wwT s hs := by
    have h0 : 0 < r := by omega
    have e1 : x 0 * w * (x 0 * w) = x 0 * x 1 * (w * w) := by
      rw [mul_assoc, ← mul_assoc w, D.wx 0 h0]; simp only [mul_assoc]
    have e2 : x 1 * U 0 = T 0 * x 0 := by
      rw [D.xT 0 h0, mul_assoc, D.TU 0 h0, mul_one]
    have e3 : U 0 * x 1 = x 0 * T 0 := by
      rw [D.xT 0 h0, ← mul_assoc, ← mul_assoc, D.UT 0 h0, one_mul]
    have c := D.xx 0 (by omega) 1 h0
    rw [e1, mul_assoc, D.wwT s hs, ← mul_assoc, ← mul_assoc, c.eq, mul_assoc (x 1), ← e3,
      ← mul_assoc (x 1), e2, mul_assoc (T 0), c.eq]
    simp only [mul_assoc]

end Data

end QOU.BraidsAndKnots.DoubleAffineHecke
